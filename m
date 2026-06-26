From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: 1.8.1.1 -> 1.8.1.2
Date: Fri, 26 Jun 2026 12:47:02 +0000
Message-ID: <535404.r4579533086@nixpkgs.nixlore.dev>
In-Reply-To: <535404@nixpkgs.nixlore.dev>
References: <535404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535404#pullrequestreview-4579533086
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs#package-updates

Everything below built/tested on `x86_64-linux` inside a current NixOS 26.05, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/535404/commits/2a567867307bdff584db00ba93b9a6d320ad136b) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/567a49d1913ce81ac6e9582e3553dd90a955875f).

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
- [x] `socat.tests` build/pass
- [x] `pkgsCross.aarch64-multiplatform.socat` builds
- [x] `${pkgs.socat}/bin/socat tcp-listen:12345 -` works fine
- [x] `${pkgsMusl.socat}/bin/socat tcp-listen:12345 -` works fine
- [x] `${pkgsStatic.socat}/bin/socat tcp-listen:12345 -` works fine

##### Comments

[Fixes CVE-2026-56123](https://github.com/NixOS/nixpkgs/issues/535593)

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
