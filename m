From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ergo: 6.0.7 -> 6.0.8
Date: Tue, 20 Oct 2026 12:37:40 +0000
Message-ID: <573516.c6291009246@nixpkgs.nixlore.dev>
In-Reply-To: <573516@nixpkgs.nixlore.dev>
References: <573516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573516#issuecomment-6291009246
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573516`
Commit: [`9de73c478807aa5bba9bed7ec5d57f2ae3b2f044`](https://github.com/NixOS/nixpkgs/commit/9de73c478807aa5bba9bed7ec5d57f2ae3b2f044) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9de73c478807aa5bba9bed7ec5d57f2ae3b2f044..pull/573516/head))
Merge: [`d0408fe949e63f87229b75406fca8ae2873374fe`](https://github.com/NixOS/nixpkgs/commit/d0408fe949e63f87229b75406fca8ae2873374fe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39423271753/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wsxb3qdgj5kppzr2sq6fjx43rlys98df-ergo-6.0.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s41qgpbizclj4ylxv7hqsp60ndbp58lz-ergo-6.0.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rilzyh8zfnns3nzxvbyx5fmksa809zi0-ergo-6.0.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ergo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ergo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ergo
