From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-hyprland: 1.4.1 -> 1.5.0
Date: Wed, 28 Oct 2026 14:22:49 +0000
Message-ID: <580005.rc4401750281@nixpkgs.nixlore.dev>
In-Reply-To: <580005.patch.1b4b92c3af3e@nixpkgs.nixlore.dev>
References: <580005@nixpkgs.nixlore.dev> <580005.patch.1b4b92c3af3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580005#discussion_r4401750281
X-GitHub-Login: fxzzi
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

xdph no longer uses hyprland in build: https://github.com/hyprwm/xdg-desktop-portal-hyprland/commit/e87ae7823e7bf0601385220c69b5a3b245123fc5#diff-4e3bd328e4c998f53b19da7639df45b2db63601be4b4343534880adfbeaa5840L7
