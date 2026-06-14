From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.160.1 -> 1.166.0
Date: Sun, 14 Jun 2026 02:26:12 +0000
Message-ID: <531498.c4700459654@nixpkgs.nixlore.dev>
In-Reply-To: <531498@nixpkgs.nixlore.dev>
References: <531498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531498#issuecomment-4700459654
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531498`
Commit: [`6699a27cc94a016a06079f48375dea406089b8ef`](https://github.com/NixOS/nixpkgs/commit/6699a27cc94a016a06079f48375dea406089b8ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6699a27cc94a016a06079f48375dea406089b8ef..pull/531498/head))
Merge: [`028bdeea5fddb08496f8775d8708072f69d75572`](https://github.com/NixOS/nixpkgs/commit/028bdeea5fddb08496f8775d8708072f69d75572)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27485645737/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rjlc00rksrqjzmlkkrh1yy502mvh37qs-doctl-1.161.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/21l6nzr1k54wqbdfbgjsw5fkrsabfrvi-doctl-1.161.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6k1y8l571k4gknqx9ydksjqandlg8mv6-doctl-1.161.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4glpcf6y7r2sl27p0j8sfk2aawdyix48-doctl-1.161.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- doctl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- doctl

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- doctl

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- doctl
