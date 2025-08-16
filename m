From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-25.05] freecad: 1.0.1 -> 1.0.2, various fixes
Date: Sat, 16 Aug 2025 23:10:39 +0000
Message-ID: <434327.rc2280640014@nixpkgs.nixlore.dev>
In-Reply-To: <434327.rc2280623688@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev> <434327.rc2280623688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327#discussion_r2280640014
X-GitHub-Login: mdaniels5757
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

D'oh!
