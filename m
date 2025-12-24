From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 404 -> 406
Date: Wed, 24 Dec 2025 12:17:35 +0000
Message-ID: <471788.r3610860033@nixpkgs.nixlore.dev>
In-Reply-To: <471788@nixpkgs.nixlore.dev>
References: <471788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471788#pullrequestreview-3610860033
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/a6531044f6d0bef691ea18d4d4ce44d0daa6e816/pkgs#package-updates

##### Reviewed points

Everything below tested on `x86_64-linux`, after cherry-picking https://github.com/NixOS/nixpkgs/pull/470602, https://github.com/NixOS/nixpkgs/pull/466746 and [the commit of the pull request at hand](https://github.com/NixOS/nixpkgs/pull/471788/commits/a5ee8a8cbaa2264f4e565dbe0cc31eb05a1562b6) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/a6531044f6d0bef691ea18d4d4ce44d0daa6e816):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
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

I reaffirm my approval.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
