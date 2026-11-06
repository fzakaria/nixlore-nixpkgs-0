From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypcode: 4.0.0 -> 4.1.0
Date: Fri, 06 Nov 2026 04:34:29 +0000
Message-ID: <582573.c6676983422@nixpkgs.nixlore.dev>
In-Reply-To: <582573@nixpkgs.nixlore.dev>
References: <582573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582573#issuecomment-6676983422
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582573`
Commit: [`1784dfd894bc4745a33e18b97af1888d0db797ac`](https://github.com/NixOS/nixpkgs/commit/1784dfd894bc4745a33e18b97af1888d0db797ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1784dfd894bc4745a33e18b97af1888d0db797ac..pull/582573/head))
Merge: [`3beb77e92b255ca93f14b080d68dba13908fc682`](https://github.com/NixOS/nixpkgs/commit/3beb77e92b255ca93f14b080d68dba13908fc682)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42161095489/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s3n2vc9y5n58wlp00inid0qd5si9h9xl-python3.13-angrcli-1.3.0-dist \
  /nix/store/i4lngrj0wk2rkgcpk3axhsy1nl1qj140-python3.13-angr-10.0.5-dist \
  /nix/store/08j8a8vwvlkg5ybgi9zs2qx9s93vrili-python3.13-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/zv9lafr78wnbjb3vx62vzb9m3s413lvx-angr-management-10.0.5 \
  /nix/store/zxv1m5f4lzmgdgap3j78adknl2khsi9q-python3.13-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/4wbh0naxx4872mrqhli6g3i7bl3r8f82-python3.14-pypcode-4.1.0 \
  /nix/store/66cilj49cmrymxgyg0hlisaiwy5a9aln-python3.13-angr-10.0.5 \
  /nix/store/rshkymzkfixvxc3fiq4nbkphvc4izzpb-angr-management-10.0.5-dist \
  /nix/store/dcpvm4g7wb8kxjx6x3jdc9zfp7qy36rp-python3.14-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/qm16by2d95rk99srvzn5nifn3cds33w2-python3.14-angrcli-1.3.0 \
  /nix/store/lfpyi7i78fq7dgxwc0785ld50pg88s46-python3.14-pypcode-4.1.0-dist \
  /nix/store/d0qkv5882haccgrp4ahjl22wgckhy3xp-python3.14-angr-10.0.5-dist \
  /nix/store/8rppifjrm04j06nh6nhpnk5wnfhmrx5l-python3.13-pypcode-4.1.0 \
  /nix/store/kd2l8c0hdrjhrw9xb78nwd3frg5frvww-python3.14-angrcli-1.3.0-dist \
  /nix/store/bffakxa4b532khssp6m94hr844h4bilk-python3.14-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/4k2srqhxv44sx6gj2h5hw37hq92757pg-python3.13-pypcode-4.1.0-dist \
  /nix/store/hjhjsf95s6hqh74vjdin0g1nxbh4pk4x-python3.14-angr-10.0.5 \
  /nix/store/pk3f5xw8b5df5ci72f1k9yycyp7blv0x-python3.13-angrcli-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j3f7plcvxlknw0wqv9xyk5za6d9an0d0-python3.14-pypcode-4.1.0-dist \
  /nix/store/9wj303p91yyhq3n2n7g4v9p31hw424fa-angr-management-10.0.5-dist \
  /nix/store/b08jizmfxjy7y7d9f054x8jna5dc5zj8-python3.13-angr-10.0.5-dist \
  /nix/store/x1vllp5lwagz3r1is8dmc2miywqxnslh-python3.13-pypcode-4.1.0-dist \
  /nix/store/1c2lsg8x7sf2n9idiv80i0zpch45i54x-python3.13-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/zrchyzci9119j3ww37hxc7v7zdqp8jfl-angr-management-10.0.5 \
  /nix/store/63nm567jmj1bp72vjyzb1sbgc6s0qh0s-python3.13-pypcode-4.1.0 \
  /nix/store/sdaqwcsq0psni6jg3frhf4b4s6pc6b68-python3.14-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/84phif06lbxrr16vlx9af1gz8mx4krxv-python3.13-angrcli-1.3.0 \
  /nix/store/7d411r21nnk11madakbk9brvwhbd6pq2-python3.14-angrcli-1.3.0 \
  /nix/store/mbzx3nsxz3w7637pncx11lsrlnsnz35i-python3.14-pypcode-4.1.0 \
  /nix/store/hha48djn5bamqhsqq5855g02s54wqhfb-python3.13-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/vgrqvbg22h1ps6h60wnmsly2i51d63ik-python3.13-angr-10.0.5 \
  /nix/store/5kwaddz67indidpin24varcypb10mwjc-python3.14-angr-10.0.5 \
  /nix/store/bsgvjvixv5v34ywlm7b3gr5vllgc9z06-python3.14-angr-10.0.5-dist \
  /nix/store/0y5cy11npqax126mrnsqrr18hm1ln7iv-python3.13-angrcli-1.3.0-dist \
  /nix/store/0dzigph7vd9v98rj29k33qi5a5f9scgz-python3.14-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/f1b0f9955dkh0nl6bc30s9wyphxy2nai-python3.14-angrcli-1.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d8m6ndw04n7kazpv8yglwjph7ipchyi4-python3.13-pypcode-4.1.0-dist \
  /nix/store/gcahq9i75qqasbsdhxcrm4j75gcmbajn-python3.14-angr-10.0.5 \
  /nix/store/1k65rs9k4r8rilfklwp38d1ysdz305j4-python3.14-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/iz6s259vb26i2hjrl0wva39jlfpicwkr-python3.13-angrcli-1.3.0-dist \
  /nix/store/v4frnv808vb54w6gmsbbcvs7v7j8m7sa-python3.13-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/y1plarrwdsa1jhjf9jnkk9x79idx0jhx-python3.13-angrcli-1.3.0 \
  /nix/store/n78p9wd45yhmgz6628a38rq44v045s3i-python3.14-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/yxal9dfx3r55wa5wqi8mq4q7fh94mmn9-python3.13-pypcode-4.1.0 \
  /nix/store/rllr4rkqhprnlyapzpprw9jpx3frfan7-python3.14-angrcli-1.3.0-dist \
  /nix/store/vz09imrvkv85v0rlxml9kmv8mqv6sgc5-python3.13-angr-10.0.5 \
  /nix/store/9ypwnigzsx6dv0lqfiafxd1yv523ri6s-python3.13-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/inbi58d59fd5swfi0a9r0y6hwq2yw1q3-python3.13-angr-10.0.5-dist \
  /nix/store/m7pg2wa5a3b51ckbvn28rbyh7xr754r3-python3.14-angrcli-1.3.0 \
  /nix/store/3wr63naixm61s7nc8pfq34s12nyhljs6-python3.14-pypcode-4.1.0-dist \
  /nix/store/0ri8860mxddk7mjj0c0g2kg12ap22395-python3.14-angr-10.0.5-dist \
  /nix/store/71qmf9bihyicn5v9dy3gdbljyk6g2yn7-python3.14-pypcode-4.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.angr
- python313Packages.angrcli
- python313Packages.pypcode
- python313Packages.angrop
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.pypcode
- python314Packages.angrop
- angr-management

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.angr
- python313Packages.angrcli
- python313Packages.pypcode
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.pypcode
- python313Packages.angrop
- angr-management

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python313Packages.pypcode
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.pypcode
