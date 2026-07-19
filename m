From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-cli: 0.5.0 -> 0.6.0
Date: Sun, 19 Jul 2026 13:16:49 +0000
Message-ID: <543504.c5015861194@nixpkgs.nixlore.dev>
In-Reply-To: <543504@nixpkgs.nixlore.dev>
References: <543504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543504#issuecomment-5015861194
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543504`
Commit: [`2d2bc51aa1f8da07cae5f718db3ff0ab80d3a112`](https://github.com/NixOS/nixpkgs/commit/2d2bc51aa1f8da07cae5f718db3ff0ab80d3a112) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d2bc51aa1f8da07cae5f718db3ff0ab80d3a112..pull/543504/head))
Merge: [`03c2585daed25fa2dc0670fc3ef010cc1ce07833`](https://github.com/NixOS/nixpkgs/commit/03c2585daed25fa2dc0670fc3ef010cc1ce07833)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29688224472/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i09rzm69iljqf4g8qr1sl868r652ycb2-forgejo-cli-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hm09xadmhjmlskz86210ijlkixq8kbmh-forgejo-cli-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/a854bjlbliqgamnzahzyc8gcqxp51661-forgejo-cli-0.6.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- forgejo-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- forgejo-cli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- forgejo-cli
