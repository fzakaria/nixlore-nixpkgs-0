From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to pkgs/by-name
Date: Mon, 26 Jan 2026 03:07:49 +0000
Message-ID: <483842.rc2726229914@nixpkgs.nixlore.dev>
In-Reply-To: <483842.patch.5a0b3ee95a79@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev> <483842.patch.5a0b3ee95a79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842#discussion_r2726229914
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kio-fuse/package.nix b/pkgs/by-name/ki/kio-fuse/package.nix
> @@ -1,14 +1,12 @@
> [...]
>    cmake,
> -  extra-cmake-modules,
> -  kio,
>    fuse3,
>  }:
>  
> -mkDerivation rec {
> +libsForQt5.mkDerivation rec {

we should be using stdenv.mkDerivation here
