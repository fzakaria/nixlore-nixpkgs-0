From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betaflight-configurator: 10.10.0 -> 2026.6.2
Date: Sun, 06 Dec 2026 15:16:49 +0000
Message-ID: <587469.rc4817386515@nixpkgs.nixlore.dev>
In-Reply-To: <587469.patch.962c618dcad3@nixpkgs.nixlore.dev>
References: <587469@nixpkgs.nixlore.dev> <587469.patch.962c618dcad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587469#discussion_r4817386515
X-GitHub-Login: pbsds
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

does the new build include a desktop entry?
