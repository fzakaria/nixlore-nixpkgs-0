From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mathutils: 3.3.0 -> 5.1.0
Date: Sat, 28 Feb 2026 08:43:39 +0000
Message-ID: <494180.rc2867252170@nixpkgs.nixlore.dev>
In-Reply-To: <494180.patch.36a39d466207@nixpkgs.nixlore.dev>
References: <494180@nixpkgs.nixlore.dev> <494180.patch.36a39d466207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494180#discussion_r2867252170
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -128,12 +128,13 @@ freecad-utils.makeCustomizable (
> [...]
> -      "-DBUILD_QT6=ON"
> +      (lib.cmakeBool "BUILD_DRAWING" true)
> +      (lib.cmakeBool "BUILD_DRAWING" true)
> +      (lib.cmakeBool "BUILD_FLAT_MESH" true)
> +      (lib.cmakeBool "INSTALL_TO_SITEPACKAGES" false)
> +      (lib.cmakeBool "FREECAD_USE_PYBIND11" true)
> +      (lib.cmakeBool "BUILD_QT5" false)
> +      (lib.cmakeBool "BUILD_QT5" true)

```suggestion
      (lib.cmakeBool "BUILD_QT6" true)
```
