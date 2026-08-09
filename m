From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.spotinst_spotinst: 1.238.1 -> 1.239.0
Date: Sun, 09 Aug 2026 06:01:33 +0000
Message-ID: <550700.c5230060094@nixpkgs.nixlore.dev>
In-Reply-To: <550700@nixpkgs.nixlore.dev>
References: <550700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550700#issuecomment-5230060094
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550700`
Commit: [`e813c6ff356a4500887787135c0390c4b91f8ca5`](https://github.com/NixOS/nixpkgs/commit/e813c6ff356a4500887787135c0390c4b91f8ca5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e813c6ff356a4500887787135c0390c4b91f8ca5..pull/550700/head))
Merge: [`50908d958f1abb13580236bf7111eb473e0353ce`](https://github.com/NixOS/nixpkgs/commit/50908d958f1abb13580236bf7111eb473e0353ce)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31297698097/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4daaw2xpyv75ljajy8fvnlzmm7h1a1kb-terraform-provider-spotinst-1.239.0 \
  /nix/store/ncac21mkz010npqrjhhjbh2w9mlljbww-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/m4vm2ks0izl8682854jb7ynv54bl97pc-terraform-provider-spotinst-1.239.0 \
  /nix/store/kwq03r941a88f0j25b49siq2rbwx1yr9-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vzmw1jy484545lj5syd6m25r82d54cck-config-nix-unit \
  /nix/store/s8nkipnqn78vjfvvackyqprpn3anr92v-terraform-provider-spotinst-1.239.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- terraform-providers.spotinst_spotinst
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- terraform-providers.spotinst_spotinst
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- terraform-providers.spotinst_spotinst
- tests.config-nix-unit
