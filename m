From: "antono" <antono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.dslogic: init
Date: Thu, 30 Oct 2025 17:17:40 +0000
Message-ID: <453877.rc2478914178@nixpkgs.nixlore.dev>
In-Reply-To: <453877.rc2471338830@nixpkgs.nixlore.dev>
References: <453877@nixpkgs.nixlore.dev> <453877.rc2471338830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453877#discussion_r2478914178
X-GitHub-Login: antono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/dslogic.nix b/nixos/modules/hardware/dslogic.nix
> @@ -0,0 +1,24 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.hardware.dslogic;
> +in
> +
> +{
> +  options.hardware.dslogic.enable = lib.mkEnableOption "udev rules DreamSourceLab DSLogic devices";

As i understand `lib.mkEnableOption` adds exactly this prefix:

https://github.com/NixOS/nixpkgs/blob/468356287fe4ce68f58fa5cf16e8ed6fc40a1a7f/lib/options.nix#L98

Your suggestion would be true for `lib.mkOption`
