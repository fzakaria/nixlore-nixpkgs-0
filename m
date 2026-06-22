From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amneziawg-go: 0.2.18 -> 0.2.19
Date: Mon, 22 Jun 2026 00:52:48 +0000
Message-ID: <534085.c4763859675@nixpkgs.nixlore.dev>
In-Reply-To: <534085@nixpkgs.nixlore.dev>
References: <534085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534085#issuecomment-4763859675
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534085`
Commit: [`db16266a631b874baa075a423f759870f397c885`](https://github.com/NixOS/nixpkgs/commit/db16266a631b874baa075a423f759870f397c885) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db16266a631b874baa075a423f759870f397c885..pull/534085/head))
Merge: [`581153eaf3fd437af573627d50ead85b53f2e064`](https://github.com/NixOS/nixpkgs/commit/581153eaf3fd437af573627d50ead85b53f2e064)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27922937426/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xwxpz91w3n75bwa9ifmrqz698mg2g1lc-amneziawg-go-0.2.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/svcmq4wmrvja02d91nvm9wk2bda7wsch-amneziawg-go-0.2.19
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yhrvmh30bpzwj0mxaif8lsj7irfvpbjp-amneziawg-go-0.2.19 \
  /nix/store/9l0f9aw0s9blmhabn3x5k5jjfqxqk5vn-amneziawg-tools-1.0.20260223-man \
  /nix/store/0irm4cszk6kcfwf5kl6sm2ivnlwls3m1-amneziawg-tools-1.0.20260223
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yanln8ynmg8lmkldpbqy65g6jsj0z374-amneziawg-tools-1.0.20260223-man \
  /nix/store/xdpycha0fh5a58k1z2gdgigppv4wqmaj-amneziawg-tools-1.0.20260223 \
  /nix/store/yqhd0lcp2lbp1xlkndzgfdlr7y4j86dy-amneziawg-go-0.2.19
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- amneziawg-go

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- amneziawg-go

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- amneziawg-go
- amneziawg-tools

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- amneziawg-go
- amneziawg-tools
