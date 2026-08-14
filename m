From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: 0.12.0 -> 0.13.0
Date: Fri, 14 Aug 2026 05:35:14 +0000
Message-ID: <551759.rc3781357145@nixpkgs.nixlore.dev>
In-Reply-To: <551759.rc3777861712@nixpkgs.nixlore.dev>
References: <551759@nixpkgs.nixlore.dev> <551759.rc3777861712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551759#discussion_r3781357145
X-GitHub-Login: pmiddend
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

Thanks, I have removed the file!
