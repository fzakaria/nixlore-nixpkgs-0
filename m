From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: nvidia application profile
Date: Wed, 17 Dec 2025 18:58:25 +0000
Message-ID: <468569.rc2628277389@nixpkgs.nixlore.dev>
In-Reply-To: <468569.rc2596162146@nixpkgs.nixlore.dev>
References: <468569@nixpkgs.nixlore.dev> <468569.rc2596162146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468569#discussion_r2628277389
X-GitHub-Login: Denperidge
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

Good catch, thank you!
