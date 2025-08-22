From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmerfem: use qt6Packages
Date: Fri, 22 Aug 2025 14:39:20 +0000
Message-ID: <434552.rc2293919865@nixpkgs.nixlore.dev>
In-Reply-To: <434552.patch.cfc8f3ce85c6@nixpkgs.nixlore.dev>
References: <434552@nixpkgs.nixlore.dev> <434552.patch.cfc8f3ce85c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434552#discussion_r2293919865
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elmerfem/package.nix b/pkgs/by-name/el/elmerfem/package.nix
> @@ -63,7 +62,7 @@ stdenv.mkDerivation rec {
>      "-DELMER_INSTALL_LIB_DIR=${storepath}/lib"
>      "-DWITH_OpenMP:BOOLEAN=TRUE"
>      "-DWITH_MPI:BOOLEAN=TRUE"
> -    "-DWITH_QT5:BOOLEAN=TRUE"
> +    "-DWITH_QT6:BOOLEAN=TRUE"
>      "-DWITH_OCC:BOOLEAN=TRUE"
>      "-DWITH_VTK:BOOLEAN=TRUE"
>      "-DWITH_ELMERGUI:BOOLEAN=TRUE"

Not blocking, but this could really use a refactor with `lib.strings.cmake*`.
