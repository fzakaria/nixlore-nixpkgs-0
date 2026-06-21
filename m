From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polonium: 1.1 -> 1.2.0
Date: Sun, 21 Jun 2026 06:11:18 +0000
Message-ID: <533799.c4761096746@nixpkgs.nixlore.dev>
In-Reply-To: <533799@nixpkgs.nixlore.dev>
References: <533799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533799#issuecomment-4761096746
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533799`
Commit: [`71850eefeb69ee0bcf5726069193ab746f7f0872`](https://github.com/NixOS/nixpkgs/commit/71850eefeb69ee0bcf5726069193ab746f7f0872) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71850eefeb69ee0bcf5726069193ab746f7f0872..pull/533799/head))
Merge: [`6a67512e2303402ecf7219ed3fa58cdf183f36dd`](https://github.com/NixOS/nixpkgs/commit/6a67512e2303402ecf7219ed3fa58cdf183f36dd)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27895392778/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4n2ni567c6ax674i4yciw6a5cc2ww160-polonium-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/k0jfm7dyzsvll1y29b8yhx1r52c4hz9l-polonium-1.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- polonium

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- polonium

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
