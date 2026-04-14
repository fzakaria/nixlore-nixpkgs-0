From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 407 -> 409
Date: Tue, 14 Apr 2026 10:20:42 +0000
Message-ID: <509746.r4105153649@nixpkgs.nixlore.dev>
In-Reply-To: <509746@nixpkgs.nixlore.dev>
References: <509746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509746#pullrequestreview-4105153649
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/4c1018dae018162ec878d42fec712642d214fdfa/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, within NixOS 25.11 (X11/Plasma6), after cherry-picking the commit onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/4c1018dae018162ec878d42fec712642d214fdfa).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on `x86_64-linux` (*only `bin/xterm`*)
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `xterm.tests` build/pass
- [x] `xterm` starts and shows window
- [x] `xterm` respects color settings in `.Xresources`
- [x] `xterm -n my-title` uses proper window name
- [x] `xterm python3` starts Python in terminal

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
