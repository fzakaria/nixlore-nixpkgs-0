From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.7b -> 3.7c
Date: Sat, 22 Aug 2026 07:31:57 +0000
Message-ID: <554830.r4999497476@nixpkgs.nixlore.dev>
In-Reply-To: <554830@nixpkgs.nixlore.dev>
References: <554830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554830#pullrequestreview-4999497476
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/ffb3c9b700e759be2ef13237c9d8f953b32a1e46/pkgs#package-updates

Everything below built/tested on `x86_64-linux` inside a current NixOS 26.05, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/554830/commits/a7d87a60ccdfcd3b8fe9a8329a79e99ffd14a29f) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/ffb3c9b700e759be2ef13237c9d8f953b32a1e46).

##### Reviewed points

- [x] package name fits guidelines  (*not touched*)
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  ([*already done by @trofi*](https://github.com/NixOS/nixpkgs/pull/554830#issuecomment-5362661464))
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [ ] license still matches upstream (*see below*)

Verified some tmux functionality:

- [x] change key bindings
- [x] split windows
- [x] define an individual colorful status line with variable expansion
- [x] clock mode
- [x] detach & re-attach

##### Possible improvements

I'm not sure if that changed recently, but at the moment, [our build recipe claims `tmux` is licensed under the BSD 3-Clause Clear License (`bsd3`)](https://github.com/NixOS/nixpkgs/blob/ffb3c9b700e759be2ef13237c9d8f953b32a1e46/pkgs/by-name/tm/tmux/package.nix#L116), but from looking at [`COPYING`](https://github.com/tmux/tmux/blob/3.7c/COPYING) or at [`tmux.c`](https://github.com/tmux/tmux/blob/3.7c/tmux.c), it likely should be the ISC License (`isc`).

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
