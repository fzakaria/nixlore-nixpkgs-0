From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lm-eval: 0.4.9.1 -> 0.4.9.2; python3Packages.mlx: 0.30.1 -> 0.30.3; python3Packages.mlx-lm: 0.30.2 -> 0.30.4
Date: Fri, 23 Jan 2026 08:34:57 +0000
Message-ID: <482847.rc2720209611@nixpkgs.nixlore.dev>
In-Reply-To: <482847.rc2719173103@nixpkgs.nixlore.dev>
References: <482847@nixpkgs.nixlore.dev> <482847.rc2719173103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482847#discussion_r2720209611
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -89,21 +89,25 @@ buildPythonPackage (finalAttrs: {
> [...]
> +      (lib.cmakeFeature "nanobind_DIR" "${nanobind}/${python.sitePackages}/nanobind/cmake")
>      ];
>    };
>  
> -  build-system = [
> -    setuptools
> -  ];
> +  preBuild = ''

That's a mistake indeed. Removed it.
