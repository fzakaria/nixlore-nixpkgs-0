From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.99.2 -> 4.99.3
Date: Wed, 13 May 2026 10:20:52 +0000
Message-ID: <519615.r4280573882@nixpkgs.nixlore.dev>
In-Reply-To: <519615@nixpkgs.nixlore.dev>
References: <519615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519615#pullrequestreview-4280573882
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/da5ad661ba4e5ef59ba743f0d112cbc30e474f32/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/519615/commits/e2c94c46d5fcd6ef14083b8172bbf169e24b41ce) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/da5ad661ba4e5ef59ba743f0d112cbc30e474f32).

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

- [x] license still matches upstream
- [x] with proper config file, exim accepts emails via SMTP port 25 and forwards them via `local_delivery` to dovecot (tested with dovecot 2.4.4 from https://github.com/NixOS/nixpkgs/pull/519492)

##### Possible improvements

The `changelog` URL is outdated, as [exim moved away from Github](https://github.com/Exim/exim/commit/84030909c23fbdd6aabcd38b6853d6097f33982d#diff-b335630551682c19a781afebcf4d07bf978fb1f8ac04c6bf87428ed5106870f5). The new link would be `"https://code.exim.org/exim/exim/src/tag/exim-${finalAttrs.version}doc/doc-txt/ChangeLog"`.

##### Comments

According to the [(new) changelog](https://code.exim.org/exim/exim/src/tag/exim-4.99.3/doc/doc-txt/ChangeLog), this is a security update, fixing [Exim-Security-2026-05-01.1](https://www.exim.org/static/doc/security/EXIM-Security-2026-05-01.1/) which hasn't a CVE number yet.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
