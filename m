From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readstat: fix build failure
Date: Wed, 16 Jul 2025 21:17:09 +0000
Message-ID: <425879.rc2211630364@nixpkgs.nixlore.dev>
In-Reply-To: <425879.rc2211542765@nixpkgs.nixlore.dev>
References: <425879@nixpkgs.nixlore.dev> <425879.rc2211542765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425879#discussion_r2211630364
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readstat/package.nix b/pkgs/by-name/re/readstat/package.nix
> @@ -36,12 +45,9 @@ stdenv.mkDerivation rec {
> [...]
>      autoreconfHook
> +    libtool
>    ];
>  
> -  buildInputs = [ libiconv ];
> -
> -  enableParallelBuilding = true;
> -

Fair enough. It did speed up the build nicely, though!
