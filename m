From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 7.1 -> 7.3
Date: Fri, 30 Oct 2026 21:06:43 +0000
Message-ID: <579549.r5718643850@nixpkgs.nixlore.dev>
In-Reply-To: <579549@nixpkgs.nixlore.dev>
References: <579549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579549#pullrequestreview-5718643850
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/31ecbaca1bdefa45dffc409f0250bd8039ea0010/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/579549/commits/215954bfe9cb53788a7d0a0cc3ff15fd3af0d14d) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/31ecbaca1bdefa45dffc409f0250bd8039ea0010).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license matches upstream
- [x] `pkgs{,Cross.aarch64-multiplatform,Static,i686Linux}.btrfs-progs` build
- [ ] `pkgsCross.musl64.btrfs-progs` cannot be built, as a dependency (`sqlite`) fails
- [x] `pkgs.btrfs-progs.tests` build/pass  (*also tested by @r-ryantm, see above*)
- [x] `mkfs.btrfs` works, result can be mounted/used
- [x] `btrfs subvolume` subcommands `create`, `snapshot`, `delete`, `sync` do what they promise to do

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
