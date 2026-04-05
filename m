From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.kdeconnect: bluetooth configuration incomplete
Date: Sun, 05 Apr 2026 11:10:08 +0000
Message-ID: <479507.c4188717761@nixpkgs.nixlore.dev>
In-Reply-To: <479507@nixpkgs.nixlore.dev>
References: <479507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479507#issuecomment-4188717761
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running KDE Plasma on NixOS 25.11, with login via greetd, and also cannot get KDE Connect to detect the KDE Connect on my phone when there is only a Bluetooth connection between them, because they are connected to different WiFis.

I tried the workaround of creating a `kdeconnect-bluetooth.conf` file from https://github.com/NixOS/nixpkgs/issues/479507#issue-3806150395, but without success.

```
❯ loginctl
SESSION  UID USER      SEAT  LEADER CLASS   TTY  IDLE SINCE
     23 1000 [USER]    seat0 58618  user    tty1 no   -
     24 1000 [USER]    -     58724  manager -    no   -

2 sessions listed.
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`
```
