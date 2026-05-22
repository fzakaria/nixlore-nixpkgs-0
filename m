From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Fri, 22 May 2026 15:48:53 +0000
Message-ID: <512256.rc3289553991@nixpkgs.nixlore.dev>
In-Reply-To: <512256.patch.2488c0d414f9@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev> <512256.patch.2488c0d414f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#discussion_r3289553991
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

```suggestion
                It seems that you're are providing `config` definitions in a module when no options are declared!
```
