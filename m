From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 12 Apr 2026 14:25:31 +0000
Message-ID: <506150.rc3069586753@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3069494328@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3069494328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3069586753
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,85 @@
> +{
> +  stdenvNoCC,
> +  fetchurl,
> +  lib,
> +  versionCheckHook,
> +  # must be true for NixOS, optional for other Linux distros
> +  # see `wrapInFHSEnv` for override nuances
> +  fhsEnvFlag ? true,

IMO this is less clear, the previous name was fine.
