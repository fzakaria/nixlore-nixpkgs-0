From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litehtml: 0.9 -> 0.10
Date: Sun, 14 Jun 2026 03:46:43 +0000
Message-ID: <531527.c4700610248@nixpkgs.nixlore.dev>
In-Reply-To: <531527@nixpkgs.nixlore.dev>
References: <531527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531527#issuecomment-4700610248
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531527`
Commit: [`43f84db4dc9b246993b05b6ba774c2a1f79f47cf`](https://github.com/NixOS/nixpkgs/commit/43f84db4dc9b246993b05b6ba774c2a1f79f47cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43f84db4dc9b246993b05b6ba774c2a1f79f47cf..pull/531527/head))
Merge: [`faad74ef0a69f2b83e5e7afd7a571fb5071a53b6`](https://github.com/NixOS/nixpkgs/commit/faad74ef0a69f2b83e5e7afd7a571fb5071a53b6)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27486825507/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/98xh8l96g2vjyjzb51k49f1xsmv6bjsv-litehtml-0.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/89d4m7iaf8n5kg6nj8zqvkcrpk343jl0-litehtml-0.10
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mcvj3px17izsliq5h60wwi5s9zzydjjr-litehtml-0.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jy08zc77qjfzfh4lfrs4kdsv707rxhmw-litehtml-0.10
```
---
### `x86_64-linux`
:x: 4 packages failed to build:

- kdePackages.qodeassist-plugin (qt6Packages.qodeassist-plugin)
- qtcreator
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
:white_check_mark: 1 package built:

- litehtml

---
### `aarch64-linux`
:x: 2 packages failed to build:

- kdePackages.qodeassist-plugin (qt6Packages.qodeassist-plugin)
- qtcreator
:white_check_mark: 1 package built:

- litehtml

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- litehtml

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- litehtml
