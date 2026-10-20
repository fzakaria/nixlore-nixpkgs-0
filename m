From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espup: 0.17.1 -> 0.18.0
Date: Tue, 20 Oct 2026 23:36:22 +0000
Message-ID: <571854.c6304227135@nixpkgs.nixlore.dev>
In-Reply-To: <571854@nixpkgs.nixlore.dev>
References: <571854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571854#issuecomment-6304227135
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571854`
Commit: [`6d00df9a0659946d0637b08f6fd6ae423cda6505`](https://github.com/NixOS/nixpkgs/commit/6d00df9a0659946d0637b08f6fd6ae423cda6505) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d00df9a0659946d0637b08f6fd6ae423cda6505..pull/571854/head))
Merge: [`eba164c8b3d6c92248e9dfe49d3d5fac578067e0`](https://github.com/NixOS/nixpkgs/commit/eba164c8b3d6c92248e9dfe49d3d5fac578067e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39514590502/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ypibd6zxialf1bda5lwa0w3fkxjwzrg9-espup-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9i4d603k80mlr75gphwgvayxfa020jy9-espup-0.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g00x5qwbzvp4cjpzrc3pxalavv636dps-espup-0.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- espup

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- espup

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- espup
