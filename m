From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunsetr: 0.9.0 -> 0.10.0
Date: Tue, 07 Oct 2025 11:55:42 +0000
Message-ID: <447152.rc2410375638@nixpkgs.nixlore.dev>
In-Reply-To: <447152.patch.9bdd14436d95@nixpkgs.nixlore.dev>
References: <447152@nixpkgs.nixlore.dev> <447152.patch.9bdd14436d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447152#discussion_r2410375638
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunsetr/package.nix b/pkgs/by-name/su/sunsetr/package.nix
> @@ -6,16 +6,16 @@
> [...]
> +    hash = "sha256-ds5z/Um7NaewS4f5n2xVpr+EFile6Nz6P6sVW+XcnRo=";
>    };
>  
> -  cargoHash = "sha256-jRDa7wSJLXP+jv0lbCiVzgAhdh9eJfq314Gpw0npRos=";
> +  cargoHash = "sha256-fbSN52WOIxxISaP90UQ6YGSqPqFqEcUSH88xDkvLGlM=";
>  
>    checkFlags = [
>      "--skip=config::tests::test_geo_toml_exists_before_config_creation"

Can be removed. Otherwise, LGTM.
