From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscaler: 1.6.3 -> 1.6.4
Date: Sun, 19 Jul 2026 14:51:23 +0000
Message-ID: <543497.c5016163339@nixpkgs.nixlore.dev>
In-Reply-To: <543497@nixpkgs.nixlore.dev>
References: <543497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543497#issuecomment-5016163339
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543497`
Commit: [`15b05080b692a756d3a0d634fb000d1f785d1e8b`](https://github.com/NixOS/nixpkgs/commit/15b05080b692a756d3a0d634fb000d1f785d1e8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15b05080b692a756d3a0d634fb000d1f785d1e8b..pull/543497/head))
Merge: [`92c764975586ebb7e302654ec0124b43a0937f56`](https://github.com/NixOS/nixpkgs/commit/92c764975586ebb7e302654ec0124b43a0937f56)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29691560305/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qfmzv9y7x8w7k9gfqj8arc34rl5hn72l-upscaler-1.6.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jipv47rv98yl9cz0w127j75jcgqhz156-upscaler-1.6.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- upscaler

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- upscaler

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
