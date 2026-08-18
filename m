From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 18:43:16 +0000
Message-ID: <456521.rc3806930621@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3805952338@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3805952338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3806930621
X-GitHub-Login: PadowYT2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pterodactyl-wings.nix b/nixos/modules/services/misc/pterodactyl-wings.nix
> @@ -0,0 +1,427 @@
> [...]
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.services.pterodactyl.wings;
> +
> +  mainConfig = {

After going back and fourth reading it, I don't see any changes waiting to be done...?

The `mainConfig` is made, because it would be awkward to just put it in the middle of the code

https://github.com/NixOS/nixpkgs/pull/456521/changes#diff-c6bb7eaf86fe0a810ff5648a1babc8f8cf7ad9c7ea1bfb50c7aa4eb7847a0376R66-R68

If you are referring to `extraConfig` itself, the RFC-42 is about not focusing on it, which is what I'm doing. But documenting every single option is not great, especially when it doesn't need changes (makes it a perfect setup for 99% of people)
