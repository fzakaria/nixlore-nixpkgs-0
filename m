From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-utils: 2.7.1 -> 2.8.4
Date: Fri, 28 Nov 2025 18:08:24 +0000
Message-ID: <466008.rc2572259491@nixpkgs.nixlore.dev>
In-Reply-To: <466008.patch.1748fe92284c@nixpkgs.nixlore.dev>
References: <466008@nixpkgs.nixlore.dev> <466008.patch.1748fe92284c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466008#discussion_r2572259491
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
> @@ -109,16 +113,12 @@ stdenv.mkDerivation rec {
>        sha256 = "1fqws9dz8n1d9a418c54r11y3w330qgy2652dpwcy96cm44sqyhf";
>      })
>      (fetchpatch {
> -      url = "https://raw.githubusercontent.com/void-linux/void-packages/bb636cdb1b274f44d92b1cb2fdf0dff6079f97aa/srcpkgs/nfs-utils/patches/nfs-utils-2.7.1-define_macros_for_musl.patch";
> -      hash = "sha256-wsyioRjzs1PObMHwYgf5h/Ngv+s5MPsroAuUNGs9lR0=";
> +      url = "https://github.com/void-linux/void-packages/raw/31f0d5fef2f74999212bcfa6f982969973432750/srcpkgs/nfs-utils/patches/musl-includes.patch";

this redirects to raw.githubusercontent - do we have a clear policy on which to prefer?
