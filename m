From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yfinance: 1.5.1 -> 1.7.0
Date: Sat, 31 Oct 2026 12:28:55 +0000
Message-ID: <494311.c6543365805@nixpkgs.nixlore.dev>
In-Reply-To: <494311@nixpkgs.nixlore.dev>
References: <494311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494311#issuecomment-6543365805
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 494311`
Commit: [`5d4a17e2f05c95e18b68c73404b36263338ce912`](https://github.com/NixOS/nixpkgs/commit/5d4a17e2f05c95e18b68c73404b36263338ce912) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d4a17e2f05c95e18b68c73404b36263338ce912..pull/494311/head))
Merge: [`34c87b7b3857e079099f2990b96ff27eaa4b6416`](https://github.com/NixOS/nixpkgs/commit/34c87b7b3857e079099f2990b96ff27eaa4b6416)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41200205655/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifvrfjw62j4nay3p4fn1h8m5cs7h6rfm-python3.13-yfinance-1.7.0-dist \
  /nix/store/2bab3mf0xfnl941dfjf6griqd073pyl0-python3.14-yfinance-1.7.0 \
  /nix/store/pf4qp47fsc0k3qql85p4cn9limzmx0ki-python3.13-yfinance-1.7.0 \
  /nix/store/4rxk05b2wvcplpcdkvg5pm3hhg8qwr47-python3.14-yfinance-1.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/khy4sa8fm2wh90gpw29j7n8q0shxmsw0-python3.13-yfinance-1.7.0 \
  /nix/store/wl9kr5p2sjfnka6w6wq3gvgf8bgkwmsh-python3.14-yfinance-1.7.0-dist \
  /nix/store/xyk34n6dl39s69ir9kan2lysxv47frxn-python3.13-yfinance-1.7.0-dist \
  /nix/store/spb1v1f4w2wmiv1blh50d2hz88zf21qq-python3.14-yfinance-1.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/93mpp3lrsfd68yyiik0cqqfsfhgl2fya-python3.14-yfinance-1.7.0 \
  /nix/store/npng2x849gbl8a7hnf3n6lcsgvmhhlwh-python3.13-yfinance-1.7.0-dist \
  /nix/store/civ5ig15grf0kv33i7dyqswgy5rxpcb3-python3.14-yfinance-1.7.0-dist \
  /nix/store/l3hsv31n980zdm475g3x8p7ax05cyxw6-python3.13-yfinance-1.7.0
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.fava-investor
- fava-investor
- cgt-calc
- python314Packages.fava-investor

  :white_check_mark: 2 packages built:

- python313Packages.yfinance
- python314Packages.yfinance

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- fava-investor
- cgt-calc
- python314Packages.fava-investor
- python313Packages.fava-investor

  :white_check_mark: 2 packages built:

- python314Packages.yfinance
- python313Packages.yfinance

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- cgt-calc
- fava-investor
- python313Packages.fava-investor
- python314Packages.fava-investor

  :white_check_mark: 2 packages built:

- python313Packages.yfinance
- python314Packages.yfinance
