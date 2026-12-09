From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1.4 -> 26.3
Date: Wed, 09 Dec 2026 23:13:06 +0000
Message-ID: <597281.rc4865096542@nixpkgs.nixlore.dev>
In-Reply-To: <597281.rc4864040313@nixpkgs.nixlore.dev>
References: <597281@nixpkgs.nixlore.dev> <597281.rc4864040313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597281#discussion_r4865096542
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -125,6 +119,7 @@ freecad-utils.makeCustomizable (
>        "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
>        (lib.cmakeBool "BUILD_DRAWING" true)
>        (lib.cmakeBool "BUILD_FLAT_MESH" true)
> +      (lib.cmakeBool "ENABLE_DEVELOPER_TESTS" false)
>        (lib.cmakeBool "INSTALL_TO_SITEPACKAGES" false)
>        (lib.cmakeBool "FREECAD_USE_PYBIND11" true)
>        (lib.cmakeBool "BUILD_QT5" false)

For coin, yes, there are a variety of fixes: https://github.com/coin3d/coin/compare/master...FreeCAD:coin:freecad-master

It is also a bit behind upstream coin since they have been moving fast and FreeCAD had not had a chance to validate the newer trees still work
