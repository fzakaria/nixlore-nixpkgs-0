From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolt: 2.5.0 -> 2.7.6
Date: Wed, 11 Nov 2026 12:52:29 +0000
Message-ID: <585921.c6796329696@nixpkgs.nixlore.dev>
In-Reply-To: <585921@nixpkgs.nixlore.dev>
References: <585921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585921#issuecomment-6796329696
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585921`
Commit: [`0eb5e2c97a2806a6414568a2fcf9f8e13fc330fb`](https://github.com/NixOS/nixpkgs/commit/0eb5e2c97a2806a6414568a2fcf9f8e13fc330fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0eb5e2c97a2806a6414568a2fcf9f8e13fc330fb..pull/585921/head))
Merge: [`323b79950c907e50af746affbf1c7bf0182ab2c1`](https://github.com/NixOS/nixpkgs/commit/323b79950c907e50af746affbf1c7bf0182ab2c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43020779837/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mahfw3p4scvbl3qiq2zl1szx5b94s6fn-beads-1.3.2 \
  /nix/store/q7df60yns64k5m2zxlbfw9drzhsbyl2j-dolt-2.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/24ghva889y0rig4fpr55v5nh5d98kcsl-beads-1.3.2 \
  /nix/store/xkqscmkq0kb11r77b3vmynzq8jrxff8q-dolt-2.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/142bf2a635dbpxhvjn8qz4zbnkl51v6k-dolt-2.7.2 \
  /nix/store/l7ajdxip2nbl674wkqmkfczy78mdflcm-beads-1.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- dolt
- beads

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- dolt
- beads

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- beads
- dolt
