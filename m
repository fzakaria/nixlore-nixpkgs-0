From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcompris: migrate to by-name
Date: Mon, 14 Jul 2025 15:16:56 +0000
Message-ID: <425121.rc2205194275@nixpkgs.nixlore.dev>
In-Reply-To: <425121.patch.de8cd44bbd53@nixpkgs.nixlore.dev>
References: <425121@nixpkgs.nixlore.dev> <425121.patch.de8cd44bbd53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425121#discussion_r2205194275
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcompris/package.nix b/pkgs/by-name/gc/gcompris/package.nix
> @@ -35,28 +26,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      qtsensors
> +      kdePackages.qmlbox2d
> +      kdePackages.qtbase
> +      kdePackages.qtcharts
> +      kdePackages.qtdeclarative
> +      kdePackages.qtimageformats
> +      kdePackages.qtmultimedia
> +      kdePackages.qtsensors

probably worth using `with kdePackages;`
