From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 29 Oct 2025 19:34:36 +0000
Message-ID: <456521.rc2475088712@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.33fdacd46232@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.33fdacd46232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2475088712
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pterodactyl-wings.nix b/nixos/modules/services/misc/pterodactyl-wings.nix
> @@ -0,0 +1,404 @@
> [...]
> +    '';
> +  };
> +in
> +{
> +  options.services.pterodactyl.wings = {
> +    enable = lib.mkEnableOption "Pterodactyl Wings service";
> +
> +    package = lib.mkOption {

May make sense to use [`lib.mkPackageOption`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.options.mkPackageOption) here (and for Panel)
