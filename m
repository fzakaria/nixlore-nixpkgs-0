From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: 1.122.0 -> 1.124.0
Date: Wed, 11 Nov 2026 14:10:37 +0000
Message-ID: <584723.c6798077082@nixpkgs.nixlore.dev>
In-Reply-To: <584723@nixpkgs.nixlore.dev>
References: <584723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584723#issuecomment-6798077082
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584723`
Commit: [`d4d115bfb204da57b1c3796fbd799fbbcb2f3b2c`](https://github.com/NixOS/nixpkgs/commit/d4d115bfb204da57b1c3796fbd799fbbcb2f3b2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4d115bfb204da57b1c3796fbd799fbbcb2f3b2c..pull/584723/head))
Merge: [`bb2d767f6c8a8521fb8b4db177368ad93f985c6a`](https://github.com/NixOS/nixpkgs/commit/bb2d767f6c8a8521fb8b4db177368ad93f985c6a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43034621411/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b8yva2za7l00510cqb4w2pzdc85r09kp-process-compose-1.124.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/szyzcg8j1lp9qrgzyq7ijvxxmm30bm3g-process-compose-1.124.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bs95l4znh88a42mxy5nh45mb8nwzy09j-process-compose-1.124.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- process-compose

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- process-compose

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- process-compose
