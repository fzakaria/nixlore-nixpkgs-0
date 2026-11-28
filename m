From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.8.8 -> 2.8.9
Date: Sat, 28 Nov 2026 19:56:35 +0000
Message-ID: <592306.r6099855254@nixpkgs.nixlore.dev>
In-Reply-To: <592306@nixpkgs.nixlore.dev>
References: <592306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592306#pullrequestreview-6099855254
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/58d0d3e9d527ca7263be6a45d1f86eacdc700dab/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/592306/commits/382faccde66e42b8ccbf0ed21281699e43c929eb) onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/58d0d3e9d527ca7263be6a45d1f86eacdc700dab).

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
- [x] `pkgs{,Cross.{aarch64-multiplatform,musl64},Static,i686Linux}.cryptsetup` build
- [x] `nixosTests.installer.fullDiskEncryption` builds/passes
- [x] `cryptsetup.tests` all build/pass
- [x] sub-commands `luksFormat`, `luksDump`, `luksOpen`, `luksOpen`, `luksAddKey`, `luksKillSlot` are all working as expected (tested with luks2 volumes)

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
