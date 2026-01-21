From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: 0.21.4 -> 0.24.0
Date: Wed, 21 Jan 2026 14:46:17 +0000
Message-ID: <482115.rc2712901942@nixpkgs.nixlore.dev>
In-Reply-To: <482115.patch.4db10e8223ee@nixpkgs.nixlore.dev>
References: <482115@nixpkgs.nixlore.dev> <482115.patch.4db10e8223ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482115#discussion_r2712901942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -2,10 +2,12 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  pythonAtLeast,
>  
>    ## wandb-core
>    buildGo125Module,

```suggestion
  buildGoModule,
```
