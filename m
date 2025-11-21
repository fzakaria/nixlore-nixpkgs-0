From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.10.2 -> 2.11.0
Date: Fri, 21 Nov 2025 18:24:56 +0000
Message-ID: <463391.r3493917069@nixpkgs.nixlore.dev>
In-Reply-To: <463391@nixpkgs.nixlore.dev>
References: <463391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463391#pullrequestreview-3493917069
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/89c2b2330e733d6cdb5eae7b899326930c2c0648/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More: Tested after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/89c2b2330e733d6cdb5eae7b899326930c2c0648):

- [x] licenses still matches upstream
- [x] `udisksctl loop-setup --file ...` works (as root)
- [x] `udisksctl mount --block-device ...` works (as root)
- [x] `udisksctl unmount --block-device ...` works (as root)
- [x] `udisksctl loop-delete --block-device ...` works (as root)
- [x] loop-attaching, mounting, accessing, unmounting, and finally detaching a local file via `udiskie` works
- [x] mounting, accessing and finally unmounting a usb flash drive via the plasma6 "removable devices" try icon works
- [x] `endeavour` builds fine, in contrast to what @r-ryantm observed

##### Comments

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
