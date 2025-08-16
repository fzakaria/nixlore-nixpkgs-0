From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-25.05] freecad: 1.0.1 -> 1.0.2, various fixes
Date: Sat, 16 Aug 2025 22:09:49 +0000
Message-ID: <434327.rc2280623688@nixpkgs.nixlore.dev>
In-Reply-To: <434327.patch.02e44a75c8b9@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev> <434327.patch.02e44a75c8b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327#discussion_r2280623688
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -13,53 +13,45 @@
> [...]
>    swig,
>    vtk,
>    wrapGAppsHook3,
>    xercesc,
>    yaml-cpp,
>    zlib,
> -  withWayland ? false,
> -  qtVersion ? 5,

We can not backport package drops to stable.
