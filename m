From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: 409 -> 410
Date: Mon, 04 May 2026 16:42:43 +0000
Message-ID: <516065.r4221774370@nixpkgs.nixlore.dev>
In-Reply-To: <516065@nixpkgs.nixlore.dev>
References: <516065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516065#pullrequestreview-4221774370
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/15f4ee454b1dce334612fa6843b3e05cf546efab/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, within NixOS 25.11, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/516065/commits/29fae519b108d719d8204c3b56284560e9a066e0) together with https://github.com/NixOS/nixpkgs/pull/509746 onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/15f4ee454b1dce334612fa6843b3e05cf546efab).

##### Reviewed points

- [x] package name fits guidelines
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
- [x] `xterm.tests` build/pass
- [x] `xterm` starts and shows window
- [x] `xterm` respects color settings in `.Xresources`
- [x] `xterm -n my-title` uses proper window name
- [x] `xterm python3` starts Python in terminal

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
