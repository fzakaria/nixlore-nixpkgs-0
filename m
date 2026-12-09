From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1.4 -> 26.3
Date: Wed, 09 Dec 2026 22:52:31 +0000
Message-ID: <597281.rc4864891405@nixpkgs.nixlore.dev>
In-Reply-To: <597281.rc4864040313@nixpkgs.nixlore.dev>
References: <597281@nixpkgs.nixlore.dev> <597281.rc4864040313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597281#discussion_r4864891405
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209225231.x3VZ_3jpx1N0BmdfHJbP3OQ00mEISTRzVSEhGXEpbKQ@z>

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -125,6 +119,7 @@ freecad-utils.makeCustomizable (
>        "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
>        (lib.cmakeBool "BUILD_DRAWING" true)
>        (lib.cmakeBool "BUILD_FLAT_MESH" true)
> +      (lib.cmakeBool "ENABLE_DEVELOPER_TESTS" false)
>        (lib.cmakeBool "INSTALL_TO_SITEPACKAGES" false)
>        (lib.cmakeBool "FREECAD_USE_PYBIND11" true)
>        (lib.cmakeBool "BUILD_QT5" false)

I don't have much to add, other than to ask if there's a reason - are they vendored so that they can be patched, or pinned to a specific version? Will there be bugs in certain workbenches that don't show up under most circumstances but matmy be hit eventually? Will coin3D being updated in nixpkgs cause issues later on? 

Just a thought.
