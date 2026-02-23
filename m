From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 406 -> 407
Date: Mon, 23 Feb 2026 17:35:24 +0000
Message-ID: <491655.r3842549196@nixpkgs.nixlore.dev>
In-Reply-To: <491655@nixpkgs.nixlore.dev>
References: <491655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491655#pullrequestreview-3842549196
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/0182a361324364ae3f436a63005877674cf45efb/pkgs#package-updates

##### Reviewed points

Everything below built/tested on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/0182a361324364ae3f436a63005877674cf45efb).

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build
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
