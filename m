From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: glib 2.86.1 -> 2.86.2
Date: Mon, 24 Nov 2025 16:29:17 +0000
Message-ID: <464240.c3571671190@nixpkgs.nixlore.dev>
In-Reply-To: <464240@nixpkgs.nixlore.dev>
References: <464240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464240#issuecomment-3571671190
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I second this, it seems like there is a regression in glib 2.86.1 that makes nautilus extremely laggy and basically unusable.

Nautilus issue: https://gitlab.gnome.org/GNOME/nautilus/-/issues/4014
Glib issue: https://gitlab.gnome.org/GNOME/glib/-/issues/3811

A temporary fix is to remove all trailing slashes from `~/.config/user-dirs.dirs` (eg. `XDG_TEMPLATES_DIR="$HOME/"` -> `XDG_TEMPLATES_DIR="$HOME"`)
