From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 19 Aug 2026 08:00:31 +0000
Message-ID: <456521.rc3811126351@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3805899977@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3805899977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3811126351
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pterodactyl-panel.nix b/nixos/modules/services/web-apps/pterodactyl-panel.nix
> @@ -0,0 +1,748 @@
> [...]
> +      default = "/var/lib/pterodactyl-panel";
> +      description = "The root directory where all of the panel's data is stored";
> +    };
> +
> +    app = {
> +      name = lib.mkOption {
> +        type = lib.types.str;
> +        default = "Pterodactyl";

Yeah probably default null, if it's null we don't set the env var & let the laravel default
