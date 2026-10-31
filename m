From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bubop: 0.2.3 -> 0.2.4a0
Date: Sat, 31 Oct 2026 05:13:04 +0000
Message-ID: <517911.c6539431328@nixpkgs.nixlore.dev>
In-Reply-To: <517911@nixpkgs.nixlore.dev>
References: <517911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517911#issuecomment-6539431328
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 517911 --eval local`
Commit: [`0cc83b183484e15f60ebf81aa1e6fc4a393ece13`](https://github.com/NixOS/nixpkgs/commit/0cc83b183484e15f60ebf81aa1e6fc4a393ece13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0cc83b183484e15f60ebf81aa1e6fc4a393ece13..pull/517911/head))
Merge: [`442ca73a3080fea9c53f11613b94d488f75a648a`](https://github.com/NixOS/nixpkgs/commit/442ca73a3080fea9c53f11613b94d488f75a648a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41170216326/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2pmqrqvr3nfynw9iav55a7hbwbq950nc-python3.14-item-synchronizer-1.1.5-dist \
  /nix/store/60hsi480hq49vpmij7qvyzsxdchwpzdl-python3.14-bubop-0.2.4a0-dist \
  /nix/store/pqq7g4qcgf0zhx70fdfdj4y4043bgcx6-python3.14-item-synchronizer-1.1.5 \
  /nix/store/xpmk4m007x54vg6gj3qm34b3kx0bw1j1-python3.13-bubop-0.2.4a0 \
  /nix/store/ndi1cll4q77mhi9kr9cd672irvv3g4d7-python3.13-item-synchronizer-1.1.5 \
  /nix/store/dzpjd8rpcia55vl5pqsks8snlsq7xd6y-python3.13-bubop-0.2.4a0-dist \
  /nix/store/j5m9aplg975yzfnw09fincy450lvz81v-python3.14-bubop-0.2.4a0 \
  /nix/store/smlllgm2jls2qbdggb6kif0d8rkm78ma-python3.13-item-synchronizer-1.1.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0pdgdj33ygaf44hyy9csqgwzhkwyzzqw-python3.13-bubop-0.2.4a0 \
  /nix/store/zammcny0lh0nzqcfx7pawnb4nqm3czp7-python3.13-item-synchronizer-1.1.5-dist \
  /nix/store/y6z02zynvyci757xwxbmx8s1xz42njj8-python3.14-item-synchronizer-1.1.5-dist \
  /nix/store/pw8gj354al1hzgfyjbdrs2v78i839lpy-python3.14-bubop-0.2.4a0-dist \
  /nix/store/pq64qr0z33c01w6mvf5r0vg4k3x33vg0-python3.13-item-synchronizer-1.1.5 \
  /nix/store/0gn8zbkwy0kvwq56fcv6l41pcsp2jmyi-python3.14-bubop-0.2.4a0 \
  /nix/store/3066gf1qfjjlaj9djj69riikf2hsijsf-python3.14-item-synchronizer-1.1.5 \
  /nix/store/km0nsh25z4nns37r42xh57gsd2cw52yr-python3.13-bubop-0.2.4a0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7n9qknjf9y987rxhppjxmk8728vn7k5l-python3.14-bubop-0.2.4a0 \
  /nix/store/7m0nggbjydm2zmis1anyh3i6w28d3gh4-python3.13-bubop-0.2.4a0-dist \
  /nix/store/nw1x4ikb79yxxf4dcsrhbgykc10ir4p9-python3.13-item-synchronizer-1.1.5-dist \
  /nix/store/bcl9y65gwsw1xcvingjpxzvc3vs71hid-python3.14-item-synchronizer-1.1.5 \
  /nix/store/jafb2yza4r21d6qyg2bys01gcpk8al5h-python3.14-bubop-0.2.4a0-dist \
  /nix/store/f28y86g157a8pgp6imw5jhjhwswarmsz-python3.13-bubop-0.2.4a0 \
  /nix/store/llih33vaap1ir1dw7g2j479g5aj0ndf8-python3.14-item-synchronizer-1.1.5-dist \
  /nix/store/2q2y64pqrzgijm3x9iga1kxmpl63f41f-python3.13-item-synchronizer-1.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.bubop
- python314Packages.item-synchronizer
- python313Packages.bubop
- python313Packages.item-synchronizer

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.bubop
- python313Packages.item-synchronizer
- python314Packages.bubop
- python314Packages.item-synchronizer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.bubop
- python313Packages.item-synchronizer
- python314Packages.bubop
- python314Packages.item-synchronizer
