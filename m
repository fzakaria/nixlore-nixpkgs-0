From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credhub-cli: 2.9.59 -> 2.9.60
Date: Mon, 24 Aug 2026 14:14:22 +0000
Message-ID: <556071.c5396465427@nixpkgs.nixlore.dev>
In-Reply-To: <556071@nixpkgs.nixlore.dev>
References: <556071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556071#issuecomment-5396465427
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 556071`
Commit: [`a4f7ea37ea2cbf2db14c4194e9326f89ebd4f175`](https://github.com/NixOS/nixpkgs/commit/a4f7ea37ea2cbf2db14c4194e9326f89ebd4f175) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4f7ea37ea2cbf2db14c4194e9326f89ebd4f175..pull/556071/head))
Merge: [`7bc06affabf30dad452cb2f1bd5a433ff28daa5b`](https://github.com/NixOS/nixpkgs/commit/7bc06affabf30dad452cb2f1bd5a433ff28daa5b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/32736572084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5zadnkin2y3b86c7i4df9vlb2cnvhmpj-credhub-cli-2.9.60
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/c7qpcp6bmnx966f0bjzr0nm69pri06s8-credhub-cli-2.9.60
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5g839b7qgias0f3xdb61qjvxhb65ck4h-credhub-cli-2.9.60
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- credhub-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- credhub-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- credhub-cli
