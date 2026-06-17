From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iproute2: 7.0.0 -> 7.1.0
Date: Wed, 17 Jun 2026 18:31:58 +0000
Message-ID: <532442.r4518566474@nixpkgs.nixlore.dev>
In-Reply-To: <532442@nixpkgs.nixlore.dev>
References: <532442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532442#pullrequestreview-4518566474
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/532442/commits/ef9a5555f45dfa4a2094bd06a2457934298afd6c) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/567a49d1913ce81ac6e9582e3553dd90a955875f).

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

More:

- [x] license still matches upstream
- [x] `iproute2.tests` (= `pkgsStatic.iproute2`) builds/passes
- [x] `pkgs.iproute2`: `ip addr`, `ip link`, `ip route` work as expected
- [x] `pkgsMusl.iproute2`: `ip addr`, `ip link`, `ip route` work as expected
- [x] `pkgsStatic.iproute2`: `ip addr`, `ip link`, `ip route` work as expected

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
