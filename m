From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fairywren: add iamanaws as maintainer; fairywren: 0-unstable-2024-06-10 -> 0-unstable-2026-02-08
Date: Mon, 16 Feb 2026 23:01:39 +0000
Message-ID: <488228.rc2814310939@nixpkgs.nixlore.dev>
In-Reply-To: <488228.patch.b2662711b382@nixpkgs.nixlore.dev>
References: <488228@nixpkgs.nixlore.dev> <488228.patch.b2662711b382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488228#discussion_r2814310939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fairywren/package.nix b/pkgs/by-name/fa/fairywren/package.nix
> @@ -18,15 +22,24 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants
> [...]
> +      hash = "sha256-6NK0+pggoezpBhOM+XxrzipT5Pv2vhSlwyEJ0M8WtBM=";
>      };
>  
> +    propagatedBuildInputs = [
> +      hicolor-icon-theme
> +      kdePackages.breeze-icons
> +      papirus-icon-theme
> +    ];

propagating this here is kinda ugly and something I have barely seen before. Are there nicer alternatives to fix this?
