From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iamdata: 0.1.202606121 -> 0.1.202606131
Date: Sat, 13 Jun 2026 17:14:21 +0000
Message-ID: <531254.c4699220941@nixpkgs.nixlore.dev>
In-Reply-To: <531254@nixpkgs.nixlore.dev>
References: <531254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531254#issuecomment-4699220941
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531254`
Commit: [`f898d5da7fba151ca646aca6e6bb814fdcd25934`](https://github.com/NixOS/nixpkgs/commit/f898d5da7fba151ca646aca6e6bb814fdcd25934) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f898d5da7fba151ca646aca6e6bb814fdcd25934..pull/531254/head))
Merge: [`639490e0f11a44a8fcdb2ac6a4948c31c6ba3289`](https://github.com/NixOS/nixpkgs/commit/639490e0f11a44a8fcdb2ac6a4948c31c6ba3289)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27473297249/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kyp901bh28d3rbs461lrn5b9psxkj52y-prowler-5.12.3-dist \
  /nix/store/jd9spnim7b6szzyyjcpvdr7y8sixll5k-python3.13-py-iam-expand-0.3.0-dist \
  /nix/store/25dcwks6j10z50yrm6rr2pjck6rygbz1-python3.13-py-iam-expand-0.3.0 \
  /nix/store/m37q6a5kp534r7q9kmsdzr57z8iqczmj-python3.14-iamdata-0.1.202606131 \
  /nix/store/c5asbzvh5lrx3a7bxwvjppqiykyf1z65-python3.14-py-iam-expand-0.3.0-dist \
  /nix/store/hiwpygrs7pjr2zlgxqnnpwh4s5bzvhh7-python3.14-py-iam-expand-0.3.0 \
  /nix/store/bjisg6aihnj4pik0ilqa0xglga15s5mw-prowler-5.12.3 \
  /nix/store/bclg8rkcizphp8rl8gcds6hypck7fgc1-python3.14-iamdata-0.1.202606131-dist \
  /nix/store/nma61zbrxpcllbmq56r3fa6yzawbignf-python3.13-iamdata-0.1.202606131 \
  /nix/store/vmq4jmgyv73wr5afsppf60lfpgpxkzbr-python3.13-iamdata-0.1.202606131-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cpdi2wswhwg20l6grsrqgcrmk26bka11-python3.14-iamdata-0.1.202606131 \
  /nix/store/fa2mylsyl8n4kk4kdxnb2lzap23lj3ma-prowler-5.12.3 \
  /nix/store/x3wzynh0lvwcqswrsz52na2mpmiam925-python3.14-iamdata-0.1.202606131-dist \
  /nix/store/hp4l90p4js3zhn77jc28dskrd004c29y-python3.14-py-iam-expand-0.3.0 \
  /nix/store/3zlan70f5qryacxqgcy72zkrrg9hd51n-python3.14-py-iam-expand-0.3.0-dist \
  /nix/store/vgkwn6crgc7icach8dnl847crh408hbf-python3.13-iamdata-0.1.202606131-dist \
  /nix/store/kvj25108pv2r8rznic38qfflh4v7k5f7-prowler-5.12.3-dist \
  /nix/store/sy7103qp504ls0y3x7h7gp2rdw0s0yqh-python3.13-py-iam-expand-0.3.0-dist \
  /nix/store/78wxjmnyca3m87rajf9rd7lm4ciq6x1c-python3.13-py-iam-expand-0.3.0 \
  /nix/store/18nxsi7r8b4zfpzsjqyxn4dx8vwplfdv-python3.13-iamdata-0.1.202606131
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/r1fg8qp4wm7bwhxqrq9zml878mlj0zaq-python3.13-iamdata-0.1.202606131 \
  /nix/store/ra3hbk4vixbvbf1wd0lpmifa711qlmff-python3.14-iamdata-0.1.202606131 \
  /nix/store/1r85yq4a1nav0zr7123px9z6w7669kpx-python3.14-iamdata-0.1.202606131-dist \
  /nix/store/ddpfzajc1ailnn2jjqryy68k78yp98g1-python3.13-py-iam-expand-0.3.0 \
  /nix/store/dxygd3awp13qprmw82sycb654vbi1d7w-python3.13-py-iam-expand-0.3.0-dist \
  /nix/store/xg4146q14apn5vpdc80l1irz5chvr07c-python3.14-py-iam-expand-0.3.0-dist \
  /nix/store/w9i9vnvhxzhpc0i3wxcdkraijnwx4jj8-python3.13-iamdata-0.1.202606131-dist \
  /nix/store/sqgpvsfybhmxrv61a5dw44kjnlz5qi3s-python3.14-py-iam-expand-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/w5m08hkpj5khxld0wzaw3wdcaybcwzni-python3.14-iamdata-0.1.202606131 \
  /nix/store/4c0qxgv54ybaz08471ljr6wxmpdz7wh2-python3.13-iamdata-0.1.202606131-dist \
  /nix/store/iz0vh43pydcrypq0z0sdvlw3vbjzg6yh-python3.13-iamdata-0.1.202606131 \
  /nix/store/x37b9jnfhy26znqv6gyqqcazr0fi2d73-python3.13-py-iam-expand-0.3.0 \
  /nix/store/vrbzr9rimzqjm28ap72m7vwxlsjrcdsl-python3.14-py-iam-expand-0.3.0 \
  /nix/store/s9jfq8cxaxsswhv2vr3llck0j3rl99l2-python3.14-py-iam-expand-0.3.0-dist \
  /nix/store/h98mbh0a91nw9kipvr4ik37bf9djra8z-python3.14-iamdata-0.1.202606131-dist \
  /nix/store/g3386d7mmkxp5dfmb4f5rmml0rivsdhz-python3.13-py-iam-expand-0.3.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- prowler
- python313Packages.iamdata
- python313Packages.py-iam-expand
- python314Packages.iamdata
- python314Packages.py-iam-expand

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- prowler
- python313Packages.iamdata
- python313Packages.py-iam-expand
- python314Packages.iamdata
- python314Packages.py-iam-expand

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- python313Packages.iamdata
- python313Packages.py-iam-expand
- python314Packages.iamdata
- python314Packages.py-iam-expand

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- prowler
:white_check_mark: 4 packages built:

- python313Packages.iamdata
- python313Packages.py-iam-expand
- python314Packages.iamdata
- python314Packages.py-iam-expand
