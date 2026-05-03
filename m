From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casacpp, libsakura, python3Packages.{casaconfig,casatools,casatasks}: init; casacore: update build inputs
Date: Sun, 03 May 2026 17:06:58 +0000
Message-ID: <507670.rc3178466772@nixpkgs.nixlore.dev>
In-Reply-To: <507670.rc3171967215@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev> <507670.rc3171967215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670#discussion_r3178466772
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/casacore/package.nix b/pkgs/by-name/ca/casacore/package.nix
> @@ -27,31 +52,55 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    buildInputs = [
>      blas
>      lapack
> -    cfitsio
> -    wcslib
>      fftw
>      fftwFloat

Oof, good catch, thank you
