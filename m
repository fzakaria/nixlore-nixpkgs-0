From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pup: fix version scheme
Date: Sun, 26 Jul 2026 02:56:44 +0000
Message-ID: <545795.c5081710741@nixpkgs.nixlore.dev>
In-Reply-To: <545795@nixpkgs.nixlore.dev>
References: <545795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545795#issuecomment-5081710741
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545795`
Commit: [`f4bfa10dd4aa110ca85ab2f53611dc3ad259750e`](https://github.com/NixOS/nixpkgs/commit/f4bfa10dd4aa110ca85ab2f53611dc3ad259750e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4bfa10dd4aa110ca85ab2f53611dc3ad259750e..pull/545795/head))
Merge: [`cd5d51b79dec844920aa52e427874ee17b41cae8`](https://github.com/NixOS/nixpkgs/commit/cd5d51b79dec844920aa52e427874ee17b41cae8)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/30185232231/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gmq0w06i0xx5jx8vk054fpgmfrxl0qx5-pup-0.4.0-unstable-2022-03-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xpyya3rhhh7cp6dp9zwwwsl5nhd4sr91-pup-0.4.0-unstable-2022-03-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jqgbqigjy793hvkfqxckpgl4wrgizyw5-pup-0.4.0-unstable-2022-03-06
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pup

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pup

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- pup
