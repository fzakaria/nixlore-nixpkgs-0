From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: 0.12.0 -> 0.13.0
Date: Thu, 13 Aug 2026 18:00:36 +0000
Message-ID: <551759.rc3777861712@nixpkgs.nixlore.dev>
In-Reply-To: <551759.patch.1a09d78b393d@nixpkgs.nixlore.dev>
References: <551759@nixpkgs.nixlore.dev> <551759.patch.1a09d78b393d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551759#discussion_r3777861712
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crystfel/package.nix b/pkgs/by-name/cr/crystfel/package.nix
> @@ -261,12 +261,6 @@ stdenv.mkDerivation rec {
>    ]
>    ++ lib.optionals withBitshuffle [ hdf5-external-filter-plugins ];
>  
> -  patches = [
> -    # on darwin at least, we need to link to a separate argp library;
> -    # this patch adds a test for this and the necessary linker options
> -    ./link-to-argp-standalone-if-needed.patch

please delete the file as well
