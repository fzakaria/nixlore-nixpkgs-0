From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Thu, 07 Aug 2025 06:01:08 +0000
Message-ID: <428871.rc2259157000@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc2258539205@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc2258539205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r2259157000
X-GitHub-Login: greg-hellings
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

That is consistent with what I have been told in the past, but I haven't kept pace with the latest in the guidelines for that. Seeing as this commit has been languishing since December when it was first submitted and it keeps getting the the point of consensus and then ignored and not merged, I will do absolutely anything a reviewer says which might finally convince one of them to merge it at this point, though.
