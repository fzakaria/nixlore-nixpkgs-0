From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 02 Sep 2025 06:11:27 +0000
Message-ID: <433252.rc2315010812@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2314808167@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2314808167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2315010812
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -13,6 +13,8 @@
>    libXext,
>    libXmu,
>    libXi,
> +  vtk,
> +  withVtk ? false,

Seems like we have to use opencascade-occt directly in input args.
It may not be accurate but suffice to test the withVtk build.
