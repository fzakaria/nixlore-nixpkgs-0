From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 6.12 -> 6.13
Date: Thu, 04 Dec 2025 15:30:57 +0000
Message-ID: <467668.r3540608972@nixpkgs.nixlore.dev>
In-Reply-To: <467668@nixpkgs.nixlore.dev>
References: <467668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467668#pullrequestreview-3540608972
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/418468ac9527e799809c900eda37cbff999199b6/pkgs#package-updates

##### Reviewed points

All this tested inside Xfce/X11, after cherry-picking onto [current `nixos-25.11`](https://github.com/NixOS/nixpkgs/tree/1aab89277eb2d87823d5b69bae631a2496cff57a):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] hack "Font Glide" looks nice
- [x] xscreensaver locks the screen in time
- [x] xscreensaver does not unlock with wrong password
- [x] xscreensaver unlocks with correct password, and unlocks when there is no password (`passwd -d`)
- [x] xscreensaver settings dialog seem to work

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
