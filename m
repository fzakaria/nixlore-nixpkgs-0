From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-rpxy: 0.13.0 -> 0.13.2
Date: Sun, 21 Jun 2026 12:02:17 +0000
Message-ID: <533888.c4761879806@nixpkgs.nixlore.dev>
In-Reply-To: <533888@nixpkgs.nixlore.dev>
References: <533888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533888#issuecomment-4761879806
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533888`
Commit: [`c1b4acfe475026e454d3d44b60c8627b252155dc`](https://github.com/NixOS/nixpkgs/commit/c1b4acfe475026e454d3d44b60c8627b252155dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1b4acfe475026e454d3d44b60c8627b252155dc..pull/533888/head))
Merge: [`fdf862bf997c72ad290dfd31bae6518f59b20752`](https://github.com/NixOS/nixpkgs/commit/fdf862bf997c72ad290dfd31bae6518f59b20752)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27903277511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1jfn0a5kw7zxqnhfxccl3h92ai9qqpsg-rust-rpxy-0.13.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i2rmwp4d3a5hg1g5kz3xr3nbc85bw4lh-rust-rpxy-0.13.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rust-rpxy

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rust-rpxy

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- rust-rpxy

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- rust-rpxy
