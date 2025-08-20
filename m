From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: 2.8.0 -> 2.8.1
Date: Wed, 20 Aug 2025 13:26:24 +0000
Message-ID: <434959.r3136602964@nixpkgs.nixlore.dev>
In-Reply-To: <434959@nixpkgs.nixlore.dev>
References: <434959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434959#pullrequestreview-3136602964
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

#### Review per https://github.com/NixOS/nixpkgs/tree/fbcf476f790d8a217c3eab4e12033dc4a0f6d23c/pkgs#package-updates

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

More, tested after rebasing the branch onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/fbcf476f790d8a217c3eab4e12033dc4a0f6d23c):

- [x] license still matches upstream
- [x] `cryptsetup.tests` build/succeed
- [x] sub-commands `luksFormat`, `luksDump`, `luksOpen`, `luksOpen`, `luksAddKey`, `luksKillSlot` are all working as expected (tested with luks2 volumes)
