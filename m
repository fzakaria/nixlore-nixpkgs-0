From: "7system7" <7system7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Sat, 03 Jan 2026 20:16:15 +0000
Message-ID: <475202.c3707327407@nixpkgs.nixlore.dev>
In-Reply-To: <475202@nixpkgs.nixlore.dev>
References: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202#issuecomment-3707327407
X-GitHub-Login: 7system7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loosely related, but whoever find this ticket and came from Arch btw, you can downgrade the package too (If you have it in cache, it is quite simple.)

```bash
sudo pacman -U file:///var/cache/pacman/pkg/wireplumber-0.5.12-1-x86_64.pkg.tar.zst file:///var/cache/pacman/pkg/libwireplumber-0.5.12-1-x86_64.pkg.tar.zst
```

Change `/etc/pacman.conf`
```bash
IgnorePkg   = libwireplumber wireplumber
```
