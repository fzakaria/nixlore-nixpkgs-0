From: "AlexNabokikh" <AlexNabokikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: XDG_CURRENT_DESKTOP set to start-hyprland when starting with UWSM
Date: Sat, 17 Jan 2026 11:35:33 +0000
Message-ID: <476375.c3763182859@nixpkgs.nixlore.dev>
In-Reply-To: <476375@nixpkgs.nixlore.dev>
References: <476375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476375#issuecomment-3763182859
X-GitHub-Login: AlexNabokikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the unstable branch, UWSM appears to be half-broken or at least doesn't work as before.
The `nh` tool shows that it is removed:
```
REMOVED
[R.] hyprland-uwsm        <none>
```
It seems to be related to #474174

Systemd services only start when I manually do ` systemctl --user start` or explicitly add it to the Hyprland config, which kind of kills the whole purpose of uwsm.

@fufexan is that expected behavior? What is the correct way to start systemd services on Hyprland uwsm now?
