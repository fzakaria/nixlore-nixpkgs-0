From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metbrewer: init at 0-unstable-2025-01-03
Date: Fri, 24 Jul 2026 15:31:39 +0000
Message-ID: <536963.rc3646460777@nixpkgs.nixlore.dev>
In-Reply-To: <536963.rc3543753719@nixpkgs.nixlore.dev>
References: <536963@nixpkgs.nixlore.dev> <536963.rc3543753719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536963#discussion_r3646460777
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metbrewer/default.nix b/pkgs/development/python-modules/metbrewer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # dependencies
> +  colour,
> +  matplotlib,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "metbrewer";
> +  version = "1,0.2";

it was the version given on PyPI. but indeed makes sense to follow nix convention.
