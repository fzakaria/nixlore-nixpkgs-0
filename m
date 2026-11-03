From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brian2: 2.10.1 -> 2.11.0
Date: Tue, 03 Nov 2026 08:20:12 +0000
Message-ID: <582179.c6598771225@nixpkgs.nixlore.dev>
In-Reply-To: <582179@nixpkgs.nixlore.dev>
References: <582179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582179#issuecomment-6598771225
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582179`
Commit: [`499bee4c351c73d06dfb2a11c950ab7e547c8acb`](https://github.com/NixOS/nixpkgs/commit/499bee4c351c73d06dfb2a11c950ab7e547c8acb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/499bee4c351c73d06dfb2a11c950ab7e547c8acb..pull/582179/head))
Merge: [`57dc79302f50b145a03d782a02785953b5ac2ae1`](https://github.com/NixOS/nixpkgs/commit/57dc79302f50b145a03d782a02785953b5ac2ae1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41588914995/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fpafj2a6sqzv7gva3f4j23y8irqf7g2w-python3.14-brian2-2.11.0 \
  /nix/store/34b2h2zc8gp2bm0ikrq71hcs66pflpdv-python3.13-brian2-2.11.0 \
  /nix/store/pzfkvliafidxphcfynjwi03kd4m7bb7h-python3.13-brian2-2.11.0-dist \
  /nix/store/1s43qphcxdhwb4jzz3hk0hb6bdnfrlin-python3.14-brian2-2.11.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dnb2x6xvcqj2dg3x3jciyb1827j0m54l-python3.14-brian2-2.11.0 \
  /nix/store/7bk67mjaayz209d92ci0vbnfcv2a1ihw-python3.14-brian2-2.11.0-dist \
  /nix/store/q381y52598qqq9230wkznadwj52qkc3k-python3.13-brian2-2.11.0-dist \
  /nix/store/qrnc228vyqwv41ghsrvw8qfgixqyh8nd-python3.13-brian2-2.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2c3v3y9030pcpydzm2jq3l99ckhlpk5y-python3.13-brian2-2.11.0 \
  /nix/store/a5z9977jv9125h7gv3nl2np0w07a32xp-python3.14-brian2-2.11.0 \
  /nix/store/095kf9yxf65g5bk3iy1mm34pilnz587y-python3.13-brian2-2.11.0-dist \
  /nix/store/3yjp06ckpbgj9gyz2hw0dfx6xy48d19v-python3.14-brian2-2.11.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.brian2
- python313Packages.brian2

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.brian2
- python313Packages.brian2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.brian2
- python314Packages.brian2
