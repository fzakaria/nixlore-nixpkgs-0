From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Sun, 16 Nov 2025 13:09:18 +0000
Message-ID: <444137.c3538736084@nixpkgs.nixlore.dev>
In-Reply-To: <444137@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#issuecomment-3538736084
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works well for me (with the wrapper), except for theming:
```
(librepods:18744): Gtk-WARNING **: 14:09:26.881: Unable to locate theme engine in module_path: "adwaita",
Fontconfig warning: using without calling FcInit()
[...]
qt.qpa.theme.gnome: dbus reply error: [ "org.freedesktop.DBus.Error.AccessDenied" ] "Portal operation not allowed: Unable to open /proc/18521/root"
```
