From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.4.14 -> 2.4.15
Date: Fri, 28 Nov 2025 20:02:21 +0000
Message-ID: <465756.r3519858030@nixpkgs.nixlore.dev>
In-Reply-To: <465756@nixpkgs.nixlore.dev>
References: <465756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465756#pullrequestreview-3519858030
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/2fad6eac6077f03fe109c4d4eb171cf96791faa4/pkgs#package-updates

##### Reviewed points

Everything below built/tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/2fad6eac6077f03fe109c4d4eb171cf96791faa4).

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

- [x] license still matches upstream
- [ ] `cups.tests` build/pass (*already tested by @r-ryantm*)
- [x] printing works: `cups` called printer filters and backends as expected.  (I didn't print on real printer hardware, but verified that backends are invoked and data is delivered to them.)

##### Comments

According to the [release notes](https://github.com/OpenPrinting/cups/releases/tag/v2.4.15), this fixes DoS issues [CVE-2025-58436](https://github.com/OpenPrinting/cups/security/advisories/GHSA-8wpw-vfgm-qrrr) and [CVE-2025-61915](https://github.com/OpenPrinting/cups/security/advisories/GHSA-hxm8-vfpq-jrfc).

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
