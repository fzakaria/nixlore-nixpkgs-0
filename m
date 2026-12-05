From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragenix: 2025.03.09 -> 2026.12.03
Date: Sat, 05 Dec 2026 13:52:29 +0000
Message-ID: <597205.c7439104585@nixpkgs.nixlore.dev>
In-Reply-To: <597205@nixpkgs.nixlore.dev>
References: <597205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597205#issuecomment-7439104585
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597205 --tests`
Commit: [`f6fc5416d15abdbfb893370e065db8846df22b2a`](https://github.com/NixOS/nixpkgs/commit/f6fc5416d15abdbfb893370e065db8846df22b2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6fc5416d15abdbfb893370e065db8846df22b2a..pull/597205/head))
Merge: [`e4449eedfe55d4366161306fa1cc940e7440e8cd`](https://github.com/NixOS/nixpkgs/commit/e4449eedfe55d4366161306fa1cc940e7440e8cd)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47526648050/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/9k9f46cgh60483s860wybxrrkiygrhp7-ragenix-2026.12.03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/f9lgsfr0pxb6cwn7j14v3xzdg5ipw3lk-ragenix-2026.12.03
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/lcraappfj305lnq6p0vzcd53dvq2ag8n-ragenix-2026.12.03
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ragenix

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ragenix

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ragenix
