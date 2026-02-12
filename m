From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.18 -> 6.19
Date: Thu, 12 Feb 2026 19:30:47 +0000
Message-ID: <489546.r3793201733@nixpkgs.nixlore.dev>
In-Reply-To: <489546@nixpkgs.nixlore.dev>
References: <489546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489546#pullrequestreview-3793201733
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/d6c71932130818840fc8fe9509cf50be8c64634f/pkgs#package-updates

##### Reviewed points

Everything below built/tested on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/d6c71932130818840fc8fe9509cf50be8c64634f).

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified (*none*)
- [x] the motives for any special packaging choices are documented (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (*none*)
- [x] patches that are remotely available are fetched rather than vendored (*none*)

More:

- [x] license still matches upstream
- [x] `nixosTests.brscan5` and `nixosTests.rtkit` build/pass (both employ `strace`)
- [x] `strace true`
- [x] `echo . . . . | strace -ff --output=/tmp/strace.log -ttt xargs -n1 -P4 true`
- [x] `strace-log-merge strace.log`

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
