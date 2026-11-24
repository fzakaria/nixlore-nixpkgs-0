From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfatprogs: 1.4.4 -> 1.4.5
Date: Tue, 24 Nov 2026 05:15:24 +0000
Message-ID: <591838.c7122774773@nixpkgs.nixlore.dev>
In-Reply-To: <591838@nixpkgs.nixlore.dev>
References: <591838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591838#issuecomment-7122774773
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591838`
Commit: [`cb1b8c9b25591f285c69ebd74e3dcc770b80b0c3`](https://github.com/NixOS/nixpkgs/commit/cb1b8c9b25591f285c69ebd74e3dcc770b80b0c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb1b8c9b25591f285c69ebd74e3dcc770b80b0c3..pull/591838/head))
Merge: [`2ed50aa7130a5e3b37b51a6b46ce296b9948fe70`](https://github.com/NixOS/nixpkgs/commit/2ed50aa7130a5e3b37b51a6b46ce296b9948fe70)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45328957749/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rs9fq3piac9ck9x5rwdfs0s34kg3glf4-kpmcore-26.08.3 \
  /nix/store/fcljrlrmbj84yrfmc49p8s2q8l0f3fk9-tparted-2025-11-02 \
  /nix/store/0npzha9k1nz4kjf0bmqsc671aw1xqcc2-partitionmanager-26.08.3-devtools \
  /nix/store/i07lp16w8shbdbj6b2h2ki1lnbxwcabv-kpmcore-26.08.3-debug \
  /nix/store/5llc5pa37idyvnz0kwfd97dy0ld9q6ix-partitionmanager-26.08.3 \
  /nix/store/rxfd1hm0y8r155x621ylv03y0na59xkq-calamares-3.4.2-debug \
  /nix/store/0zh2qbxx19hd23lc173zd2q4xh4g22d8-kpmcore-26.08.3-dev \
  /nix/store/22jmfhx2pc7ydv0nwcig4iii79lxsq8r-calamares-3.4.2-debug \
  /nix/store/2xyfal999aiq4djharwdawjp6palkars-gparted-1.8.1 \
  /nix/store/gsppa7sqmyndsmz2vajhnb9hzx6zd712-kpmcore-26.08.3-devtools \
  /nix/store/nwddwszva5pqhv3w24804403my8w47ga-calamares-3.4.2 \
  /nix/store/095i9053xpmaqsmqk12abb7c9md6gfdp-calamares-3.4.2 \
  /nix/store/53y6bhs5faws85asvvgf4pzwigrdb42k-partitionmanager-26.08.3-dev \
  /nix/store/vj3kr930gsrwc1zypfxh1iid0bsn55zm-exfatprogs-1.4.5 \
  /nix/store/9f9j4rbsab2w8gj5qz772bcq40pc0ap2-exfatprogs-1.4.5-man \
  /nix/store/lpzacx34i8y8j5xqhvycilqkx9m3srfx-partitionmanager-26.08.3-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/891m4m2qkkjpx9y4x03p03xmnmy6f9mz-exfatprogs-1.4.5 \
  /nix/store/ixvpb99j3ia583s9vny3x98fxnafx8v5-calamares-3.4.2-debug \
  /nix/store/n3mxy399pinw96vyi9nr4ya0ykqwfx2c-calamares-3.4.2 \
  /nix/store/rmj8wbzc23ylkglvpwa6y1sqr5qpzsg0-partitionmanager-26.08.3 \
  /nix/store/8b8ha6gvfqghf25ylrgmbxn7z0xnvcbz-calamares-3.4.2-debug \
  /nix/store/iqgcfplpkswwqlx2057s8mh4a9f6vwxf-partitionmanager-26.08.3-debug \
  /nix/store/yq0waw4yyax1bxmxnxx6a2k38fq4if19-exfatprogs-1.4.5-man \
  /nix/store/lg9dq2blpfdqjgj5d3pcanr8xs8pbdis-kpmcore-26.08.3-devtools \
  /nix/store/mdkswn9hp2l40vnnzq226splp5qmlzs6-calamares-3.4.2 \
  /nix/store/8b1sphblxq29kafffksnqgpnywkb26qw-partitionmanager-26.08.3-dev \
  /nix/store/jxiljhlqx0x0fhzw44ni72n3aryasl3x-tparted-2025-11-02 \
  /nix/store/49myr499rylayyalassg08swlxm1dik4-kpmcore-26.08.3 \
  /nix/store/r76ybmkjl780xw1ffg3ynalc769571rf-gparted-1.8.1 \
  /nix/store/cxpb9l14113viy0l3s6qx4s1sip5g90a-kpmcore-26.08.3-debug \
  /nix/store/1v507fivk92q0580i185zmma3yr4izp5-partitionmanager-26.08.3-devtools \
  /nix/store/11knb0vyzkvgp2sl5qwp79pd9jn2419h-kpmcore-26.08.3-dev
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- exfatprogs
- gparted-full
- kdePackages.kpmcore
- kdePackages.partitionmanager
- tparted
- calamares
- calamares-nixos

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- exfatprogs
- gparted-full
- kdePackages.kpmcore
- kdePackages.partitionmanager
- tparted
- calamares
- calamares-nixos
