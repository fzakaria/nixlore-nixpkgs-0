From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ovito: crash on launching filechooser on gnome
Date: Mon, 06 Apr 2026 13:33:18 +0000
Message-ID: <507195.c4192525434@nixpkgs.nixlore.dev>
In-Reply-To: <507195@nixpkgs.nixlore.dev>
References: <507195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507195#issuecomment-4192525434
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would guess there is a reasonable chance you have an issue with your [xdg-desktop-portal](https://flatpak.github.io/xdg-desktop-portal/) setup? This is a DBUS interface used to bring up the file chooser menu. I would highly recommend digging in a bit to your NixOS `xdg.portal` settings.
