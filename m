From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rolldown: 1.2.16 -> 1.3.2
Date: Wed, 18 Nov 2026 23:41:17 +0000
Message-ID: <589444.c6994936233@nixpkgs.nixlore.dev>
In-Reply-To: <589444@nixpkgs.nixlore.dev>
References: <589444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589444#issuecomment-6994936233
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589444`
Commit: [`a37a93f766435913a60fd307d53816c47f149c7b`](https://github.com/NixOS/nixpkgs/commit/a37a93f766435913a60fd307d53816c47f149c7b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a37a93f766435913a60fd307d53816c47f149c7b..pull/589444/head))
Merge: [`1839c9285c2ecb1783fe3a43fe05e7c56b252752`](https://github.com/NixOS/nixpkgs/commit/1839c9285c2ecb1783fe3a43fe05e7c56b252752)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44405799002/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x81h9rhssjv127k9ifdlgfwq326hl77y-rolldown-1.3.2 \
  /nix/store/y7cv7lk26a3v7zgnqhpn1cj0cl16z0z3-openclaw-2026.10.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g5xzap7jghwqzfmjxkskv2h6q9qfvm7z-rolldown-1.3.2 \
  /nix/store/mqf5ybjym3ly1gwpp1hw0fdcl1l5svcs-openclaw-2026.10.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01klcjhn4bh0cn5mljmvh093rcvwk9mq-openclaw-2026.10.5 \
  /nix/store/jzhm0wk2d5nnl734l8f7vglcbmzc4s56-rolldown-1.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rolldown
- openclaw

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- rolldown
- openclaw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- openclaw
- rolldown
