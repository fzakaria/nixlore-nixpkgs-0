From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zuban: fix hash
Date: Fri, 05 Jun 2026 15:35:09 +0000
Message-ID: <528467.c4633131781@nixpkgs.nixlore.dev>
In-Reply-To: <528467@nixpkgs.nixlore.dev>
References: <528467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528467#issuecomment-4633131781
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528467`
Commit: [`aa080ad7ede1a7f5725f793fa6d7288525ebf000`](https://github.com/NixOS/nixpkgs/commit/aa080ad7ede1a7f5725f793fa6d7288525ebf000) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa080ad7ede1a7f5725f793fa6d7288525ebf000..pull/528467/head))
Merge: [`eea825caeec52ddbe707f9e1cd4fa217a61c3ed9`](https://github.com/NixOS/nixpkgs/commit/eea825caeec52ddbe707f9e1cd4fa217a61c3ed9)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27023208137

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528467-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8brnk8ybq5vvvwn3nbzggzplmx5cyxyi-zuban-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528467-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5b7lq24h0l8qhbbpqgbnkbk7rh55k3j1-zuban-0.8.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528467-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7qqiy84nn4kbnav5x9r80inak1vn8s11-zuban-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528467-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9icj1ldaqbvw3rfcigfg44l0jdiicnp4-zuban-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zuban

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zuban

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zuban

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zuban
