From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: show config.system.nixos.distroName value in menu
Date: Sun, 05 Apr 2026 10:41:56 +0000
Message-ID: <506539.rc3036705221@nixpkgs.nixlore.dev>
In-Reply-To: <506539.patch.450c46303fa3@nixpkgs.nixlore.dev>
References: <506539@nixpkgs.nixlore.dev> <506539.patch.450c46303fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506539#discussion_r3036705221
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/limine/distroName.nix b/nixos/tests/limine/distroName.nix
> @@ -0,0 +1,30 @@
> [...]
> +      virtualisation.useEFIBoot = true;
> +
> +      boot.loader.efi.canTouchEfiVariables = true;
> +      boot.loader.limine.enable = true;
> +      boot.loader.limine.efiSupport = true;
> +      boot.loader.timeout = 0;
> +
> +      system.nixos.distroName = "BestDistroEver";

😆
