From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv: 1.12.0 -> 1.12.7
Date: Sun, 08 Nov 2026 06:25:11 +0000
Message-ID: <582234.r5816893561@nixpkgs.nixlore.dev>
In-Reply-To: <582234@nixpkgs.nixlore.dev>
References: <582234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582234#pullrequestreview-5816893561
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/f9a75f41be3a74eab55d3a7679d34ad6cc0da977/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/582234/commits/784e7a61ec2867640eb4eecf93ba83009ec0d79c) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/f9a75f41be3a74eab55d3a7679d34ad6cc0da977).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x64_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `pkgs{,Cross.{aarch64-multiplatform,musl64},Static,i686Linux}.pv` build
- [ ] `pkgs.pv.tests` build/pass  (*already verified by @r-ryantm, see above*)
- [x] `head -c 9999999999 /dev/urandom | pv > /dev/zero` works, looks nice as expected
- [x] `head -c 9999999999 /dev/urandom | pv -cgN 1 | tr -d a-z | tr -d A-Z | pv -cgN 2 > /dev/zero` works, looks nice as expected

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
