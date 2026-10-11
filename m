From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mango: import wayland-session.nix
Date: Sun, 11 Oct 2026 23:20:33 +0000
Message-ID: <572987.rc4243671397@nixpkgs.nixlore.dev>
In-Reply-To: <572987.rc4243516296@nixpkgs.nixlore.dev>
References: <572987@nixpkgs.nixlore.dev> <572987.rc4243516296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572987#discussion_r4243671397
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/mango.nix b/nixos/modules/programs/wayland/mango.nix
> @@ -22,35 +22,41 @@ in
> [...]
> +
> +        # Necessary Wayland plumbing
> +        xdg.portal = {
> +          enable = true;
> +
> +          extraPortals = with pkgs; [
> +            xdg-desktop-portal-wlr
> +            xdg-desktop-portal-gtk

@kkanden check if we need the wlr import though first
