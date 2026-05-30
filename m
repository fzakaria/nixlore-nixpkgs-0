From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libr3: migrate to pcre2 and modernize
Date: Sat, 30 May 2026 22:15:48 +0000
Message-ID: <526145.rc3329392949@nixpkgs.nixlore.dev>
In-Reply-To: <526145.rc3329390768@nixpkgs.nixlore.dev>
References: <526145@nixpkgs.nixlore.dev> <526145.rc3329390768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526145#discussion_r3329392949
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libr3/package.nix b/pkgs/by-name/li/libr3/package.nix
> @@ -25,14 +29,17 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [ check ];
> -  propagatedBuildInputs = [ pcre ];
> +  propagatedBuildInputs = [ pcre2 ];

This package actually doesn't have any consumers inside of Nixpkgs... which made me consider dropping it

But I can try buildInputs yes and see if it still builds or if the pkg-config check breaks
