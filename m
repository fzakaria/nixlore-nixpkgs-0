From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxfmt: 0.58.0 -> 0.59.0
Date: Sun, 19 Jul 2026 14:20:53 +0000
Message-ID: <543516.c5016063543@nixpkgs.nixlore.dev>
In-Reply-To: <543516@nixpkgs.nixlore.dev>
References: <543516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543516#issuecomment-5016063543
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543516`
Commit: [`83ee6c36f50e950662885f56959a40fb0be452b5`](https://github.com/NixOS/nixpkgs/commit/83ee6c36f50e950662885f56959a40fb0be452b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83ee6c36f50e950662885f56959a40fb0be452b5..pull/543516/head))
Merge: [`7a01ff40937ad0f1e398d53dad01a36f030b0ede`](https://github.com/NixOS/nixpkgs/commit/7a01ff40937ad0f1e398d53dad01a36f030b0ede)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29690303923/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qvih5qnh40yhpnqgp6dklpym26nr3i8k-vscode-extension-oxc-oxc-vscode-1.58.0 \
  /nix/store/zkfivh60c0wd373xk4sps4mhznwk1vzz-oxfmt-0.59.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/038msz8f33wwwcjr04iw711c3ynm0c87-oxfmt-0.59.0 \
  /nix/store/4q6v3c4h4cz2farpsdb19gbx3jxwp59h-vscode-extension-oxc-oxc-vscode-1.58.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/p8gypd7jnm934z0vh2lxx54d50lg8r25-vscode-extension-oxc-oxc-vscode-1.58.0 \
  /nix/store/j0qdrgpwr19xcsf3xkzra9wm3sd4vn4f-oxfmt-0.59.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- oxfmt
- vscode-extensions.oxc.oxc-vscode

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- oxfmt
- vscode-extensions.oxc.oxc-vscode

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- oxfmt
- vscode-extensions.oxc.oxc-vscode
