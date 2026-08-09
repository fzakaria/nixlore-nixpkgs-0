From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.exa-py: 2.16.2 -> 2.17.0
Date: Sun, 09 Aug 2026 06:00:27 +0000
Message-ID: <550701.c5230056188@nixpkgs.nixlore.dev>
In-Reply-To: <550701@nixpkgs.nixlore.dev>
References: <550701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550701#issuecomment-5230056188
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550701`
Commit: [`01569341181f7ef969a2f929d6efdd8e9cf7cb09`](https://github.com/NixOS/nixpkgs/commit/01569341181f7ef969a2f929d6efdd8e9cf7cb09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01569341181f7ef969a2f929d6efdd8e9cf7cb09..pull/550701/head))
Merge: [`dff1955bbe2b804c644415316c4a6e5a898628bf`](https://github.com/NixOS/nixpkgs/commit/dff1955bbe2b804c644415316c4a6e5a898628bf)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31297657313/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/sjcv741bx36if9zrkvxlznha9xfd9f58-python3.13-exa-py-2.17.0 \
  /nix/store/7app6284l1cqjzbp01xdfy23w9hzy6w5-python3.14-exa-py-2.17.0-dist \
  /nix/store/1rkw35aricrd0l3m69i0a3857nx8s3lj-python3.14-exa-py-2.17.0 \
  /nix/store/fidsfb6c5s9a4xganjmh5zrvs6g0mbij-python3.13-exa-py-2.17.0-dist \
  /nix/store/q401mam7ilijf1m9in8mb3qpblyzcpqn-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fg2ylyl5hijq1h8b4k27zn76qyxgsnmc-config-nix-unit \
  /nix/store/9ci0mvlbp8slyd5kjs9n3xwrlz2hf5gx-python3.14-exa-py-2.17.0-dist \
  /nix/store/cwx53xxpygkxp3vcb8dpbbwp371v2p2k-python3.13-exa-py-2.17.0 \
  /nix/store/byy3jvk59qhayc6c1k3a8gc68pf9k394-python3.14-exa-py-2.17.0 \
  /nix/store/bxz321m2lpyhl8rq1vbplcxwpvavphvq-python3.13-exa-py-2.17.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/c7x6y4vfrs18vnqls0ca9n1yhffjf61w-python3.14-exa-py-2.17.0-dist \
  /nix/store/p5vlrdx2d7nmak1nsnk6gmfnd99mkbi0-python3.13-exa-py-2.17.0 \
  /nix/store/0by0d5gc5pym4v346375r1kis5pn7xbm-python3.13-exa-py-2.17.0-dist \
  /nix/store/83npjacb9vgk3cln78v79029f3fh0sac-python3.14-exa-py-2.17.0 \
  /nix/store/rbg6m9xqybk0bwb9dhp99i7kx8308dyy-config-nix-unit
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.exa-py
- python314Packages.exa-py
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.exa-py
- python314Packages.exa-py
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- python313Packages.exa-py
- python314Packages.exa-py
- tests.config-nix-unit
