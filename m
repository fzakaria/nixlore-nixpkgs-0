From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crengine-ng: 0.9.13 -> 0.9.15
Date: Wed, 04 Nov 2026 08:14:33 +0000
Message-ID: <572476.c6626014134@nixpkgs.nixlore.dev>
In-Reply-To: <572476@nixpkgs.nixlore.dev>
References: <572476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572476#issuecomment-6626014134
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 572476`
Commit: [`8e8211810f4d91c2e9bc15d769d800a295dc274f`](https://github.com/NixOS/nixpkgs/commit/8e8211810f4d91c2e9bc15d769d800a295dc274f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e8211810f4d91c2e9bc15d769d800a295dc274f..pull/572476/head))
Merge: [`9e1675fc742a50ad4bc2a69db03601111cfc3511`](https://github.com/NixOS/nixpkgs/commit/9e1675fc742a50ad4bc2a69db03601111cfc3511)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797153820/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y6v88gfs96r1cczw1sfbm2yl6zlpj993-crengine-ng-0.9.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lswik5j68irqcfz73hsvd1klbqgsnb8l-crengine-ng-0.9.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4gnazgwjkxkf6y047s7hw1c73jh3pfyr-crengine-ng-0.9.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crengine-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crengine-ng

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- crengine-ng
