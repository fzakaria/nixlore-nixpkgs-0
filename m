From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to pkgs/by-name
Date: Mon, 26 Jan 2026 03:10:54 +0000
Message-ID: <483842.rc2726233048@nixpkgs.nixlore.dev>
In-Reply-To: <483842.rc2726229914@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev> <483842.rc2726229914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842#discussion_r2726233048
X-GitHub-Login: quantenzitrone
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

probably, however that would cause a rebuild
i don't really intend to refactor the packages in these PRs
