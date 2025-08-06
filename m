From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Wed, 06 Aug 2025 23:42:59 +0000
Message-ID: <428871.rc2258539948@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc2258539205@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc2258539205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r2258539948
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-mpOyt9/ax3zrpaVYpYDnRmfdb+3kWFuR7vtg8Dty3yM=";
>      };
>  
> +  patches = [
> +    ./mingw-shared.patch
> +  ];
> +

Unsure if it really matters.
