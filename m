From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.dslogic: init
Date: Sat, 29 Nov 2025 10:04:18 +0000
Message-ID: <453877.rc2572929922@nixpkgs.nixlore.dev>
In-Reply-To: <453877.rc2471338830@nixpkgs.nixlore.dev>
References: <453877@nixpkgs.nixlore.dev> <453877.rc2471338830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453877#discussion_r2572929922
X-GitHub-Login: wolfgangwalther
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

The additional "for" would still be required for correct grammatic, right?
