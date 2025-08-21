From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Thu, 21 Aug 2025 15:04:25 +0000
Message-ID: <435382.rc2291356661@nixpkgs.nixlore.dev>
In-Reply-To: <435382.rc2289691326@nixpkgs.nixlore.dev>
References: <435382@nixpkgs.nixlore.dev> <435382.rc2289691326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435382#discussion_r2291356661
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -289,6 +307,9 @@ stdenv.mkDerivation (finalAttrs: {
>      # mpiSupport
>      (lib.cmakeBool "VTK_USE_MPI" mpiSupport)
>      (vtkBool "VTK_GROUP_ENABLE_MPI" mpiSupport)
> +
> +    # vtkDicom support
> +    (lib.cmakeBool "USE_GDCM" enableVtkDicom)

Done (although I made the comment "for vtkDicom" instead, hopefully OK).
