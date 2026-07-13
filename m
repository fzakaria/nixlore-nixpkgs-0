From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.ms-python.vscode-python-envs: switch to platform specific binaries
Date: Mon, 13 Jul 2026 16:30:45 +0000
Message-ID: <527062.c4960231279@nixpkgs.nixlore.dev>
In-Reply-To: <527062@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062#issuecomment-4960231279
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 527062`
Commit: [`4898b206a7a4eda742c3827ba07ba8d4ff148fbc`](https://github.com/NixOS/nixpkgs/commit/4898b206a7a4eda742c3827ba07ba8d4ff148fbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4898b206a7a4eda742c3827ba07ba8d4ff148fbc..pull/527062/head))
Merge: [`481edb9a57673fccba29b30b924be5dd093d895e`](https://github.com/NixOS/nixpkgs/commit/481edb9a57673fccba29b30b924be5dd093d895e)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29266452552/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5favx6zjz6rzw1l2466zi2jv7rmy3vjl-vscode-extension-ms-python-vscode-python-envs-1.36.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7nrljqc8sw5xp35kka8bnhrdqz44syz3-vscode-extension-ms-python-vscode-python-envs-1.36.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gw75xa9ml5im5x956r5rr3i06n2y35a6-vscode-extension-ms-python-vscode-python-envs-1.36.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.ms-python.vscode-python-envs

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.ms-python.vscode-python-envs

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.ms-python.vscode-python-envs
