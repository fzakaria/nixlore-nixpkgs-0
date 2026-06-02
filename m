From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: 3.8.2 -> 4.0.0
Date: Tue, 02 Jun 2026 14:14:24 +0000
Message-ID: <526800.r4410488177@nixpkgs.nixlore.dev>
In-Reply-To: <526800@nixpkgs.nixlore.dev>
References: <526800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526800#pullrequestreview-4410488177
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/331800de5053fcebacf6813adb5db9c9dca22a0c/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/526800/commits/72e80ed34d0316e22bbe25d8b0d053fe8b725c64) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/331800de5053fcebacf6813adb5db9c9dca22a0c).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [x] all depending packages build  (*see below*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `nixosTests.{lightdm,xrdp}` build/pass (these seem to use IceWM in one way or another)
- [x] looks OK in qemu
- [x] localization works

##### Possible improvements

##### Comments

#### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
##### `x86_64-linux`

  :white_check_mark: 1 package built:

- icewm

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
