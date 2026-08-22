From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add bluez experimental option
Date: Sat, 22 Aug 2026 21:05:54 +0000
Message-ID: <551512.rc3837013784@nixpkgs.nixlore.dev>
In-Reply-To: <551512.rc3836966719@nixpkgs.nixlore.dev>
References: <551512@nixpkgs.nixlore.dev> <551512.rc3836966719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551512#discussion_r3837013784
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -54,6 +54,8 @@ in
>  
>        hsphfpd.enable = mkEnableOption "support for hsphfpd[-prototype] implementation";
>  
> +      experimental.enable = mkEnableOption "support for experimental D-Bus interfaces";

I honestly didn't know such a setting existed. I'll try that out, and if it works we can just close this PR.
