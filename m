From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Wed, 22 Apr 2026 07:10:20 +0000
Message-ID: <512256.rc3122162549@nixpkgs.nixlore.dev>
In-Reply-To: <512256.rc3122152468@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev> <512256.rc3122152468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#discussion_r3122162549
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -361,6 +361,8 @@ let
>                  ${baseMsg}
>  
>                  It seems as if you're trying to declare an option by placing it into `config' rather than `options'!
> +                You may also be trying to define a configs value without declaring its option, or importing a module that does so.

I guess the previous error message has similar problems. But lets leave this for another PR
