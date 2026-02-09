From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncons: fixed -W option to fix build
Date: Mon, 09 Feb 2026 07:31:27 +0000
Message-ID: <486840.rc2781048013@nixpkgs.nixlore.dev>
In-Reply-To: <486840.rc2774791493@nixpkgs.nixlore.dev>
References: <486840@nixpkgs.nixlore.dev> <486840.rc2774791493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486840#discussion_r2781048013
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsoncons/package.nix b/pkgs/by-name/js/jsoncons/package.nix
> @@ -18,7 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  env.NIX_CFLAGS_COMPILE = "-std=c++20 -Wno-error";
> +  env.NIX_CFLAGS_COMPILE =

You're right... I completely removed env.NIX_CFLAGS_COMPILE and it builds fine on x86_64.
