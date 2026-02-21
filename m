From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: update ecosystem to 0.11.0
Date: Sat, 21 Feb 2026 07:34:46 +0000
Message-ID: <492535.rc2835946449@nixpkgs.nixlore.dev>
In-Reply-To: <492535.rc2835119168@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev> <492535.rc2835119168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535#discussion_r2835946449
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
> @@ -10,6 +10,7 @@
>    security = {
>      polkit.enable = true;
>      pam.services.swaylock = { };
> +    pam.services.wf-locker = { };

We do the same thing for swaylock.

If I recall correctly, it'll most likely be handled by home manager (in the future).
