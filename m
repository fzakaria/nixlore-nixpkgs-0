From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] officecli: 1.0.160 -> 1.0.164
Date: Thu, 19 Nov 2026 00:29:10 +0000
Message-ID: <589882.c6995810128@nixpkgs.nixlore.dev>
In-Reply-To: <589882@nixpkgs.nixlore.dev>
References: <589882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589882#issuecomment-6995810128
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589882`
Commit: [`cb0fcdd34a4328b71d6aeb6c75f58a1512acf0b3`](https://github.com/NixOS/nixpkgs/commit/cb0fcdd34a4328b71d6aeb6c75f58a1512acf0b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb0fcdd34a4328b71d6aeb6c75f58a1512acf0b3..pull/589882/head))
Merge: [`8e98c5b657050f0ce51f289a591b53f7ca609a93`](https://github.com/NixOS/nixpkgs/commit/8e98c5b657050f0ce51f289a591b53f7ca609a93)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44425489258/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wj08s99v8gwc0ca0r5f90p42ckv7w286-officecli-1.0.162
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/428f20xarrm10pzhgr95491jr4768lky-officecli-1.0.162
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- officecli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- officecli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- officecli
