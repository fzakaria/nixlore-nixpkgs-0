From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse3: 3.17.2 -> 3.17.4
Date: Sat, 23 Aug 2025 09:03:25 +0000
Message-ID: <435783.r3147424751@nixpkgs.nixlore.dev>
In-Reply-To: <435783@nixpkgs.nixlore.dev>
References: <435783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435783#pullrequestreview-3147424751
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/20075955deac2583bb12f07151c2df830ef346b4/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86_64-linux*
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More, tested after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/20075955deac2583bb12f07151c2df830ef346b4):

- [x] license still matches upstream
- [x] `sshfs-fuse` build against the updated version, `sshfs` is able to mount remote filesystem and to read/write files
- [x] `fusermount -u` unmounts mounted filesystem

##### Comments

Notifying maintainer @oxalica

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
