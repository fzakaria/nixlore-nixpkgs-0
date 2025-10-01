From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.16.1 -> 6.17
Date: Wed, 01 Oct 2025 13:58:17 +0000
Message-ID: <447576.r3289310049@nixpkgs.nixlore.dev>
In-Reply-To: <447576@nixpkgs.nixlore.dev>
References: <447576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447576#pullrequestreview-3289310049
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/e9f00bd893984bc8ce46c895c3bf7cac95331127/pkgs#package-updates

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

More, tested after cherry-picking the commit together with https://github.com/NixOS/nixpkgs/pull/441972 onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/e9f00bd893984bc8ce46c895c3bf7cac95331127):

- [x] license still matches upstream
- [x] `mkfs.btrfs` works, result can be mounted/used
- [x] `btrfs subvolume` subcommands `create`, `snapshot`, `delete`, `sync` do what they promise to do

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
