From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: migrate to by-name
Date: Tue, 02 Dec 2025 15:55:46 +0000
Message-ID: <465982.rc2581810148@nixpkgs.nixlore.dev>
In-Reply-To: <465982.patch.dc29b7937a03@nixpkgs.nixlore.dev>
References: <465982@nixpkgs.nixlore.dev> <465982.patch.dc29b7937a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465982#discussion_r2581810148
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klipper-firmware/package.nix b/pkgs/by-name/kl/klipper-firmware/package.nix
> @@ -14,8 +14,9 @@ args@{
>    avrdude,
>    stm32flash,
>    klipper-flash,
> +  simulatorConfig,
>    mcu ? "mcu",
> -  firmwareConfig ? ./simulator.cfg,
> +  firmwareConfig ? simulatorConfig,

makes no sense to reference twice
