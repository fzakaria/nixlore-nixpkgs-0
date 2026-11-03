From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unconvert: 0-unstable-2026-08-16 -> 0-unstable-2026-10-20
Date: Tue, 03 Nov 2026 07:03:05 +0000
Message-ID: <582039.c6597538128@nixpkgs.nixlore.dev>
In-Reply-To: <582039@nixpkgs.nixlore.dev>
References: <582039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582039#issuecomment-6597538128
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582039`
Commit: [`888151dfafd882895b0362550fa6ebd703f1ca16`](https://github.com/NixOS/nixpkgs/commit/888151dfafd882895b0362550fa6ebd703f1ca16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/888151dfafd882895b0362550fa6ebd703f1ca16..pull/582039/head))
Merge: [`a9385798c131278b8925063e0a65c61ce24aeffd`](https://github.com/NixOS/nixpkgs/commit/a9385798c131278b8925063e0a65c61ce24aeffd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41592490970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybfigjsipwxhzpqkl7d09fjbcnapkilb-unconvert-0-unstable-2026-10-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wq0gm1kg7ynhwwynmv269l51562izn0q-unconvert-0-unstable-2026-10-20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z4kjl3g5hn0fg70lh9r4ziq6f6q4adc1-unconvert-0-unstable-2026-10-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unconvert

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unconvert

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unconvert
