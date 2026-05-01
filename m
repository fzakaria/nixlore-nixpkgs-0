From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casacpp, libsakura, python3Packages.{casaconfig,casatools,casatasks}: init; casacore: update build inputs
Date: Fri, 01 May 2026 03:39:19 +0000
Message-ID: <507670.rc3171967215@nixpkgs.nixlore.dev>
In-Reply-To: <507670.patch.b9f0120dd30e@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev> <507670.patch.b9f0120dd30e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670#discussion_r3171967215
X-GitHub-Login: LunNova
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

oh these aren't using the ones in the override block above. so that perfectly demonstrates the fragility I was getting at [in my earlier comment.](https://github.com/NixOS/nixpkgs/pull/507670/changes#r3170555326) :P
