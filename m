From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curseofwar, curseofwar-sdl: move to by-name, modernize
Date: Tue, 14 Oct 2025 08:50:24 +0000
Message-ID: <451040.rc2428402685@nixpkgs.nixlore.dev>
In-Reply-To: <451040.patch.45c827878bd4@nixpkgs.nixlore.dev>
References: <451040@nixpkgs.nixlore.dev> <451040.patch.45c827878bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451040#discussion_r2428402685
X-GitHub-Login: fgaz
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

An assertion that at least one of them is enabled would be nice
