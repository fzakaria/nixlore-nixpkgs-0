From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-klock: 0.9.2 -> 0.9.3
Date: Wed, 11 Nov 2026 10:48:14 +0000
Message-ID: <586558.c6793787367@nixpkgs.nixlore.dev>
In-Reply-To: <586558@nixpkgs.nixlore.dev>
References: <586558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586558#issuecomment-6793787367
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586558`
Commit: [`4de12383cd6cde4905a8684547c5926b1e92c121`](https://github.com/NixOS/nixpkgs/commit/4de12383cd6cde4905a8684547c5926b1e92c121) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4de12383cd6cde4905a8684547c5926b1e92c121..pull/586558/head))
Merge: [`ec6b3ca5e23a656aea0715c40cd4744464d67f26`](https://github.com/NixOS/nixpkgs/commit/ec6b3ca5e23a656aea0715c40cd4744464d67f26)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43004932703/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2i8n60vifhca8hbx35jg9w5ca72ndy6-kubectl-klock-0.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/43xh72jz9al3a6h9v6yw39zl7p71ybnd-kubectl-klock-0.9.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vx2yfcf372xs3d3whff9di8m0qlg8hkw-kubectl-klock-0.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubectl-klock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubectl-klock

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubectl-klock
