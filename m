From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvi: cleanup and fix darwin build
Date: Sun, 16 Nov 2025 13:42:08 +0000
Message-ID: <462214.rc2531965541@nixpkgs.nixlore.dev>
In-Reply-To: <462214.patch.57f9f0867920@nixpkgs.nixlore.dev>
References: <462214@nixpkgs.nixlore.dev> <462214.patch.57f9f0867920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462214#discussion_r2531965541
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
> @@ -5,6 +5,7 @@
>    fetchpatch,
>    ncurses,
>    db,
> +  libiconv,
>  }:
>  
>  stdenv.mkDerivation rec {

Didn't change this to `finalAttrs` because I think it's probably not worth it. This package should not be updated for a while, unless we switch to another upstream
