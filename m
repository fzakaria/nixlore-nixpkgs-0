From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-billing: 7.0.0 -> 8.0.0
Date: Fri, 30 Oct 2026 23:36:23 +0000
Message-ID: <537135.c6535787997@nixpkgs.nixlore.dev>
In-Reply-To: <537135@nixpkgs.nixlore.dev>
References: <537135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537135#issuecomment-6535787997
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 537135 --eval local`
Commit: [`e6613a59e5b820de6554bc97748352282550b44a`](https://github.com/NixOS/nixpkgs/commit/e6613a59e5b820de6554bc97748352282550b44a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6613a59e5b820de6554bc97748352282550b44a..pull/537135/head))
Merge: [`af7783194baf6089f0ee2b0c93600660ff75635c`](https://github.com/NixOS/nixpkgs/commit/af7783194baf6089f0ee2b0c93600660ff75635c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41142246209/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pmd0f6id5vrzczk6bmadb9zxxc97glhf-python3.14-azure-mgmt-billing-8.0.0 \
  /nix/store/hrk4zz0ld2ab10dq9rp6xk8pl46px45l-python3.13-azure-mgmt-billing-8.0.0-dist \
  /nix/store/w3zdkhyl4n7c6ym4v1w1kyabhrds3zmf-python3.14-azure-mgmt-billing-8.0.0-dist \
  /nix/store/29xg12cnxcq0g122k9f9pjcrwch46grb-python3.13-azure-mgmt-billing-8.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8zbxrx912gi1l2kn7iwp5n8p0q8igd37-python3.14-azure-mgmt-billing-8.0.0-dist \
  /nix/store/d667dpypkasvrpk8azsmmickam1m3z3g-python3.13-azure-mgmt-billing-8.0.0-dist \
  /nix/store/k81lsz9fvnz926ml1c75fcxi4h7k5qam-python3.14-azure-mgmt-billing-8.0.0 \
  /nix/store/5ziq25mi33263dw8hd514gp35qdk518k-python3.13-azure-mgmt-billing-8.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/53h7280xkhzp2ml4q5vri2x27nl9vc79-python3.13-azure-mgmt-billing-8.0.0 \
  /nix/store/l0jg18pib2mdzln2jscwz9747wiwx048-python3.14-azure-mgmt-billing-8.0.0 \
  /nix/store/z9k60w7k2bb6p86wbnk381x3cbywc205-python3.14-azure-mgmt-billing-8.0.0-dist \
  /nix/store/dgfwjl9szywy8pp7xgp1g9c8xjsms1zn-python3.13-azure-mgmt-billing-8.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-billing
- python313Packages.azure-mgmt-billing

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-billing
- python314Packages.azure-mgmt-billing

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-billing
- python314Packages.azure-mgmt-billing
