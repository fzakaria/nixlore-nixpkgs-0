From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 1.1.5 -> 1.2.1
Date: Mon, 07 Dec 2026 14:54:01 +0000
Message-ID: <598629.c7485898734@nixpkgs.nixlore.dev>
In-Reply-To: <598629@nixpkgs.nixlore.dev>
References: <598629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598629#issuecomment-7485898734
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598629`
Commit: [`6d54dcdb599c20ce5a4b484d9cfa4f364226e44d`](https://github.com/NixOS/nixpkgs/commit/6d54dcdb599c20ce5a4b484d9cfa4f364226e44d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d54dcdb599c20ce5a4b484d9cfa4f364226e44d..pull/598629/head))
Merge: [`0b8d62cee16bd65ddb6a976f02c2582500f4f953`](https://github.com/NixOS/nixpkgs/commit/0b8d62cee16bd65ddb6a976f02c2582500f4f953)

Triggered by @matshch (2412121)
Logs: https://github.com/matshch/nixpkgs-review-gha/actions/runs/47845353828/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/gmkwyfbvkwb99j08zh0a4kgcwkgh6lwv-desync-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/xlmrygah97d9ynfav0bwz05hipbmi32f-desync-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/1sq00i4b8v4zwhaqm1p0cc6zxgp1mzsp-desync-1.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- desync

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- desync

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- desync
