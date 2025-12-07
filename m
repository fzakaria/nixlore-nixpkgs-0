From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: nvidia application profile
Date: Sun, 07 Dec 2025 08:35:25 +0000
Message-ID: <468569.rc2596162146@nixpkgs.nixlore.dev>
In-Reply-To: <468569.patch.879ddb5e5cc7@nixpkgs.nixlore.dev>
References: <468569@nixpkgs.nixlore.dev> <468569.patch.879ddb5e5cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468569#discussion_r2596162146
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -53,6 +53,33 @@ in
>            # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
>            extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
>          };
> +
> +        # Recommended for Nvidia GPU's
> +        # https://github.com/YaLTeR/niri/wiki/Important-

Broken link? Should probably be <https://github.com/YaLTeR/niri/wiki/Nvidia#high-vram-usage-fix> or <https://yalter.github.io/niri/Nvidia.html#high-vram-usage-fix>
