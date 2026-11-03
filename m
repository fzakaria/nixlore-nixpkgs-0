From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flake8-bugbear: 26.9.30 -> 26.10.27
Date: Tue, 03 Nov 2026 10:41:18 +0000
Message-ID: <581219.c6601464251@nixpkgs.nixlore.dev>
In-Reply-To: <581219@nixpkgs.nixlore.dev>
References: <581219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581219#issuecomment-6601464251
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581219`
Commit: [`ba2623cfa0a9d3451e1075a22036c5e5370fc44c`](https://github.com/NixOS/nixpkgs/commit/ba2623cfa0a9d3451e1075a22036c5e5370fc44c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba2623cfa0a9d3451e1075a22036c5e5370fc44c..pull/581219/head))
Merge: [`d4bc2e9372fff54798fe037bae8de32ffde5eb13`](https://github.com/NixOS/nixpkgs/commit/d4bc2e9372fff54798fe037bae8de32ffde5eb13)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41619263894/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w92xkwxqnrddwz3hza8qg9r6pq4f0njn-python3.14-flake8-bugbear-26.10.27-dist \
  /nix/store/w6hkmdicmzdyymrfmb2mc7k67g18slvm-python3.14-flake8-bugbear-26.10.27 \
  /nix/store/dm2y4834idi9nka9p9p1p0i7f0sm5hp8-python3.13-flake8-bugbear-26.10.27 \
  /nix/store/2p4zqiqk3ic158mzxgy4vdbkqn754i3x-python3.13-flake8-bugbear-26.10.27-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w55drgsp48pxs3f2978zx92s23hi6b4r-python3.14-flake8-bugbear-26.10.27 \
  /nix/store/79fkqmnskqw2y9xsyrh5m4zpjnl17pk8-python3.13-flake8-bugbear-26.10.27 \
  /nix/store/hp369r3pbjf6ncw1yfv10cb4dbiprgd4-python3.13-flake8-bugbear-26.10.27-dist \
  /nix/store/ygp2wxvky2hj1y4fz3bk75lgl7il21yz-python3.14-flake8-bugbear-26.10.27-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qz4hyl51qpx2gfcb11n5ziwc4igqjclm-python3.13-flake8-bugbear-26.10.27 \
  /nix/store/z2fp27wm9mqnw7iy4x03mbm7hvvg908c-python3.14-flake8-bugbear-26.10.27 \
  /nix/store/c3jngisjlpa192xxlj2c76x9j7y9r0wf-python3.14-flake8-bugbear-26.10.27-dist \
  /nix/store/wcgql6ziflyj0cy1qc3zivjd39w6mlvc-python3.13-flake8-bugbear-26.10.27-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.flake8-bugbear
- python314Packages.flake8-bugbear

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.flake8-bugbear
- python313Packages.flake8-bugbear

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.flake8-bugbear
- python314Packages.flake8-bugbear
