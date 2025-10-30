From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Thu, 30 Oct 2025 13:37:37 +0000
Message-ID: <456521.rc2478145674@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc2478084163@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc2478084163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2478145674
X-GitHub-Login: PadowYT2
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

Just tried, you can't use just `lib.mkPackageOption "php" { }` as the second option is supposed to be an object. So I guess just leave it like that?
