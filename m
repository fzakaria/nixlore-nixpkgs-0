From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Wed, 17 Jun 2026 20:03:11 +0000
Message-ID: <530895.rc3431100552@nixpkgs.nixlore.dev>
In-Reply-To: <530895.rc3401061717@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.rc3401061717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3431100552
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/watt.nix b/nixos/modules/services/hardware/watt.nix
> @@ -0,0 +1,91 @@
> [...]
> +  cfg = config.services.watt;
> +
> +  format = pkgs.formats.toml { };
> +  cfgFile = format.generate "watt-config.toml" cfg.settings;
> +in
> +{
> +  options.services.watt = {
> +    enable = mkEnableOption "Automatic CPU speed & power optimizer for Linux";

please rebase your branch with master and squash them
