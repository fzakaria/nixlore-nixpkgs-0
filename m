From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.27.1 -> 2.27.2
Date: Wed, 21 Oct 2026 01:46:23 +0000
Message-ID: <571573.c6305968538@nixpkgs.nixlore.dev>
In-Reply-To: <571573@nixpkgs.nixlore.dev>
References: <571573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571573#issuecomment-6305968538
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571573`
Commit: [`92048b869abf3200b1faec24f54b2370f9719dc2`](https://github.com/NixOS/nixpkgs/commit/92048b869abf3200b1faec24f54b2370f9719dc2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92048b869abf3200b1faec24f54b2370f9719dc2..pull/571573/head))
Merge: [`664df4e61319cd7b237b41a423775f333f6a7b44`](https://github.com/NixOS/nixpkgs/commit/664df4e61319cd7b237b41a423775f333f6a7b44)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39528668125/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4c989cf9z09zw2zhm3akyv9h8haccll6-codeql-2.27.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/raprxv2dfzprnq3vwklxj2b91lfw52fj-codeql-2.27.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/daa5l3b8814j2095xhmk550g8ni5bgc8-codeql-2.27.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- codeql

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- codeql

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- codeql
