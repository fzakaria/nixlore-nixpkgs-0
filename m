From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] treewide: Bun vendoring hash unification
Date: Wed, 18 Nov 2026 13:48:16 +0000
Message-ID: <589506.c6980470865@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506#issuecomment-6980470865
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#589506](https://github.com/NixOS/nixpkgs/pull/589506)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e7c69ec`](https://github.com/Defelo/nixpkgs-review-gha/commit/e7c69ecc5bc2c7746b6b9d374d53de12f0f3e254))

Command: `nixpkgs-review pr 589506 -c commit`
Commit: [`71b29218db44b2253fcae0c8c978fb96f7f69290`](https://github.com/NixOS/nixpkgs/commit/71b29218db44b2253fcae0c8c978fb96f7f69290) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71b29218db44b2253fcae0c8c978fb96f7f69290..pull/589506/head))
Merge: [`5ea0fde9432947438eaabf74a3e04d426c45d675`](https://github.com/NixOS/nixpkgs/commit/5ea0fde9432947438eaabf74a3e04d426c45d675)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/44296741104/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/k2x223z0scs153d517i48sw43ifp7zah-mystmd-1.12.0 \
  /nix/store/2frpkz7cbw832l77haxac42p5b4mwwzl-cyberstrike-1.1.16 \
  /nix/store/15c965xfkvnmrd0s2spy1dsw6fdw2y8j-opencode-2.3.0 \
  /nix/store/nr3r5315xf1744ankd60qwq704gy7j5p-opencode-desktop-2.3.0 \
  /nix/store/6np9s2lldnf9qrcjh89gnixhacllpm1x-equibop-3.2.2 \
  /nix/store/zr7h5xqa22p4lmiprd6lf31ajn2zfws4-zerobyte-0.43.2 \
  /nix/store/rbfs2b2avibl00pbac512kwma6vbdnw5-cline-3.0.74 \
  /nix/store/gh3xkjg05wsjn0w6g8bsf62vcrsicsjf-goofcord-2.3.0 \
  /nix/store/4wxypnd6l88iprmpvdai6cxwkq336mfs-gitlab-duo-10.1.0 \
  /nix/store/k36ay61kn2prhckag3w7znnn9znbclwb-filen-cli-0.0.36 \
  /nix/store/ph8cfp19gk512z9i5lb4c7fa40mdlwnv-handy-0.10.0 \
  /nix/store/2hg9w2mxkbq6mz458gf7gaxcdwqr2d7g-surrealist-3.6.1 \
  /nix/store/k4zla2zz02ybz3qjkbd9n0dsnx39l7nf-convertx-0.20.0 \
  /nix/store/fp0yvj0s5n2kagisqjb92v9v614s78bf-bunny-0.21.1 \
  /nix/store/1nz8ln99fid2yhcqk7pk2r50qcg8qlyr-swagger-typescript-api-13.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/6zdv29hbmlqxh5b7nlx5if09q7h0j5yi-opencode-2.3.0 \
  /nix/store/3861gc37sipcydb7fr0h1482rj3zv8ma-convertx-0.20.0 \
  /nix/store/cddvi918zi85kghh39yn5dyvdy01k0iy-opencode-desktop-2.3.0 \
  /nix/store/lrxlw65i2jpw54drrrbipjj6clrkbp1d-swagger-typescript-api-13.14.0 \
  /nix/store/d1qsg746ivx875xd5b9gghcd616rrips-gitlab-duo-10.1.0 \
  /nix/store/dzv2qfm4dzx009b7rz8yrcghf3alp1mg-bunny-0.21.1 \
  /nix/store/9i3cr5655nkmbgkmkhib4wahpk1kb1j9-handy-0.10.0 \
  /nix/store/8a3yrq8bhkx45rwn32f28lh024wzljgg-mystmd-1.12.0 \
  /nix/store/7fr1n4vrfxww1hpf2rln86jg6dw7vfj2-cline-3.0.74 \
  /nix/store/nirivvbsl5i02fs39y9zlbr9cs20c8j5-goofcord-2.3.0 \
  /nix/store/kabhcqzk541ansy96zj1gbcj10zzc9sy-equibop-3.2.2 \
  /nix/store/gfayjzv9nc3jcjpw0mb17mcgp0a9k6vl-filen-cli-0.0.36 \
  /nix/store/h27hx5ix3m8bbv18jqx0zh09pv4s2g9v-surrealist-3.6.1 \
  /nix/store/37iyizq31khsrk8zh9rbz7hfwnd8wsqb-zerobyte-0.43.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/7kvm8pcx700a2q19dbyfq3sk4s00cxv7-swagger-typescript-api-13.14.0 \
  /nix/store/rzrj22b8484rfgszyils1vpsn0fljciq-cline-3.0.74 \
  /nix/store/qdv2bxqp0khblilm3ny3zv21r1vk1hbz-handy-0.10.0 \
  /nix/store/dl5m09y52jwaacxyj4rk5s300sp6nb6g-mystmd-1.12.0 \
  /nix/store/fpbgy21lar4sjmgx2i0m2zaa5pil5jdp-bunny-0.21.1 \
  /nix/store/iqwb6d0apvqip5m33lw1ffws21pfm6i7-gitlab-duo-10.1.0 \
  /nix/store/nb0n7dg4nmsqrs0qaivblhhc85aa5asl-filen-cli-0.0.36
```
---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- bunny
- cyberstrike
- cline
- filen-cli
- gitlab-duo
- equibop
- goofcord
- mystmd
- opencode
- opencode-desktop
- surrealist
- swagger-typescript-api
- handy
- zerobyte
- convertx

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- bunny
- cline
- filen-cli
- gitlab-duo
- equibop
- goofcord
- mystmd
- opencode
- handy
- surrealist
- swagger-typescript-api
- zerobyte
- opencode-desktop
- convertx

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- bunny
- cline
- filen-cli
- gitlab-duo
- handy
- mystmd
- swagger-typescript-api
