From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 7.1.0 -> 7.2.0
Date: Sat, 03 Oct 2026 08:48:22 +0000
Message-ID: <562122.r5399792073@nixpkgs.nixlore.dev>
In-Reply-To: <562122@nixpkgs.nixlore.dev>
References: <562122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562122#pullrequestreview-5399792073
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/c59305bab2065cfecc4944690d9eedbb56f3a9fa/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/562122/commits/61e263f722507d21cd821f7c70713041552f9b4e) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/c59305bab2065cfecc4944690d9eedbb56f3a9fa).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *`x86_64-linux`*
- [ ] executables tested on ARCHITECTURE  (*only `ip`, see below*)
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license matches upstream
- [x] `pkgs{,i686Linux,Static,Cross.aarch64-multiplatform}.iproute2` build; this includes `pkgs.iproute2.passthru.tests` = `pkgsStatic.iproute2`
- [x] `ip link`, `ip addr`, `iproute` produce plausible output for `pkgs{,Static}.iproute2`

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
