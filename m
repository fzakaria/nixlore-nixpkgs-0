From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 20.15.0 -> 20.15.1
Date: Tue, 05 Aug 2025 10:21:58 +0000
Message-ID: <431089.r3087644126@nixpkgs.nixlore.dev>
In-Reply-To: <431089@nixpkgs.nixlore.dev>
References: <431089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431089#pullrequestreview-3087644126
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/5b09dc45f24cf32316283e62aec81ffee3c3e376/pkgs#package-updates

##### Reviewed points

Built/tested with `asterisk_{18,20,22}` (as applicable), with the commit cherry-picked onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/5b09dc45f24cf32316283e62aec81ffee3c3e376):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build   (*already done by @r-ryantm*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] sent/received some faxes with iaxmodem, using dailplan functions `Busy`, `Wait`, `Answer`, `Playback`, `Goto`, `Dial`

##### Comments

According to https://www.asterisk.org/asterisk-news/asterisk-security-releases-22-5-1-21-10-1-20-15-1-18-26-3-certified-20-7-cert7/ , this "security release" fixes [GHSA-mrq5-74j5-f5cr](https://github.com/asterisk/asterisk/security/advisories/GHSA-mrq5-74j5-f5cr) and [GHSA-v9q8-9j8m-5xwp](https://github.com/asterisk/asterisk/security/advisories/GHSA-v9q8-9j8m-5xwp)

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
