From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: add virtualization and firmware support
Date: Mon, 03 Nov 2025 13:45:42 +0000
Message-ID: <456698.rc2486545176@nixpkgs.nixlore.dev>
In-Reply-To: <456698.rc2479971890@nixpkgs.nixlore.dev>
References: <456698@nixpkgs.nixlore.dev> <456698.rc2479971890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456698#discussion_r2486545176
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/firmware.nix b/nixos/modules/hardware/facter/firmware.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  inherit (config.hardware.facter) report;
> +  isBaremetal = config.hardware.facter.detected.virtualisation.none.enable;
> +  hasAmdCpu = facterLib.hasAmdCpu report;
> +  hasIntelCpu = facterLib.hasIntelCpu report;
> +in
> +{
> +  imports = [ ./virtualisation.nix ];

Dropped.
