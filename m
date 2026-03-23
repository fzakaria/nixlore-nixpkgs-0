From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.19 -> 6.19.1
Date: Mon, 23 Mar 2026 17:46:33 +0000
Message-ID: <501229.r3993526819@nixpkgs.nixlore.dev>
In-Reply-To: <501229@nixpkgs.nixlore.dev>
References: <501229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501229#pullrequestreview-3993526819
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/6c9a78c09ff4d6c21d0319114873508a6ec01655/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/6c9a78c09ff4d6c21d0319114873508a6ec01655).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on `x86_64-linux` (*only a few tested, see below*)
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build (*already done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `mkfs.btrfs` works, result can be mounted/used
- [x] `btrfs subvolume` subcommands `create`, `snapshot`, `delete`, `sync` do what they promise to do

##### Comments

`udiskie` builds on my machine.  ...after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/6c9a78c09ff4d6c21d0319114873508a6ec01655), so maybe there was some problem that got resolved by the updates that happened on `master` in the meantime. It also works as expected (tested within NixOS 25.11 & Plasma), though I only tested with a squashfs image, not with a btrfs image.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
