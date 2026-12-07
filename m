From: "TheLimifiedLime" <TheLimifiedLime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betaflight-configurator: 10.10.0 -> 2026.6.2
Date: Mon, 07 Dec 2026 18:58:47 +0000
Message-ID: <587469.rc4830498351@nixpkgs.nixlore.dev>
In-Reply-To: <587469.rc4817386515@nixpkgs.nixlore.dev>
References: <587469@nixpkgs.nixlore.dev> <587469.rc4817386515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587469#discussion_r4830498351
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betaflight-configurator/package.nix b/pkgs/by-name/be/betaflight-configurator/package.nix
> @@ -1,75 +1,83 @@
> [...]
> -      comment = "Betaflight configuration tool";
> -      desktopName = "Betaflight Configurator";
> -      genericName = "Flight controller configuration tool";
> -    })
> +    webkitgtk_4_1
> +    glib-networking
> +    udev
>    ];

Yes, there is now a new [betaflight-app.desktop](https://github.com/betaflight/betaflight-app/blob/2026.6.2/assets/linux/betaflight-app.desktop) with the build:
```
[Desktop Entry]
Categories=Utility;
Comment=Configuration and management application for Betaflight flight controllers.
Exec=betaflight-app
StartupWMClass=betaflight-app
Icon=betaflight-app
Name=Betaflight
Terminal=false
Type=Application
```
