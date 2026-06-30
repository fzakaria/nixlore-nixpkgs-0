From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitops: init at 1.15.0
Date: Tue, 30 Jun 2026 09:16:09 +0000
Message-ID: <536838.c4841767773@nixpkgs.nixlore.dev>
In-Reply-To: <536838@nixpkgs.nixlore.dev>
References: <536838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536838#issuecomment-4841767773
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536838`
Commit: [`e49cb845fca8a55fede312118dd0dedb488840f6`](https://github.com/NixOS/nixpkgs/commit/e49cb845fca8a55fede312118dd0dedb488840f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e49cb845fca8a55fede312118dd0dedb488840f6..pull/536838/head))
Merge: [`f29167bee0fcd6f5d27db4ea545ace52bf8e0bc2`](https://github.com/NixOS/nixpkgs/commit/f29167bee0fcd6f5d27db4ea545ace52bf8e0bc2)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28433221950/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h5hij52lmm4vcwg9anz5c3vk0d4y3iwk-kitops-1.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6zalgqx67bc6a2nlyq8dxinykaqz18bd-kitops-1.15.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5rq1ww07j24029767qsz2xq2j290d6p8-kitops-1.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hhvw2cnpzq6ahhpibwhxff27b046gvw1-kitops-1.15.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- kitops

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- kitops

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- kitops

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- kitops
