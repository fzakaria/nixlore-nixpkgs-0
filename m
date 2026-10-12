From: "kkanden" <kkanden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mango: import wayland-session.nix
Date: Mon, 12 Oct 2026 13:26:47 +0000
Message-ID: <572987.rc4248537666@nixpkgs.nixlore.dev>
In-Reply-To: <572987.rc4243846480@nixpkgs.nixlore.dev>
References: <572987@nixpkgs.nixlore.dev> <572987.rc4243846480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572987#discussion_r4248537666
X-GitHub-Login: kkanden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/mango.nix b/nixos/modules/programs/wayland/mango.nix
> @@ -22,35 +22,36 @@ in
> [...]
> -    # Necessary Wayland plumbing
> -    xdg.portal = {
> -      enable = true;
> -
> -      extraPortals = with pkgs; [
> -        xdg-desktop-portal-wlr
> -        xdg-desktop-portal-gtk
> -      ];

xdg.portal.wlr.enable adds this:
https://github.com/NixOS/nixpkgs/blob/b726e07b6797dcf1528adec3d5498f7ebf4c6faf/nixos/modules/config/xdg/portals/wlr.nix#L58-L61
where package is xdg-desktop-portal-wlr so i'm guessing it's equivalent
