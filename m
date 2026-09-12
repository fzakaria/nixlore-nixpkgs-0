From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.8.7 -> 2.8.8
Date: Sat, 12 Sep 2026 12:24:33 +0000
Message-ID: <561112.r5186406488@nixpkgs.nixlore.dev>
In-Reply-To: <561112@nixpkgs.nixlore.dev>
References: <561112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561112#pullrequestreview-5186406488
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/8ce4ef6cb6f871616146b9fe26d2a5ae594e94fe/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/561112/commits/24e4fd53413b4bc1a3294da4d1a7d66af9614452) onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/8ce4ef6cb6f871616146b9fe26d2a5ae594e94fe).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `nixosTests.luks` builds/passes
- [ ] `cryptsetup.tests` all build/pass (*already checked by @r-ryantm, see above*)
- [x] sub-commands `luksFormat`, `luksDump`, `luksOpen`, `luksOpen`, `luksAddKey`, `luksKillSlot` are all working as expected (tested with luks2 volumes)
- [x] `pkgs{Static,Cross.aarch64-multiplatform}.cryptsetup` build

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
