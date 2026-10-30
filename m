From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 7.2.0 -> 7.3.0
Date: Fri, 30 Oct 2026 21:06:40 +0000
Message-ID: <578192.r5718643471@nixpkgs.nixlore.dev>
In-Reply-To: <578192@nixpkgs.nixlore.dev>
References: <578192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578192#pullrequestreview-5718643471
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/31ecbaca1bdefa45dffc409f0250bd8039ea0010/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/578192/commits/2bf1cb9e1c0e3526ebb401dfbdc3a798a08b6ae4) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/31ecbaca1bdefa45dffc409f0250bd8039ea0010).

##### Reviewed points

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

- [x] license matches upstream
- [x] `pkgs{,Cross.aarch64-multiplatform,Static,i686Linux}.iproute2` build
- [ ] `pkgsCross.musl64.iproute2` cannot be built, as a dependency (`sqlite`) fails
- [x] `pkgs.iproute2.tests` build/pass  (*also tested by @r-ryantm, see above*)
- [x] `ip link`, `ip addr`, `ip route` produce plausible output for `pkgs{,Static}.iproute2`

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
