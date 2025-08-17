From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.15 -> 6.16
Date: Sun, 17 Aug 2025 10:30:10 +0000
Message-ID: <434147.r3126289415@nixpkgs.nixlore.dev>
In-Reply-To: <434147@nixpkgs.nixlore.dev>
References: <434147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434147#pullrequestreview-3126289415
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/fbcf476f790d8a217c3eab4e12033dc4a0f6d23c/pkgs#package-updates

##### Reviewed points

Tested after cherry-picking the commit onto [recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/fbcf476f790d8a217c3eab4e12033dc4a0f6d23c).

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86_64-linux*
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*no, `nixpkgs-review` wants to build 5k packages*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `mkfs.btrfs` works, result can be mounted/used
- [x] `btrfs subvolume` subcommands `create`, `snapshot`, `delete`, `sync` do what they promise to do

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
