From: "tonyfinn" <tonyfinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: Adding a swatch group breaks the palette docker (Krita 6.0.0)
Date: Sun, 26 Apr 2026 19:38:05 +0000
Message-ID: <511894.c4322841242@nixpkgs.nixlore.dev>
In-Reply-To: <511894@nixpkgs.nixlore.dev>
References: <511894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511894#issuecomment-4322841242
X-GitHub-Login: tonyfinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's strange, that appimage works for me (I'm on Wayland Hyprland), which desktop environment are you on?

KDE Plasma on Wayland

> And perhaps can you try running it with clean XDG folders? Like this: HOME=$(mktemp -d) XDG_DATA_HOME=$(mktemp -d) XDG_CACHE_HOME=$(mktemp -d) XDG_CONFIG_HOME=$(mktemp -d) appimage-run ~/Downloads/krita-6.1.0-prealpha-1bc5daf47f-x86_64.AppImage

Still the same result, unfortunately.

(For what it's worth, the 5.3.0 and 6.0.0 app images do run, so I don't think it's the app image environment)
