From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fairywren: add iamanaws as maintainer; fairywren: 0-unstable-2024-06-10 -> 0-unstable-2026-02-08
Date: Tue, 17 Feb 2026 02:33:42 +0000
Message-ID: <488228.rc2814705082@nixpkgs.nixlore.dev>
In-Reply-To: <488228.rc2814310939@nixpkgs.nixlore.dev>
References: <488228@nixpkgs.nixlore.dev> <488228.rc2814310939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488228#discussion_r2814705082
X-GitHub-Login: iamanaws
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

this is the go-to approach for icon themes. I haven't seen any better alternative. if you find some let me know
