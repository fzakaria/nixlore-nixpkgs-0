From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Fri, 03 Jul 2026 13:11:03 +0000
Message-ID: <528151.rc3520056811@nixpkgs.nixlore.dev>
In-Reply-To: <528151.patch.0334fcf48b16@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev> <528151.patch.0334fcf48b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151#discussion_r3520056811
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-configtool/package.nix b/pkgs/by-name/fc/fcitx5-configtool/package.nix
> @@ -47,43 +30,31 @@ stdenv.mkDerivation rec {
> [...]
> -    fcitx5-qt
> -    qtbase
> -    qtsvg
> -    qtwayland
> -    kitemviews
> -    kwidgetsaddons
> +    kdePackages.fcitx5-qt
> +    kdePackages.qtbase

Why take these from kdePackages? That seems wrong?
