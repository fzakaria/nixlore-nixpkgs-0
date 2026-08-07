From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amneziawg-tools: 3.0.20260730 -> 3.0.20260805
Date: Fri, 07 Aug 2026 15:01:55 +0000
Message-ID: <550177.c5218663139@nixpkgs.nixlore.dev>
In-Reply-To: <550177@nixpkgs.nixlore.dev>
References: <550177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550177#issuecomment-5218663139
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550177`
Commit: [`6743c830940b597f5369bb2cf7ef104d7e8f5a8c`](https://github.com/NixOS/nixpkgs/commit/6743c830940b597f5369bb2cf7ef104d7e8f5a8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6743c830940b597f5369bb2cf7ef104d7e8f5a8c..pull/550177/head))
Merge: [`836c5eb0b5b8b9ad93da9fdadc6233ce74e2b958`](https://github.com/NixOS/nixpkgs/commit/836c5eb0b5b8b9ad93da9fdadc6233ce74e2b958)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31189853102/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h6svn92k5s95p5agm25j09fkdl19hgbm-amneziawg-tools-3.0.20260805-man \
  /nix/store/iq7hj36ghxz4rjysayxi92gpzbvmbi0n-amneziawg-tools-3.0.20260805 \
  /nix/store/fg3xl98bm15gsh6qpc5k5nxgb8yccdrh-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/sjra6fq9hqzy2z2jsmpjviwwzrn6ssiy-config-nix-unit \
  /nix/store/cj0m8bhlpj0sgghfdpzn49q4mn619g7r-amneziawg-tools-3.0.20260805-man \
  /nix/store/zsrqfbfz02yj4wx8inbhzj4h0wmmb1jg-amneziawg-tools-3.0.20260805
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yqm68hsrvibrj4sxy3ndwr9x47p6ig5j-amneziawg-tools-3.0.20260805-man \
  /nix/store/1bjq88xp5yxlf4fm4mqgxk3sd1632bwx-amneziawg-tools-3.0.20260805 \
  /nix/store/xnfaxj3rnpgjwa24k1r98gdci3kwc6gn-config-nix-unit
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- amneziawg-tools
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- amneziawg-tools
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- amneziawg-tools
- tests.config-nix-unit
