From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 6.17.0 -> 6.18.0
Date: Fri, 05 Dec 2025 11:17:23 +0000
Message-ID: <467039.r3544290106@nixpkgs.nixlore.dev>
In-Reply-To: <467039@nixpkgs.nixlore.dev>
References: <467039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467039#pullrequestreview-3544290106
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/418468ac9527e799809c900eda37cbff999199b6/pkgs#package-updates

##### Reviewed points

Everything below tested on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/418468ac9527e799809c900eda37cbff999199b6):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `iproute2.tests` (= `pkgsStatic.iproute2`) builds/passes
- [x] `pkgsMusl.iproute2` builds
- [x] `pkgs.iproute2`: `ip addr`, `ip link`, `ip route` work as expected
- [x] `pkgsMusl.iproute2`: `ip addr`, `ip link`, `ip route` work as expected
- [x] `pkgsStatic.iproute2`: `ip addr`, `ip link`, `ip route` work as expected

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
