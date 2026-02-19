From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphicsmagick: add jxl support and add ambossmann as maintainer
Date: Thu, 19 Feb 2026 23:54:54 +0000
Message-ID: <485611.rc2830704816@nixpkgs.nixlore.dev>
In-Reply-To: <485611.patch.7b941e14e91e@nixpkgs.nixlore.dev>
References: <485611@nixpkgs.nixlore.dev> <485611.patch.7b941e14e91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485611#discussion_r2830704816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
> @@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
>      graphviz
>      libX11
>      libjpeg
> +    libjxl
>      libpng
>      libtiff
>      libtool

Stupid question: why is libheif optional and all other things not? I am going to open a PR for that.
