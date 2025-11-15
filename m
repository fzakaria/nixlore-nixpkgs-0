From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: add meta.pkgConfigModules annotation
Date: Sat, 15 Nov 2025 17:20:50 +0000
Message-ID: <461626.rc2530022752@nixpkgs.nixlore.dev>
In-Reply-To: <461626.rc2529612356@nixpkgs.nixlore.dev>
References: <461626@nixpkgs.nixlore.dev> <461626.rc2529612356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461626#discussion_r2530022752
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -173,6 +174,10 @@ stdenv.mkDerivation (finalAttrs: {
>        gdal = gdal.override { usePoppler = true; };
>        python-poppler-qt5 = python3.pkgs.poppler-qt5;
>      };
> +
> +    pkg-config = testers.hasPkgConfigModules {

fixed
