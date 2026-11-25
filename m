From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hylafaxplus: 7.0.11 -> 7.0.12
Date: Wed, 25 Nov 2026 17:26:10 +0000
Message-ID: <593046.r6062037561@nixpkgs.nixlore.dev>
In-Reply-To: <593046@nixpkgs.nixlore.dev>
References: <593046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593046#pullrequestreview-6062037561
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/2786a2a72088ecf32aea5b3ec52099e6a7cff78f/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after rebasing [the branch](https://github.com/NixOS/nixpkgs/pull/593046/commits/0d6a4e0832a8708f4d28f849938944a27d4b70fd) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/2786a2a72088ecf32aea5b3ec52099e6a7cff78f).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] `pkgs.hylafaxplus` builds successfully
- [x] `pkgsi686Linux.hylafaxplus` builds successfully
- [ ] `pkgsCross.aarch64-multiplatform.hylafaxplus` cannot build as `sharutils` fails
- [ ] `pkgsCross.musl64.hylafaxplus` cannot build as `tzdata` fails
- [ ] `pkgsStatic.hylafaxplus` cannot build as `linux-pam` is not supported on that platform
- [x] sending and receiving faxes works
- [x] sending to unresponsive or busy number returns the expected error
- [x] sending over a flaky line (random connection interruptions) causes automatic retries as expected

##### Comments

As I don't see anything security-relevant in the changelog, I refrain from adding backport labels.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
