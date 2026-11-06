From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freelens-bin: 1.10.3 -> 2.0.0
Date: Fri, 06 Nov 2026 01:29:20 +0000
Message-ID: <583755.c6674240613@nixpkgs.nixlore.dev>
In-Reply-To: <583755@nixpkgs.nixlore.dev>
References: <583755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583755#issuecomment-6674240613
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583755`
Commit: [`fb72f0b03a6530be820bb07ebf80b72966a7f0db`](https://github.com/NixOS/nixpkgs/commit/fb72f0b03a6530be820bb07ebf80b72966a7f0db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb72f0b03a6530be820bb07ebf80b72966a7f0db..pull/583755/head))
Merge: [`a89a9aea5dc97e0611ac85c9d6db406825da4409`](https://github.com/NixOS/nixpkgs/commit/a89a9aea5dc97e0611ac85c9d6db406825da4409)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42142705938/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/syb13y58l6ni8gwfcniz5lcvi18v8nfv-freelens-bin-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkx1nmq4bn29zfvdknh7s60kx9xknpxc-freelens-bin-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2jmhpqqgf8zifb3z23jf9v2jpshgsylx-freelens-bin-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freelens-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freelens-bin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- freelens-bin
