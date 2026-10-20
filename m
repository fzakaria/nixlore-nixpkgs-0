From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inform6: 6.44-r3 -> 6.44-r7
Date: Tue, 20 Oct 2026 05:24:23 +0000
Message-ID: <574751.c6284056432@nixpkgs.nixlore.dev>
In-Reply-To: <574751@nixpkgs.nixlore.dev>
References: <574751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574751#issuecomment-6284056432
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574751`
Commit: [`6fcd35a62489266e533b61d1f605e857b9cc6f4b`](https://github.com/NixOS/nixpkgs/commit/6fcd35a62489266e533b61d1f605e857b9cc6f4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fcd35a62489266e533b61d1f605e857b9cc6f4b..pull/574751/head))
Merge: [`0daf20260c5ed624be870cd95704e3bfde8ff485`](https://github.com/NixOS/nixpkgs/commit/0daf20260c5ed624be870cd95704e3bfde8ff485)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39374362763/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/29blmfbh9z42lxcnf2ig8ij1l8japqpp-inform6-6.44-r7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/psnjpv8kmqzm9xzz0m2nz6dcrr3rqnyl-inform6-6.44-r7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ql0z1dm2zhbwvh0qgfpcc89rcd7mdnd-inform6-6.44-r7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inform6

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inform6

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- inform6
