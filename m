From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerva: 1.19.1 -> 1.21.0
Date: Sat, 20 Jun 2026 16:31:26 +0000
Message-ID: <533636.c4759029686@nixpkgs.nixlore.dev>
In-Reply-To: <533636@nixpkgs.nixlore.dev>
References: <533636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533636#issuecomment-4759029686
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533636`
Commit: [`15124f1bb67ac23d490ad79266122a299cc40ff7`](https://github.com/NixOS/nixpkgs/commit/15124f1bb67ac23d490ad79266122a299cc40ff7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15124f1bb67ac23d490ad79266122a299cc40ff7..pull/533636/head))
Merge: [`4d7a64d75aba4c91e9134e10095e84e7c7b0aa0d`](https://github.com/NixOS/nixpkgs/commit/4d7a64d75aba4c91e9134e10095e84e7c7b0aa0d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27876724016/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/57p9g239d33xi5krjj1bp758c62j0sfc-nerva-1.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rlp614yayzmd89gpmr06ks699b9r231n-nerva-1.21.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kwypl85ikxjy3wd763rr1xsvqdl801c5-nerva-1.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/x8lb3h3c2ngs5hvn18sw3z1cddqzc183-nerva-1.21.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nerva

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- nerva

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- nerva

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- nerva
