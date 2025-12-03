From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Wed, 03 Dec 2025 22:18:12 +0000
Message-ID: <444137.rc2586793427@nixpkgs.nixlore.dev>
In-Reply-To: <444137.rc2392991398@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev> <444137.rc2392991398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#discussion_r2586793427
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/librepods.nix b/nixos/modules/programs/librepods.nix
> @@ -0,0 +1,51 @@
> [...]
> +        description = ''
> +          Whether to configure system to enable librepods.
> +          To grant access to a user, it must be part of librepods group:
> +          `users.users.alice.extraGroups = ["librepods"];`
> +        '';
> +      };
> +      package = lib.mkPackageOption pkgs "librepods" { };
> +      extraPackages = lib.mkOption {

I just saw that I already remove the package option.
