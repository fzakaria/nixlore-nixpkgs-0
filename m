From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glauth: 2.5.0 -> 2.5.1
Date: Sun, 19 Jul 2026 13:17:48 +0000
Message-ID: <543508.c5015864346@nixpkgs.nixlore.dev>
In-Reply-To: <543508@nixpkgs.nixlore.dev>
References: <543508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543508#issuecomment-5015864346
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543508`
Commit: [`f4c30622bab7c3fe59da1a8843c380478d42a912`](https://github.com/NixOS/nixpkgs/commit/f4c30622bab7c3fe59da1a8843c380478d42a912) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4c30622bab7c3fe59da1a8843c380478d42a912..pull/543508/head))
Merge: [`17f30b9fa9c530fe9d08533863af621a0d75879e`](https://github.com/NixOS/nixpkgs/commit/17f30b9fa9c530fe9d08533863af621a0d75879e)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29688471638/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bzlv6n0vhp0n6gh4ikcn140cvkyr0r8v-glauth-2.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7d72v17c7ml4fi8nw0hbc6278a71kfah-glauth-2.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/v3zgzf5l6qpxhx2cbw2ni0h4yxi1h0bh-glauth-2.5.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- glauth

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- glauth

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- glauth
