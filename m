From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iamdata: 0.1.202606241 -> 0.1.202606251
Date: Thu, 25 Jun 2026 12:01:11 +0000
Message-ID: <535161.c4798980770@nixpkgs.nixlore.dev>
In-Reply-To: <535161@nixpkgs.nixlore.dev>
References: <535161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535161#issuecomment-4798980770
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535161`
Commit: [`b83e853c2b86cbfe003ab649cce8e9caba3df75b`](https://github.com/NixOS/nixpkgs/commit/b83e853c2b86cbfe003ab649cce8e9caba3df75b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b83e853c2b86cbfe003ab649cce8e9caba3df75b..pull/535161/head))
Merge: [`fe5d245311f493f7a47463398582b80f2cc38b09`](https://github.com/NixOS/nixpkgs/commit/fe5d245311f493f7a47463398582b80f2cc38b09)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28156574147/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/m9z75y2vfxic93jaj2h4hg154xmjx9by-prowler-5.12.3-dist \
  /nix/store/9zna98z1afbdwdhmvw8srwir3qmr6kb8-python3.13-py-iam-expand-0.3.0-dist \
  /nix/store/whfvm6r8f5skwzp8kbb8k1x0k46c56f1-python3.13-py-iam-expand-0.3.0 \
  /nix/store/1k0a2a1k6jsddi83kj33xmd9v2pxi3nf-python3.14-iamdata-0.1.202606251 \
  /nix/store/i78jd0aaql95b8d284m03n3dkhgn5wis-python3.14-py-iam-expand-0.3.0-dist \
  /nix/store/kr1cx9rj60ax8k383kajp0amx65hirck-python3.14-py-iam-expand-0.3.0 \
  /nix/store/1ksn3pl25a5f3xp752qbrasl7zipi070-prowler-5.12.3 \
  /nix/store/2imgbbsdwymavmm5jg7w7zlvr0qs8ab0-python3.14-iamdata-0.1.202606251-dist \
  /nix/store/fsjgx37n7j7lmk63cxys0i1q4b7zgdb3-python3.13-iamdata-0.1.202606251 \
  /nix/store/ama1xbym2yab4fnw8vbjikw7n3yq5f8w-python3.13-iamdata-0.1.202606251-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vbn79mrrsj671jrg9xakq1w4pm17qyx1-python3.14-iamdata-0.1.202606251 \
  /nix/store/ns0wdwvlg9wp5fbny8rl8yk0mrd4pkw3-prowler-5.12.3 \
  /nix/store/ncdjqs784kkx5rbfar8nbycmji5lpixh-python3.14-iamdata-0.1.202606251-dist \
  /nix/store/qihwzgvzlmljxb81hq6ih7cw0ycfcz65-python3.14-py-iam-expand-0.3.0 \
  /nix/store/vgnyvpqff3361jrxl5papmb7pzkrwzlz-python3.14-py-iam-expand-0.3.0-dist \
  /nix/store/q23dszgdsnm3blayvgyhxziya6s566kx-python3.13-iamdata-0.1.202606251-dist \
  /nix/store/s5ziqr6ygjh2fp2z275yjgr1fk1y0vgf-prowler-5.12.3-dist \
  /nix/store/ms1zizb3g8f6wx0rp40nrh89gi4yvga4-python3.13-py-iam-expand-0.3.0-dist \
  /nix/store/ry7pfv62i6pzpf5pd9mzl1v1zy2n2h9a-python3.13-py-iam-expand-0.3.0 \
  /nix/store/pcgx42890skhv3rj6myhrllvi66wj6qn-python3.13-iamdata-0.1.202606251
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/871jjw7fvpjka050ilmx1l2xrhj4jq7m-python3.13-iamdata-0.1.202606251 \
  /nix/store/6sl1dxf9ib84fiama2l0drskpy5yqzrh-python3.14-iamdata-0.1.202606251 \
  /nix/store/v1fb4lklpkbfv9jl0qlcmx5mkqfzjga5-python3.14-iamdata-0.1.202606251-dist \
  /nix/store/9dflwckm1v3vh7x92b6dqcxlgb388l3w-python3.13-py-iam-expand-0.3.0 \
  /nix/store/rd47d612c9c5hpfx32zkz99d0x1q98nr-python3.13-py-iam-expand-0.3.0-dist \
  /nix/store/kg1d79yfbfg02b3xycjxa2bdiz1gsm9b-python3.14-py-iam-expand-0.3.0-dist \
  /nix/store/2f85yrflqzf8f0qw8msdd79hmxa3z6qf-python3.13-iamdata-0.1.202606251-dist \
  /nix/store/52nkq3s28479sfwpv3yj2zibdzpxkigs-python3.14-py-iam-expand-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/l68lbkhas1vlrs4fi72zkbz4nrppi1w8-python3.14-iamdata-0.1.202606251 \
  /nix/store/i60gwkj6nv3gdn9j0ykgj45mbrwh7yig-python3.13-iamdata-0.1.202606251-dist \
  /nix/store/5psbqx129w2pmsg5paij4mhiaw85xwzv-python3.13-iamdata-0.1.202606251 \
  /nix/store/wy9h2filw7ajkipyjam8f2pvjhh1kscn-python3.13-py-iam-expand-0.3.0 \
  /nix/store/jbv7pyxakxcm0f3rvlci1ah34jsfhwv0-python3.14-py-iam-expand-0.3.0 \
  /nix/store/gxl0il3apn3wmd0r05jj74d28yww8qal-python3.14-py-iam-expand-0.3.0-dist \
  /nix/store/hkfl0cnhkfqyr9r2kvywvj5qhx6s3cy4-python3.14-iamdata-0.1.202606251-dist \
  /nix/store/1yx115rzdasw21wrbssrrzg063i6ndl6-python3.13-py-iam-expand-0.3.0-dist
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
:x: 1 package still failing to build (also failed on master):

- prowler
:white_check_mark: 4 packages built:

- python313Packages.iamdata
- python313Packages.py-iam-expand
- python314Packages.iamdata
- python314Packages.py-iam-expand
