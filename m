From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curseofwar, curseofwar-sdl: move to by-name, modernize
Date: Thu, 16 Oct 2025 14:13:45 +0000
Message-ID: <451040.rc2436113097@nixpkgs.nixlore.dev>
In-Reply-To: <451040.rc2428402685@nixpkgs.nixlore.dev>
References: <451040@nixpkgs.nixlore.dev> <451040.rc2428402685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451040#discussion_r2436113097
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curseofwar/package.nix b/pkgs/by-name/cu/curseofwar/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  ncurses,
> +  SDL,
> +  enableNcurses ? true,
> +  enableSDL ? false,

This is my first time working with assertions in nixpkgs but I tested and it fails if none of the two are enabled. Please take a look if my implementation is alright, any feedback is appreciated. Thank you!
