From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 410 -> 411
Date: Sat, 29 Aug 2026 07:11:08 +0000
Message-ID: <556210.r5057244723@nixpkgs.nixlore.dev>
In-Reply-To: <556210@nixpkgs.nixlore.dev>
References: <556210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556210#pullrequestreview-5057244723
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/9fbb54b33e91ee4ca368e35a78e0613c720600b3/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, within NixOS 25.11 (Plasma6/X11), after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/556210/commits/a6507fbe77c2e231bd462e55542e3533b0b99dcf) onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/9fbb54b33e91ee4ca368e35a78e0613c720600b3).

##### Reviewed points

- [x] package name fits guidelines  (*unchanged*)
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on `x86_64-linux`  (*only `bin/xterm`*)
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `pkgs.xterm.tests` build/pass
- [x] `pkgsCross.aarch64-multiplatform.xterm` builds
- [x] `${pkgsStatic.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` respects color settings in `.Xresources`
- [x] `${pkgs.xterm}/bin/xterm -n my-title` uses proper window name
- [x] `${pkgs.xterm}/bin/xterm python3` starts Python in terminal

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
