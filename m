From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 11:54:33 +0000
Message-ID: <543446.rc3614063757@nixpkgs.nixlore.dev>
In-Reply-To: <543446.rc3614046255@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.rc3614046255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3614063757
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.programs.nushell;
> +
> +  # Registers plugins via `plugin add` on first interactive launch.
> +  vendorAutoload = pkgs.writeTextDir "share/nushell/vendor/autoload/99-nixos-plugins.nu" ''

To be clear, the `autoloads` option thing is not something I'd consider a blocker, it's just a nice-to-have.
