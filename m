From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asterisk: version updates
Date: Thu, 31 Jul 2025 17:51:17 +0000
Message-ID: <429640.r3076391076@nixpkgs.nixlore.dev>
In-Reply-To: <429640@nixpkgs.nixlore.dev>
References: <429640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429640#pullrequestreview-3076391076
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/dc9637876d0dcc8c9e5e22986b857632effeb727/pkgs#package-updates

##### Reviewed points

Built/tested with branch rebased onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/dc9637876d0dcc8c9e5e22986b857632effeb727)

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified (*none*)
- [x] the motives for any special packaging choices are documented (*none*)
- [x] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (*none*)
- [x] patches that are remotely available are fetched rather than vendored (*none*)

More, tested with `asterisk_{18,20,22}` (after rebasing as noted above):

- [x] license still matches upstream
- [x] sent/received some faxes with iaxmodem, using dailplan functions `Busy`, `Wait`, `Answer`, `Playback`, `Goto`, `Dial`

##### Comments

Notifying maintainer @auntieNeo (hasn't been notified yet as far as I can see)

#### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429640`
Commit: `055527e4b0a91453fb7b3b0c3eb2ca0edc47657b`

---
##### `x86_64-linux`

  :white_check_mark: 5 packages built:

- asterisk (asterisk-stable, asterisk_20)
- asterisk-ldap
- asterisk_18 (asterisk-lts)
- asterisk-module-sccp
- asterisk_22

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
