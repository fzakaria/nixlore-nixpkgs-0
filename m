From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.hailo8, hailo8-firmware: fix installation and modernize
Date: Wed, 25 Nov 2026 07:16:05 +0000
Message-ID: <592652.rc4691584017@nixpkgs.nixlore.dev>
In-Reply-To: <592652.rc4684368299@nixpkgs.nixlore.dev>
References: <592652@nixpkgs.nixlore.dev> <592652.rc4684368299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592652#discussion_r4691584017
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hailo8-firmware/package.nix b/pkgs/by-name/ha/hailo8-firmware/package.nix
> @@ -25,15 +32,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
>    meta = {
>      description = "Hailo 8 AI Accelerator firmware";
>      downloadPage = "https://github.com/hailo-ai/hailort-drivers/blob/hailo8/download_firmware.sh";
> -    # https://github.com/hailo-ai/hailort/blob/master/hailort/hailo_firmware_eula
>      license = lib.licenses.unfreeRedistributable;
> +    sourceProvenance = [ lib.sourceTypes.binaryFirmware ];

@mweinelt I'm gonna guess that you agree with Joe. I followed his suggestion. If not, feel free to mark this as unresolved
