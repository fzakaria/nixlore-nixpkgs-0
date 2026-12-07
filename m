From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 1.1.5 -> 1.2.1
Date: Mon, 07 Dec 2026 06:40:37 +0000
Message-ID: <598629.c7474093082@nixpkgs.nixlore.dev>
In-Reply-To: <598629@nixpkgs.nixlore.dev>
References: <598629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598629#issuecomment-7474093082
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598629`
Commit: [`e96a9ce784e816e945e7b785257e96d39cd7eafb`](https://github.com/NixOS/nixpkgs/commit/e96a9ce784e816e945e7b785257e96d39cd7eafb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e96a9ce784e816e945e7b785257e96d39cd7eafb..pull/598629/head))
Merge: [`608340d887aa5a10fb78a69a5cfcff784304f3ff`](https://github.com/NixOS/nixpkgs/commit/608340d887aa5a10fb78a69a5cfcff784304f3ff)

Triggered by @matshch (2412121)
Logs: https://github.com/matshch/nixpkgs-review-gha/actions/runs/47764459301/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/jd5lm1hdbiq5pamq86jwixc0sqr2pvqv-desync-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/rq681z37hkfq7s759yirxm3knirkr2xs-desync-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/famxk51zv4zwh093an5ad6vpmjfidgjh-desync-1.2.0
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
