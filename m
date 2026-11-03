From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist: 0.24.0 -> 0.25.0
Date: Tue, 03 Nov 2026 08:38:22 +0000
Message-ID: <581683.c6599085838@nixpkgs.nixlore.dev>
In-Reply-To: <581683@nixpkgs.nixlore.dev>
References: <581683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581683#issuecomment-6599085838
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581683`
Commit: [`60f052a7a2eb2ed85073dc8af3940db7b05e25d5`](https://github.com/NixOS/nixpkgs/commit/60f052a7a2eb2ed85073dc8af3940db7b05e25d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60f052a7a2eb2ed85073dc8af3940db7b05e25d5..pull/581683/head))
Merge: [`797f2b048baef592ea24d32d29aa21418864c77d`](https://github.com/NixOS/nixpkgs/commit/797f2b048baef592ea24d32d29aa21418864c77d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41603830068/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/891cfxb4y6larq2lkkimbqnha6kvl973-todoist-0.25.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gg7ndivp7az4s4s64krmvdlj0hvl38a8-todoist-0.25.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r1jh3wkrb7s7m5nhnjymyanrqhvjgp2r-todoist-0.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- todoist

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- todoist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- todoist
