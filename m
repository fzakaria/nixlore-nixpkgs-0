From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evtx: 0.12.1 -> 0.12.2
Date: Sun, 21 Jun 2026 06:21:27 +0000
Message-ID: <533795.c4761116702@nixpkgs.nixlore.dev>
In-Reply-To: <533795@nixpkgs.nixlore.dev>
References: <533795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533795#issuecomment-4761116702
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533795`
Commit: [`9dac53b0da3417785ca4bf08c1045eb63372dd2d`](https://github.com/NixOS/nixpkgs/commit/9dac53b0da3417785ca4bf08c1045eb63372dd2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9dac53b0da3417785ca4bf08c1045eb63372dd2d..pull/533795/head))
Merge: [`22676f67f93ee5d6a6e15d10c21ac7863c389562`](https://github.com/NixOS/nixpkgs/commit/22676f67f93ee5d6a6e15d10c21ac7863c389562)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27895570739/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qd45bwggdyp1r0rz3rjy75dk63vgs2r1-evtx-0.12.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xhnjd5wccw4s62jw0zzxkqnbn8hxwizw-evtx-0.12.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ivhz7rhnav2hfnw0cdybj79p6ran1vzk-evtx-0.12.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gw55mchkmb7a3w1iqhcn7b70dm12dwks-evtx-0.12.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- evtx

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- evtx

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- evtx

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- evtx
