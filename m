From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 13 Jun 2026 09:48:03 +0000
Message-ID: <524420.rc3407784910@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc3358457351@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc3358457351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3407784910
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,319 @@
> [...]
> +    openFirewall = mkEnableOption "firewall rules for Pelican";
> +
> +    domain = mkOption {
> +      type = types.str;
> +      description = "the domain where the users access the panel. must be reachable from the wings nodes.";
> +    };
> +
> +    configuration = mkOption {

well it is written to a conf file, just that file is a .env which is then read by laravel/pelican, I don‘t even know whether it would work if it was just env vars
