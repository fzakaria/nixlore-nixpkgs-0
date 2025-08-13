From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 01:29:29 +0000
Message-ID: <433247.rc2271867394@nixpkgs.nixlore.dev>
In-Reply-To: <433247.r3113697055@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.r3113697055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2271867394
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -276,6 +277,9 @@ stdenv.mkDerivation (finalAttrs: {
>      (vtkBool "VTK_GROUP_ENABLE_Qt" (!(isNull qtPackages)))
>      (lib.cmakeFeature "VTK_QT_VERSION" "Auto") # will search for Qt6 first
>  
> +    # occtSupport
> +    (vtkBool "VTK_MODULE_ENABLE_VTK_IOOCCT" occtSupport)

make comment `# io modules` instead of `occtSupport`, put this block right after the "Rendering" block.
