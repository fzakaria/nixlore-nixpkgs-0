From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/firmware: remove restrictive hardware.enableAllFirmware assertion
Date: Tue, 30 Sep 2025 17:50:04 +0000
Message-ID: <441240.rc2392392420@nixpkgs.nixlore.dev>
In-Reply-To: <441240.rc2331538967@nixpkgs.nixlore.dev>
References: <441240@nixpkgs.nixlore.dev> <441240.rc2331538967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441240#discussion_r2392392420
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
> @@ -36,7 +36,7 @@ in
>  
>    options = {
>  
> -    hardware.enableAllFirmware = lib.mkEnableOption "all firmware regardless of license";
> +    hardware.enableAllFirmware = lib.mkEnableOption "all firmware, including unfree packages that must be explictly allowed. Alternatively, use the hardware.enableRedistributableFirmware option";

> This one looks good to me

This is done in commit https://github.com/NixOS/nixpkgs/pull/441240/commits/aa047cc668e925fe6dbc8c4e5b166ff07fc0c038 ("nixos/firmware: mention enableAllFirmware including unfree packages").
