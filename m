From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Mon, 24 Aug 2026 14:10:29 +0000
Message-ID: <456521.rc3844239918@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3805952338@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3805952338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3844239918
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

> Is this how I do it for wings?
> 
> [PadowYT2/pterodactyl.nix@2960358](https://github.com/PadowYT2/pterodactyl.nix/commit/29603581ecd068a6209d1406b4f99b28d917aa45)
> 
> What about the panel? I can't figure out a way to make it there, due to it having a environment file and not a typed file

@06kellyjac Are you able to take a look here? As I may have misunderstood how freeform options work
(if you don't appreciate mentions, my bad)
