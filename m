From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.citeproc-py: 0.11.1 -> 0.12.1
Date: Tue, 03 Nov 2026 06:34:30 +0000
Message-ID: <582135.c6597127091@nixpkgs.nixlore.dev>
In-Reply-To: <582135@nixpkgs.nixlore.dev>
References: <582135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582135#issuecomment-6597127091
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582135`
Commit: [`fde5ca69d34a7f95ca746ea72136c385a010edb2`](https://github.com/NixOS/nixpkgs/commit/fde5ca69d34a7f95ca746ea72136c385a010edb2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fde5ca69d34a7f95ca746ea72136c385a010edb2..pull/582135/head))
Merge: [`9e2c98ca998285fb0ea286d89d6b41708eb15a7f`](https://github.com/NixOS/nixpkgs/commit/9e2c98ca998285fb0ea286d89d6b41708eb15a7f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41589429660/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/skdbapf5chra946ps531j1am794w0947-python3.14-citeproc-py-0.12.1-dist \
  /nix/store/lp0pcfm4j38sq5mf215vk2apkv2wssgz-python3.14-citeproc-py-0.12.1 \
  /nix/store/hl5732y7q617rw9asfb670skzzns48v8-python3.13-citeproc-py-0.12.1-dist \
  /nix/store/ycky68yncy8282rzcjvf8h43s6xb1xi8-python3.13-citeproc-py-0.12.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/amq1z32xv30if39h85z8fyrha4g4q9wg-python3.14-citeproc-py-0.12.1 \
  /nix/store/ibyq5dcfsr7spm04vpn942jmyjkyjizi-python3.13-citeproc-py-0.12.1 \
  /nix/store/b4s6xbfnsxl8qvvlkxbzz6npd4shx892-python3.13-citeproc-py-0.12.1-dist \
  /nix/store/iri5w6yk3cbv1cq0773sjvanjgfcvqzz-python3.14-citeproc-py-0.12.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nm6551xbfhx8lnkmy4drpjckdy9hhzrr-python3.13-citeproc-py-0.12.1-dist \
  /nix/store/mls1hj5h0fb58pd06pimacyd6v95p6qj-python3.14-citeproc-py-0.12.1-dist \
  /nix/store/j3yz0fi0gw31m4zs9mq89scd0cwdz0gn-python3.13-citeproc-py-0.12.1 \
  /nix/store/awxy90wq8mdykmcay7qxx7k0s2j7q15q-python3.14-citeproc-py-0.12.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.duecredit
- python313Packages.duecredit

  :white_check_mark: 2 packages built:

- python314Packages.citeproc-py
- python313Packages.citeproc-py

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.duecredit
- python313Packages.duecredit

  :white_check_mark: 2 packages built:

- python314Packages.citeproc-py
- python313Packages.citeproc-py

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.duecredit
- python314Packages.duecredit

  :white_check_mark: 2 packages built:

- python313Packages.citeproc-py
- python314Packages.citeproc-py
