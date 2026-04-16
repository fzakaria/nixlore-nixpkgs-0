From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 407 -> 409
Date: Thu, 16 Apr 2026 10:20:08 +0000
Message-ID: <509746.r4120101328@nixpkgs.nixlore.dev>
In-Reply-To: <509746@nixpkgs.nixlore.dev>
References: <509746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509746#pullrequestreview-4120101328
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/4bd9165a9165d7b5e33ae57f3eecbcb28fb231c9/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, within NixOS 25.11 (X11/Plasma6), after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/509746/commits/98942d4ba09b27c8d1b4ac78c0222518e121f0b5) onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/4bd9165a9165d7b5e33ae57f3eecbcb28fb231c9).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidepr509746.xterm.mdlines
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
