From: "pinarruiz" <pinarruiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sane-airscan`: `libsane-airscan.so.1` No such file or directory
Date: Sun, 16 Aug 2026 19:23:13 +0000
Message-ID: <551744.c5309238432@nixpkgs.nixlore.dev>
In-Reply-To: <551744@nixpkgs.nixlore.dev>
References: <551744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551744#issuecomment-5309238432
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I imagine you test the content of LD_LIBRARY_PATH by opening a terminal emulator inside a graphical session. The display manager of the session is responsible for applying the option environment.sessionVariables. Are you by any chance using an uncommon display manager?

I'm using hyprland, i have it enabled via [nix options](https://search.nixos.org/options?channel=26.05&query=programs.hyprland) and [home manager](https://home-manager-options.extranix.com/?query=wayland.windowManager.hyprland&release=release-26.05)

> Do you have the environment variable set correctly in a tty (CTRL+ALT+F3) ? Do you have the environment variable set correctly with the most vanilla gnome+gdm ?

Yep, so the variable gets lost at somepoint by Hyprland, because on a `tty` it's there, with the `/etc/sane-libs`
