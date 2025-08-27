From: "jtliang24" <jtliang24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artix-games-launcher: init at 2.20
Date: Wed, 27 Aug 2025 15:59:15 +0000
Message-ID: <437315.rc2304474163@nixpkgs.nixlore.dev>
In-Reply-To: <437315.rc2304261329@nixpkgs.nixlore.dev>
References: <437315@nixpkgs.nixlore.dev> <437315.rc2304261329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437315#discussion_r2304474163
X-GitHub-Login: jtliang24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artix-games-launcher/package.nix b/pkgs/by-name/ar/artix-games-launcher/package.nix
> @@ -0,0 +1,37 @@
> +{
> +  appimageTools,
> +  stdenv,
> +  fetchurl,
> +  lib,
> +  ...

> ellipses don't belong in package recipes, it's not a module

Got it - changed in the new commits
