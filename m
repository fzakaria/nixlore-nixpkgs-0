From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "n8n: 2.32.6 -> 2.33.7"
Date: Sun, 09 Aug 2026 12:22:14 +0000
Message-ID: <550745.c5231497010@nixpkgs.nixlore.dev>
In-Reply-To: <550745@nixpkgs.nixlore.dev>
References: <550745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550745#issuecomment-5231497010
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550745 --package n8n --package tests.config-nix-unit --package n8n.passthru.tests`
Commit: [`8704b408d760807b5bf5efd5f238240d02ba1921`](https://github.com/NixOS/nixpkgs/commit/8704b408d760807b5bf5efd5f238240d02ba1921) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8704b408d760807b5bf5efd5f238240d02ba1921..pull/550745/head))
Merge: [`dc4c463ad87e280c6c68299322e2b812149f23b9`](https://github.com/NixOS/nixpkgs/commit/dc4c463ad87e280c6c68299322e2b812149f23b9)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31311890199/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9x977lizg3jfinzpn0sqx5faqw477z3a-n8n-2.32.6 \
  /nix/store/pf0473h1v51y0x1yra698lihya3iah6k-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lsnmdhf52q7fr7piq90ll9xw237jj5pn-config-nix-unit \
  /nix/store/nm7xx9xw0chv1v8addcr612hig423irq-n8n-2.32.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4m82x9kjsg2hjvvzg5l84mrk97kql6yq-n8n-2.32.6
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- n8n
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- n8n
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = false)
:x: 1 package still failing to build (also failed on master):

- tests.config-nix-unit
:white_check_mark: 1 package built:

- n8n
