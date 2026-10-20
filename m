From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-meta: 26.09 -> 26.10
Date: Tue, 20 Oct 2026 04:45:23 +0000
Message-ID: <574905.c6283587691@nixpkgs.nixlore.dev>
In-Reply-To: <574905@nixpkgs.nixlore.dev>
References: <574905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574905#issuecomment-6283587691
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574905`
Commit: [`79fe9cf7369a5424f552ce6321f665141d51a948`](https://github.com/NixOS/nixpkgs/commit/79fe9cf7369a5424f552ce6321f665141d51a948) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79fe9cf7369a5424f552ce6321f665141d51a948..pull/574905/head))
Merge: [`3f41dd2441230a560b4a3321d198df7d1a7fe061`](https://github.com/NixOS/nixpkgs/commit/3f41dd2441230a560b4a3321d198df7d1a7fe061)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39368977390/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x5pjlmq5j134hl0fsw64363k79x4lhj4-mautrix-meta-26.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wicn9j9xr2i4xmd8kqgdj583623aa479-mautrix-meta-26.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cbry202l6jc2ngp8nhjmghj61i0ig0d7-mautrix-meta-26.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mautrix-meta

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mautrix-meta

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mautrix-meta
