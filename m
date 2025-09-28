From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.16 -> 6.16.1
Date: Sun, 28 Sep 2025 07:25:05 +0000
Message-ID: <441972.r3275662158@nixpkgs.nixlore.dev>
In-Reply-To: <441972@nixpkgs.nixlore.dev>
References: <441972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441972#pullrequestreview-3275662158
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/e643668fd71b949c53f8626614b21ff71a07379d/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More, tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/e643668fd71b949c53f8626614b21ff71a07379d):

- [x] license still matches upstream
- [x] `mkfs.btrfs` works, result can be mounted/used
- [x] `btrfs subvolume` subcommands `create`, `snapshot`, `delete`, `sync` do what they promise to do


##### Comments

*   Notifying maintainer @7c6f434c

*   Not sure why one of the automated tests fails.  Maybe closing and repoening the PR would help.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
