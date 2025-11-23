From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {bitmap,editres,fonttosfnt,iceauth,oclock,setxkbmap}: refactor & move to pkgs/by-name from xorg namespace
Date: Sun, 23 Nov 2025 01:00:14 +0000
Message-ID: <464137.c3567263186@nixpkgs.nixlore.dev>
In-Reply-To: <464137@nixpkgs.nixlore.dev>
References: <464137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464137#issuecomment-3567263186
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eeek
```
$ git blame nixos/modules/services/x11/xserver.nix -L 838,838
Blaming lines: 100% (1/1), done.
6920f43f1cc6d modules/services/x11/xserver/default.nix (Eelco Dolstra 2009-09-10 12:37:33 +0000 838)         xorg.iceauth # required for KDE applications (it's called by dcopserver)
```
dcopserver hasn't been around since the end of kde3 (2008)
