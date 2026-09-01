From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Tue, 01 Sep 2026 16:35:46 +0000
Message-ID: <530895.rc3906259161@nixpkgs.nixlore.dev>
In-Reply-To: <530895.rc3906248972@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.rc3906248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3906259161
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/watt.nix b/nixos/modules/services/hardware/watt.nix
> @@ -0,0 +1,71 @@
> [...]
> +  inherit (lib.types) submodule;
> +
> +  cfg = config.services.watt;
> +
> +  format = pkgs.formats.toml { };
> +  cfgFile = format.generate "watt-config.toml" cfg.settings;
> +
> +  conflictingServices = [

Please don't necrobump closed PRs. Watt *generally* works with the s76 daemon.
