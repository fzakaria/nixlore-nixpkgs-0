From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.148.1 -> 0.148.2
Date: Sun, 27 Jul 2025 22:58:11 +0000
Message-ID: <428943.c3124776471@nixpkgs.nixlore.dev>
In-Reply-To: <428943@nixpkgs.nixlore.dev>
References: <428943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428943#issuecomment-3124776471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428943`

Logs: https://github.com/FedericoSchonborn/nixpkgs-review-gha/actions/runs/16556249817

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428943-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/ji15a88bnlzhpkinvbmbb9vnkhmmx3m2-hugo-0.148.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428943-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/zg314jwfh6q428ymnl57nv7jqyyaq1qz-hugo-0.148.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428943-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/wyhy996fyn61b1cgbl5b7xpha74kxzcq-hugo-0.148.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428943-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/9yj3fphpkjkkhhr8pfxk5r6ws41n17qy-hugo-0.148.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hugo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hugo

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hugo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hugo
