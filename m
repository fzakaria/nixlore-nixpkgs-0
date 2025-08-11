From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-legend-of-edgar: fix cross
Date: Mon, 11 Aug 2025 17:35:09 +0000
Message-ID: <428875.rc2267523095@nixpkgs.nixlore.dev>
In-Reply-To: <428875.patch.6d24712a8657@nixpkgs.nixlore.dev>
References: <428875@nixpkgs.nixlore.dev> <428875.patch.6d24712a8657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428875#discussion_r2267523095
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-legend-of-edgar/package.nix b/pkgs/by-name/th/the-legend-of-edgar/package.nix
> @@ -31,11 +33,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    })
>    ];
>  
> +  strictDeps = true;
> +
> +  depsBuildBuild = [
> +    buildPackages.stdenv.cc
> +    pkgsBuildBuild.pkg-config

```suggestion
    pkg-config
```
