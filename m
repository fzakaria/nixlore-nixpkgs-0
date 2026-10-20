From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merchant: init at 1.0.5
Date: Tue, 20 Oct 2026 02:17:19 +0000
Message-ID: <428749.c6281783171@nixpkgs.nixlore.dev>
In-Reply-To: <428749@nixpkgs.nixlore.dev>
References: <428749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428749#issuecomment-6281783171
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 428749`
Commit: [`0031f28d3d388c40e1ce4739f2d22fcb2ab05f6c`](https://github.com/NixOS/nixpkgs/commit/0031f28d3d388c40e1ce4739f2d22fcb2ab05f6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0031f28d3d388c40e1ce4739f2d22fcb2ab05f6c..pull/428749/head))
Merge: [`3a23ee0cd9c11e32a1a979ed75567420fdf5db8f`](https://github.com/NixOS/nixpkgs/commit/3a23ee0cd9c11e32a1a979ed75567420fdf5db8f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39357608617/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hmgm3lr2s5b2bqx88qiz0pqdqnp81ri0-merchant-1.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lbv409x6mgkc2jisxxp6wfw8khnm11ph-merchant-1.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91sabnaljzzjp4g4vd23w64mp6xkn7bl-merchant-1.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- merchant

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- merchant

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- merchant
