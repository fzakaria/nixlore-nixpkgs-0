From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atomgit-cli: 0.6.0 -> 0.7.1
Date: Sun, 09 Aug 2026 13:27:19 +0000
Message-ID: <550697.c5231759851@nixpkgs.nixlore.dev>
In-Reply-To: <550697@nixpkgs.nixlore.dev>
References: <550697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550697#issuecomment-5231759851
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550697`
Commit: [`b804f6c0f9efc153a3579c04fc4f68f5ca2c9a6f`](https://github.com/NixOS/nixpkgs/commit/b804f6c0f9efc153a3579c04fc4f68f5ca2c9a6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b804f6c0f9efc153a3579c04fc4f68f5ca2c9a6f..pull/550697/head))
Merge: [`46158c416b68e6f1e2242bdc6dc13433dafc47f7`](https://github.com/NixOS/nixpkgs/commit/46158c416b68e6f1e2242bdc6dc13433dafc47f7)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31315348870/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/azm3d0cbcx550bbl71y1yr3pm0lhyxnf-atomgit-cli-0.7.1 \
  /nix/store/j0ck56fs2w2qq1dvvc9hk7j1nvi765cl-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6hrmr7npi7igrzab8rkkkad029s3w1xk-config-nix-unit \
  /nix/store/vqzn0dz4q6507bdv8fcqllg08c8aln6r-atomgit-cli-0.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9d1spp3a1ncym79cyh8bin7i2nmzp98l-atomgit-cli-0.7.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- atomgit-cli
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- atomgit-cli
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = false)
:x: 1 package still failing to build (also failed on master):

- tests.config-nix-unit
:white_check_mark: 1 package built:

- atomgit-cli
