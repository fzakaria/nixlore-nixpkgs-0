From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 411 -> 412
Date: Fri, 16 Oct 2026 15:05:26 +0000
Message-ID: <573344.r5549649682@nixpkgs.nixlore.dev>
In-Reply-To: <573344@nixpkgs.nixlore.dev>
References: <573344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573344#pullrequestreview-5549649682
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/55bfb4d7437bd4e09ab7cba58a43bd68eb310044/pkgs#package-updates

Everything below built/tested on `x86_64-linux` within a Plasma6/X11 session on a recent NixOS 26.05 installation, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/573344/commits/5647dad8b8276ecbb24b92002dd8bfc6b0eac07d) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/55bfb4d7437bd4e09ab7cba58a43bd68eb310044).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *`x86_64-linux`*
- [ ] executables tested on ARCHITECTURE  (*only `xterm`*)
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license matches upstream
- [x] `pkgs{,i686Linux,Static,Cross.aarch64-multiplatform}.xterm` build
- [ ] `pkgs.xterm.tests` build/pass, **up to** `pkgs.xterm.tests.musl = pkgsCross.musl64.xterm`, but that one also fails on [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/55bfb4d7437bd4e09ab7cba58a43bd68eb310044)
- [x] `${pkgsStatic.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` respects color settings in `.Xresources`
- [x] `${pkgs.xterm}/bin/xterm -n my-title` uses proper window name
- [x] `${pkgs.xterm}/bin/xterm python3` starts Python in terminal

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
