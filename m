From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 01:31:08 +0000
Message-ID: <433247.rc2271869040@nixpkgs.nixlore.dev>
In-Reply-To: <433247.r3113697055@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.r3113697055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2271869040
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -13,8 +13,15 @@
>    libXext,
>    libXmu,
>    libXi,
> +  vtk,
> +
> +  enableExceptions ? false,
> +  vtkSupport ? false,
>  }:

suggest: use withVtk instead.
