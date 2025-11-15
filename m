From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunsetr: 0.10.0 -> 0.11.1
Date: Sat, 15 Nov 2025 23:35:37 +0000
Message-ID: <459087.rc2530485854@nixpkgs.nixlore.dev>
In-Reply-To: <459087.patch.4febd329f1de@nixpkgs.nixlore.dev>
References: <459087@nixpkgs.nixlore.dev> <459087.patch.4febd329f1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459087#discussion_r2530485854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunsetr/package.nix b/pkgs/by-name/su/sunsetr/package.nix
> @@ -6,16 +6,20 @@
> [...]
> +    hash = "sha256-fV4yb8+a2AbXkvalL9TU9JmPGX04GNE60a8OnQKNuEU=";
>    };
>  
> -  cargoHash = "sha256-fbSN52WOIxxISaP90UQ6YGSqPqFqEcUSH88xDkvLGlM=";
> +  cargoHash = "sha256-Cxdy/4lOf7nFoHaDeLekI0o7xT1ZUjV1yyKoGUcjNGs=";
> +
> +  checkFlags = [
> +    "--skip=config::tests::test_geo_toml_exists_before_config_creation"

Do we maybe need to set $HOME to a temporary directory?
