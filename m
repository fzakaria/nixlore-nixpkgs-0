From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Thu, 28 May 2026 22:37:04 +0000
Message-ID: <523484.rc3321048902@nixpkgs.nixlore.dev>
In-Reply-To: <523484.rc3295020522@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.rc3295020522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3321048902
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -376,60 +375,37 @@ let
> [...]
> -      # Look in `pyproject.toml` for changes to the rev in the `[tool.uv.sources]` section.
> -      # See https://github.com/goauthentik/authentik/pull/14057 for latest version bump.
> -      djangorestframework = final.buildPythonPackage {
> -        pname = "djangorestframework";
> -        version = "3.16.0";
> -        format = "setuptools";
> -
> +      # authentik requires a newer djangorestframework than the nixpkgs default.

fixed with https://github.com/NixOS/nixpkgs/pull/523937
