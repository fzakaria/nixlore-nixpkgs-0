From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: 5.8.1 -> 5.8.2
Date: Sat, 20 Dec 2025 12:57:34 +0000
Message-ID: <472286.r3601098323@nixpkgs.nixlore.dev>
In-Reply-To: <472286@nixpkgs.nixlore.dev>
References: <472286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472286#pullrequestreview-3601098323
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/c6245e83d836d0433170a16eb185cefe0572f8b8/pkgs#package-updates

##### Reviewed points

Everything below tested on `x86_64-linux`, after cherry-picking the pull request at hand onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/c6245e83d836d0433170a16eb185cefe0572f8b8):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] `pkgs.xz.tests` builds/passes
- [x] `xz -v <in >out` compresses
- [x] `xz -dv <in >out` decompresses

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
