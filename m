From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: import upstream patches for gcc15 compat
Date: Sat, 03 Jan 2026 04:36:49 +0000
Message-ID: <476147.rc2658711701@nixpkgs.nixlore.dev>
In-Reply-To: <476147.rc2658692149@nixpkgs.nixlore.dev>
References: <476147@nixpkgs.nixlore.dev> <476147.rc2658692149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476147#discussion_r2658711701
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
> @@ -56,11 +56,24 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://gitlab.com/embeddable-common-lisp/ecl/-/commit/5ec9e02f6db9694dcdef7574036f1e320d64a8af.patch";
> +      sha256 = "sha256-ZRah0IqOt6OQZGqlCq0RKiToyxsRXQEXAiSUGgqZnKU=";
> +    })
>    ];
>  
>    configureFlags = [
> -    # Fix build with gcc15
> -    "CFLAGS=-std=gnu17"

Sigh, I will submit another pr for this.
