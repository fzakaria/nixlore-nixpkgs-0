From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] countryguess: 0-unstable-2025-03-04 -> 0-unstable-2025-05-03
Date: Sat, 03 Oct 2026 16:50:55 +0000
Message-ID: <569885.rc4174004147@nixpkgs.nixlore.dev>
In-Reply-To: <569885.patch.b0e0da10ad93@nixpkgs.nixlore.dev>
References: <569885@nixpkgs.nixlore.dev> <569885.patch.b0e0da10ad93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569885#discussion_r4174004147
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/countryguess/package.nix b/pkgs/by-name/co/countryguess/package.nix
> @@ -1,24 +1,28 @@
> [...]
>      repo = "countryguess";
> -    rev = "28f45231bc3d8bedeb7d1b51d56ca1b56796ff8c";
> -    hash = "sha256-S/fy94aRoVI2CvICrviQ2ZgVESWYLuREb5mwsfXL6Hc=";
> +    rev = "36d840cbd27d3f0103f2786b7f64796965d23a9a";
> +    hash = "sha256-OaCHrUvUKvdTNophi9qpGMzAIDcKfRJ9o5DkT1PrwDc=";
>    };
>  
> +  strictDeps = true;

This is the default for Python packages
