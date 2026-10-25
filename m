From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planarity: 4.0.1.0 -> 5.1.0.0
Date: Sun, 25 Oct 2026 13:04:57 +0000
Message-ID: <532967.c6398003861@nixpkgs.nixlore.dev>
In-Reply-To: <532967@nixpkgs.nixlore.dev>
References: <532967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532967#issuecomment-6398003861
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 532967`
Commit: [`f25623cabd45b10df98c1173871a480db014f7b2`](https://github.com/NixOS/nixpkgs/commit/f25623cabd45b10df98c1173871a480db014f7b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f25623cabd45b10df98c1173871a480db014f7b2..pull/532967/head))
Merge: [`3303a07197af19aa626d73847b3f18b72933dd7f`](https://github.com/NixOS/nixpkgs/commit/3303a07197af19aa626d73847b3f18b72933dd7f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40194578294/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iap8pnmq1q1414v7v90li3ljik6xizl2-planarity-5.1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gd41x1jzan0b5iajk8navpgx1744j2fy-planarity-5.1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bsl29k60gzkb3vwcqg5kng6xj5fcsk21-planarity-5.1.0.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- sageWithDoc
- sage

  :white_check_mark: 1 package built:

- planarity

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 1 package built:

- planarity

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 1 package built:

- planarity
