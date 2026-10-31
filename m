From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.automx2: 2026.0 -> 2026.1
Date: Sat, 31 Oct 2026 12:17:41 +0000
Message-ID: <495360.c6543256711@nixpkgs.nixlore.dev>
In-Reply-To: <495360@nixpkgs.nixlore.dev>
References: <495360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495360#issuecomment-6543256711
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 495360 --eval local`
Commit: [`22b3de5c2b9efbfc16c26254b5c422939a7366ae`](https://github.com/NixOS/nixpkgs/commit/22b3de5c2b9efbfc16c26254b5c422939a7366ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22b3de5c2b9efbfc16c26254b5c422939a7366ae..pull/495360/head))
Merge: [`7f3050028510f550b9c6753a4ebc61cc641ba1a6`](https://github.com/NixOS/nixpkgs/commit/7f3050028510f550b9c6753a4ebc61cc641ba1a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41195618337/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4zf8l4adrzgxlbpmn6iv6hfdghsrcm8f-python3.13-automx2-2026.1 \
  /nix/store/sdv67w8gldp0v31h834y3syfkbm1lh01-python3.13-automx2-2026.1-dist \
  /nix/store/d9k1fd7x94hx3h93ii1n2hwrr4frp4g4-python3.14-automx2-2026.1-dist \
  /nix/store/5ix2pfdalwcihjii2bcf0bpld8qplsyy-python3.14-automx2-2026.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6x45zbscdpa1h41jdgdqdvidr3zxfnmg-python3.13-automx2-2026.1-dist \
  /nix/store/b68w0ly50b1wnnsd3fj3g7zbq14dprhy-python3.14-automx2-2026.1 \
  /nix/store/bmsnsnxck6l8gr5r85hiv0iq3r66sw1a-python3.14-automx2-2026.1-dist \
  /nix/store/cqhr83zkrd5r81lyq4xy711ndvdas8x8-python3.13-automx2-2026.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jjv3i3inzwcfgla0h3cfjwf0xqf5246h-python3.13-automx2-2026.1-dist \
  /nix/store/3s0afsxlyrx1s6ibb0mhcppl27hfw650-python3.14-automx2-2026.1-dist \
  /nix/store/y0gfmfp9z5cm9zwcx6xmkbxa80vzhzlm-python3.14-automx2-2026.1 \
  /nix/store/1gpjxl02pzzs05bjx8s5cwmakb6rj35z-python3.13-automx2-2026.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.automx2
- python314Packages.automx2

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.automx2
- python313Packages.automx2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.automx2
- python314Packages.automx2
