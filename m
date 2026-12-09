From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1.4 -> 26.3
Date: Wed, 09 Dec 2026 22:26:11 +0000
Message-ID: <597281.rc4864595332@nixpkgs.nixlore.dev>
In-Reply-To: <597281.rc4864040313@nixpkgs.nixlore.dev>
References: <597281@nixpkgs.nixlore.dev> <597281.rc4864040313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597281#discussion_r4864595332
X-GitHub-Login: GrimmTheShrimp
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

https://github.com/user-attachments/assets/31607c80-2bea-4b55-8c74-01fa48f2a7d4
yep, with this change pivy/coin show as external, which is what we want
