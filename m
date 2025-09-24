From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgrib2: init at 3.7.0
Date: Wed, 24 Sep 2025 14:38:15 +0000
Message-ID: <445805.rc2376034780@nixpkgs.nixlore.dev>
In-Reply-To: <445805.patch.110ee522bd65@nixpkgs.nixlore.dev>
References: <445805@nixpkgs.nixlore.dev> <445805.patch.110ee522bd65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445805#discussion_r2376034780
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgrib2/package.nix b/pkgs/by-name/wg/wgrib2/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    homepage = "https://github.com/NOAA-EMC/wgrib2";
> +    longDescription = ''
> +      Wgrib2 is a processor for grib2 files. It is a utility and library for
> +      manipulating grib files, The utility was designed to be used to reduce the
> +      need for custom Fortran programs to read, write and manipulate grib files.
> +    '';
> +    platforms = lib.platforms.unix;
> +    mainProgram = "wgrib2";

must also specify `meta.maintainers`: yourself (most preferably; must be done in a separate commit (within this PR) that precedes added content) and/or any other willing folks
