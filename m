From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Sun, 14 Jun 2026 16:48:00 +0000
Message-ID: <512256.rc3409889514@nixpkgs.nixlore.dev>
In-Reply-To: <512256.rc3289553991@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev> <512256.rc3289553991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#discussion_r3409889514
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -360,7 +360,11 @@ let
>                throw ''
>                  ${baseMsg}
>  
> -                It seems as if you're trying to declare an option by placing it into `config' rather than `options'!
> +                It seems that your are providing `config` definitions in a module when no options are declared!

Eh yes.

While my suggestion was also wrong I believe you get what I'm hinting towards, no? ;-)
