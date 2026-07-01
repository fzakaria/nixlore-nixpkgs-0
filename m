From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallutils: 5.14.3 -> 5.14.4
Date: Wed, 01 Jul 2026 12:36:14 +0000
Message-ID: <537376.c4854879948@nixpkgs.nixlore.dev>
In-Reply-To: <537376@nixpkgs.nixlore.dev>
References: <537376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537376#issuecomment-4854879948
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537376`
Commit: [`cfc546a7e1472368821a7f36ed8418db35d93b9a`](https://github.com/NixOS/nixpkgs/commit/cfc546a7e1472368821a7f36ed8418db35d93b9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cfc546a7e1472368821a7f36ed8418db35d93b9a..pull/537376/head))
Merge: [`2e670e6c03f71b7c51215a74c2db0405f41e72b5`](https://github.com/NixOS/nixpkgs/commit/2e670e6c03f71b7c51215a74c2db0405f41e72b5)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28517719498/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/035297dggk0q3bb9as0ljkvcn9xa06r7-sunpaper-2.1 \
  /nix/store/h8avjjjk594jv18aaakk8f96l8fn05gz-wallutils-5.14.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/spbfz1f7xivi5c4jj58i8883jpy734gs-wallutils-5.14.4 \
  /nix/store/3szd52rzn7ci0phmgj2bv9dkg29b45k2-sunpaper-2.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- sunpaper
- wallutils

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- sunpaper
- wallutils

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
