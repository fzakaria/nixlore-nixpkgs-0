From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpdump: 4.99.6 -> 4.99.7
Date: Wed, 30 Sep 2026 17:59:48 +0000
Message-ID: <566965.r5370060661@nixpkgs.nixlore.dev>
In-Reply-To: <566965@nixpkgs.nixlore.dev>
References: <566965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566965#pullrequestreview-5370060661
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/7a0f122f5090cf4c2ade2a13a0e229d4e19ba71f/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/566965/commits/cdc46a7e067839aa6c6a4d50745bbd26cb28f523) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/7a0f122f5090cf4c2ade2a13a0e229d4e19ba71f).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*[already done by @trofi](https://github.com/NixOS/nixpkgs/pull/566965#issuecomment-5840193829)*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] collected some traffic with `tcpdump -i eth0 -U -w - | wireshark -k -i -`, works nice
- [x] `nixosTests.{ulogd,libreswan{,-nat}}` build/pass (they use `tcpdump` in one way or another)
- [x] `pkgs{,i686Linux,Static,Cross.aarch64-multiplatform}.tcpdump` build
- [ ] `pkgs.tcpdump.passthru.tests`  *does not exist*

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
