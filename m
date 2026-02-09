From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 20.18.1 -> 20.18.2, 21.12.0 -> 21.12.1, 22.8.1 -> 22.8.2, 23.2.1 -> 23.2.2 (CVE fixes)
Date: Mon, 09 Feb 2026 11:23:43 +0000
Message-ID: <488287.r3772746819@nixpkgs.nixlore.dev>
In-Reply-To: <488287@nixpkgs.nixlore.dev>
References: <488287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488287#pullrequestreview-3772746819
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/d6c71932130818840fc8fe9509cf50be8c64634f/pkgs#package-updates

##### Reviewed points

Everything below built/tested with `asterisk_{20,22,23}` (as applicable) on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/d6c71932130818840fc8fe9509cf50be8c64634f).

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*done by @yorickvP, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] sent/received some faxes with iaxmodem, using dailplan functions `Busy`, `Wait`, `Answer`, `Playback`, `Goto`, `Dial`

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
