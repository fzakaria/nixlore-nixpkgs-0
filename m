From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iprange: 2.0.0 -> 2.1.1
Date: Sat, 20 Jun 2026 15:21:42 +0000
Message-ID: <533628.c4758720562@nixpkgs.nixlore.dev>
In-Reply-To: <533628@nixpkgs.nixlore.dev>
References: <533628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533628#issuecomment-4758720562
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533628`
Commit: [`e3e2cfb4225ecaaa5e3194fbd1cbe1a44e1b981e`](https://github.com/NixOS/nixpkgs/commit/e3e2cfb4225ecaaa5e3194fbd1cbe1a44e1b981e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3e2cfb4225ecaaa5e3194fbd1cbe1a44e1b981e..pull/533628/head))
Merge: [`9249a8dd67dd8a168f3496d0c51b88015a5fc558`](https://github.com/NixOS/nixpkgs/commit/9249a8dd67dd8a168f3496d0c51b88015a5fc558)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27875238970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dmpfb3cmyq71m835zjv8ahp1x9lqkiir-iprange-2.1.0 \
  /nix/store/5d73n23ibl3im62wadflb03if76v9lb8-firehol-3.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/m9ns5s2gvqlb0am5wq96yc8zxk71mxdr-iprange-2.1.0 \
  /nix/store/mf2ipcsajmk35mqm1v68c6vsc7a7q0gs-firehol-3.1.8
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vvpk3ayxk93dg7cf65rapvdvdzx3dqaw-iprange-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/55ayvafffki7cdbzpjpnnnlfxnjgvm9f-iprange-2.1.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- firehol
- iprange

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- firehol
- iprange

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- iprange

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- iprange
