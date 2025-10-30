From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Thu, 30 Oct 2025 13:42:12 +0000
Message-ID: <456521.rc2478166655@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc2478084163@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc2478084163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2478166655
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pterodactyl-panel.nix b/nixos/modules/services/web-apps/pterodactyl-panel.nix
> @@ -0,0 +1,621 @@
> [...]
> +    package = lib.mkPackageOption pkgs "pterodactyl-panel" { };
> +
> +    phpPackage = lib.mkOption {
> +      type = lib.types.package;
> +      readOnly = true;
> +      default = php;
> +      description = "The PHP package to use";
> +    };

Probably want to leave it as it is now and we'll see if someone else chimes in.
