From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 22.7.0 -> 22.8.0
Date: Mon, 26 Jan 2026 17:41:51 +0000
Message-ID: <483870.r3707201295@nixpkgs.nixlore.dev>
In-Reply-To: <483870@nixpkgs.nixlore.dev>
References: <483870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483870#pullrequestreview-3707201295
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/c5296fdd05cfa2c187990dd909864da9658df755/pkgs#package-updates

##### Reviewed points

Everything below built/tested with `asterisk_{20,22,23}` (as applicable), after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/c5296fdd05cfa2c187990dd909864da9658df755).

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] sent/received some faxes with iaxmodem, using dailplan functions `Busy`, `Wait`, `Answer`, `Playback`, `Goto`, `Dial`

##### Comments

The release notes of versions [20.18.0](https://www.asterisk.org/asterisk-news/asterisk-20-18-0-now-available/), [22.8.0](https://www.asterisk.org/asterisk-news/asterisk-22-8-0-now-available/) and [23.2.0](https://www.asterisk.org/asterisk-news/asterisk-23-2-0-now-available/) all claim "Security Advisories Resolved: 0", so this update is apparently not relevant for security.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
