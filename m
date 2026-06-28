From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Sun, 28 Jun 2026 23:19:58 +0000
Message-ID: <529088.c4827717145@nixpkgs.nixlore.dev>
In-Reply-To: <529088@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#issuecomment-4827717145
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe replace the `NIX_XDG_DESKTOP_PORTAL_DIR = "/run/current-system/sw/share/xdg-desktop-portal/portals";` with `systemd.user.services.flatpak-portal.environment.XDG_DESKTOP_PORTAL_DIR = "/run/current-system/sw/share/xdg-desktop-portal/portals";`?
