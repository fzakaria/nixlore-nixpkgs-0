From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mathutils: 3.3.0 -> 5.1.0
Date: Sat, 28 Feb 2026 09:09:34 +0000
Message-ID: <494180.rc2867270111@nixpkgs.nixlore.dev>
In-Reply-To: <494180.rc2867262101@nixpkgs.nixlore.dev>
References: <494180@nixpkgs.nixlore.dev> <494180.rc2867262101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494180#discussion_r2867270111
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -128,12 +128,13 @@ freecad-utils.makeCustomizable (
> [...]
> -      "-DBUILD_DRAWING=ON"
> -      "-DBUILD_FLAT_MESH:BOOL=ON"
> -      "-DINSTALL_TO_SITEPACKAGES=OFF"
> -      "-DFREECAD_USE_PYBIND11=ON"
> -      "-DBUILD_QT5=OFF"
> -      "-DBUILD_QT6=ON"
> +      (lib.cmakeBool "BUILD_DRAWING" true)
> +      (lib.cmakeBool "BUILD_DRAWING" true)

Done.
