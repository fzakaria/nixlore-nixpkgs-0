From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] R updates
Date: Wed, 22 Jul 2026 23:03:14 +0000
Message-ID: <539315.rc3634444527@nixpkgs.nixlore.dev>
In-Reply-To: <539315.patch.01ca76dcbc3e@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev> <539315.patch.01ca76dcbc3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315#discussion_r3634444527
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -424,924 +561,626 @@ let
> [...]
> -    rvg = [ pkgs.libpng.dev ];
> -    MAGEE = [
> -      pkgs.zlib.dev
> -      pkgs.bzip2.dev
> +    n1qn1 = [ pkgs.gfortran ];
> +    ncdf4 = [ pkgs.netcdf ]; # for nc-config
> +    neojags = [ pkgs.pkg-config ];
> +    netboost = [ pkgs.perl ];

While this fixes the build, the package can't be loaded. So we should either revert this change, or mark it as broken until somebody figures out a way to fix this package. I gave it a try and gave up, may try again in the future. It wants to write in the nix store on package load.
