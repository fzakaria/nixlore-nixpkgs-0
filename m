From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod: sync Kconfig (2026-10-30)
Date: Fri, 30 Oct 2026 23:05:38 +0000
Message-ID: <581152.rc4429218559@nixpkgs.nixlore.dev>
In-Reply-To: <581152.patch.ae8b68c23ccc@nixpkgs.nixlore.dev>
References: <581152@nixpkgs.nixlore.dev> <581152.patch.ae8b68c23ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581152#discussion_r4429218559
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -88,6 +90,20 @@ let
> [...]
> +            ANDROID_BINDER_IPC = lib.mkOverride 60 module;
> +            ANDROID_BINDERFS = lib.mkOverride 60 module;
> +
> +            # Valve's Steam Deck EC sensors / MFD core and LEDs driver
> +            MFD_STEAMDECK = module;
> +            SENSORS_STEAMDECK = module;
> +            LEDS_STEAMDECK = module;
> +            EXTCON_STEAMDECK = module;

Aren't these already set to module in the config?
