From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-hyprland: 1.4.1 -> 1.5.0
Date: Wed, 28 Oct 2026 14:37:27 +0000
Message-ID: <580005.rc4401923223@nixpkgs.nixlore.dev>
In-Reply-To: <580005.rc4401750281@nixpkgs.nixlore.dev>
References: <580005@nixpkgs.nixlore.dev> <580005.rc4401750281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580005#discussion_r4401923223
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
> @@ -1,40 +1,41 @@
> [...]
>    pkg-config,
> -  wrapQtAppsHook,
>    nix-update-script,
> +  aquamarine,
> +  cairo,
>    grim,
> +  hyprgraphics,
>    hyprland,

It still shells out to `hyprctl` (https://github.com/hyprwm/xdg-desktop-portal-hyprland/blob/d1467fea8d1895cb7835829c2fbb271a0d37760a/src/helpers/MiscFunctions.cpp#L28-L32).
