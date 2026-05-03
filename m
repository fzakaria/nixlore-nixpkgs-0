From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casacpp, libsakura, python3Packages.{casaconfig,casatools,casatasks}: init; casacore: update build inputs
Date: Sun, 03 May 2026 17:10:37 +0000
Message-ID: <507670.rc3178473373@nixpkgs.nixlore.dev>
In-Reply-To: <507670.rc3170555326@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev> <507670.rc3170555326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670#discussion_r3178473373
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/casacore/package.nix b/pkgs/by-name/ca/casacore/package.nix
> @@ -14,8 +14,33 @@
> [...]
> +  llvmPackages,
> +  mpiSupport ? false,
> +  adios2Support ? false,
> +  hdf5Support ? false,
>  }:
> -
> +let
> +  casacorePackages = {

Yeah I don't really like it, but I didn't have a better idea and stole it from [adios2](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/ad/adios2/package.nix), one of my deps
