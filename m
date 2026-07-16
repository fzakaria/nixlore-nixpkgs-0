From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.28.0 -> 0.28.1
Date: Thu, 16 Jul 2026 20:58:24 +0000
Message-ID: <542692.rc3598876230@nixpkgs.nixlore.dev>
In-Reply-To: <542692.patch.bff275dfcb3c@nixpkgs.nixlore.dev>
References: <542692@nixpkgs.nixlore.dev> <542692.patch.bff275dfcb3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542692#discussion_r3598876230
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -15,14 +15,12 @@
> [...]
>    buildPythonPackage,
> -  replaceVars,
>  
>    # build-system
>    hatchling,
>  
>    # dependencies
>    click,

```suggestion
  click,
  packaging,
```
I got a ModuleNotFoundError when I tried to run `bin/wandb`, but this (and the bit below) fixes it.
