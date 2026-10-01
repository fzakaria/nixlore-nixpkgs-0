From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Thu, 01 Oct 2026 20:36:12 +0000
Message-ID: <544112.rc4160214740@nixpkgs.nixlore.dev>
In-Reply-To: <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4160214740
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scholarsome/package.nix b/pkgs/by-name/sc/scholarsome/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +}:
> +
> +let
> +  # Scholarsome needs prisma v4.15.0, which is not available on nixpkgs.
> +  #
> +  # Adapted from :
> +  #   https://github.com/NixOS/nixpkgs/blob/29bcead8405cfe4c00085843eb372cc43837bb9d/pkgs/development/tools/database/prisma-engines/default.nix
> +  prisma-engines_4 = rustPlatform.buildRustPackage {

Please consider moving this into a separate file (e.g. `prisma-engines_4.nix`)
