From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-cli: 3.90.0 -> 3.90.1
Date: Fri, 07 Aug 2026 14:39:13 +0000
Message-ID: <550179.c5218429963@nixpkgs.nixlore.dev>
In-Reply-To: <550179@nixpkgs.nixlore.dev>
References: <550179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550179#issuecomment-5218429963
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550179`
Commit: [`93fcd0344741f1b6bb6aaaa70cd9c1149066ff75`](https://github.com/NixOS/nixpkgs/commit/93fcd0344741f1b6bb6aaaa70cd9c1149066ff75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93fcd0344741f1b6bb6aaaa70cd9c1149066ff75..pull/550179/head))
Merge: [`02d2306b9109c078106df122920e5a0ad6ed70b4`](https://github.com/NixOS/nixpkgs/commit/02d2306b9109c078106df122920e5a0ad6ed70b4)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31187701968/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hn9jmmfpj7kj489b9f2sv5ygvb07fn1j-oci-cli-3.90.1 \
  /nix/store/jz6r9z5sjna7yx6nmg22x91c8ysjrkn1-oci-cli-3.90.1-dist \
  /nix/store/3lkqd1hxq3xxnzapkwpms5k76m0nb4h2-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/irjg3m8y36b4x2vw8z4n47qspiy0y0v4-oci-cli-3.90.1 \
  /nix/store/jb8dqf6is9p1pirvqkc6baxlqzfyy93v-config-nix-unit \
  /nix/store/x5qlj25b1am7asz5mcmrwv4r55s83fl2-oci-cli-3.90.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0bdvmrnyfnxnc023xpgjvp0qjyk1vzks-oci-cli-3.90.1-dist \
  /nix/store/s1fx5infaz5kd0lq0s6yhh83j4861441-config-nix-unit \
  /nix/store/adcnpw38y6v7qaxhn0jpv0q26inw4gsn-oci-cli-3.90.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- oci-cli
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- oci-cli
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- oci-cli
- tests.config-nix-unit
