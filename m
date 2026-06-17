From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wiim: 0.1.4 -> 0.1.5
Date: Wed, 17 Jun 2026 12:51:55 +0000
Message-ID: <532652.c4730356641@nixpkgs.nixlore.dev>
In-Reply-To: <532652@nixpkgs.nixlore.dev>
References: <532652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532652#issuecomment-4730356641
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532652`
Commit: [`8b3967c6567e684ce7c78cbe5b5da7cd58c38776`](https://github.com/NixOS/nixpkgs/commit/8b3967c6567e684ce7c78cbe5b5da7cd58c38776) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b3967c6567e684ce7c78cbe5b5da7cd58c38776..pull/532652/head))
Merge: [`e08e01131a08e73f49e875cebd75862f086c07ee`](https://github.com/NixOS/nixpkgs/commit/e08e01131a08e73f49e875cebd75862f086c07ee)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27689871492/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8i1iwwf5y9ddg2ip1hbgkjp5661wkqmk-python3.13-wiim-0.1.5 \
  /nix/store/j03ipr60d2i3y3r82g52d5iv4gc1vn6p-homeassistant-test-wiim-2026.6.3 \
  /nix/store/nnafzxrf1kz5br2k31al6vhgv7256w9b-python3.13-wiim-0.1.5-dist \
  /nix/store/p80g4qlylphfcarz95bjprhpj1x66xy9-python3.14-wiim-0.1.5 \
  /nix/store/51337sybbgzyrl6ab7xmy2qrqvfj9p3k-python3.14-wiim-0.1.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y87ayrgb87ddnprrwaxwfqddbd9vd3y9-homeassistant-test-wiim-2026.6.3 \
  /nix/store/gr30rgs7r5mp0kp58yr07q13p1mv28lb-python3.14-wiim-0.1.5-dist \
  /nix/store/5dlym95hph4r05qb9z040wg9j9q5b546-python3.14-wiim-0.1.5 \
  /nix/store/vp4llw76jcrb746q8gnllzrlphx0hi78-python3.13-wiim-0.1.5 \
  /nix/store/9hn9yyx9ggjphdkggacfc99gpbzwlj0p-python3.13-wiim-0.1.5-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/m8ww39z4apm8sp39ym43jjrswmyg9x68-python3.13-wiim-0.1.5-dist \
  /nix/store/zm2hy5ys9jyq8gybdiql20504cs1blaw-python3.13-wiim-0.1.5 \
  /nix/store/76jqxarym8pfm9nbci3pw44m4p0mcnqv-python3.14-wiim-0.1.5 \
  /nix/store/li4iix7ps9cphdg59rvcpqb1fimw1z9f-python3.14-wiim-0.1.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fc7gp4cclxprnf5b6wsl9qwr6m4m1f4c-python3.13-wiim-0.1.5 \
  /nix/store/m798yi0cr9yr310l603wvnrw0c59vkg7-python3.13-wiim-0.1.5-dist \
  /nix/store/kinvyzsfq2sw7v4w516hw3r9qav75crz-python3.14-wiim-0.1.5 \
  /nix/store/qsik9qm24519p4x854n0lfar0bs1wyix-python3.14-wiim-0.1.5-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.wiim
- python314Packages.wiim
- tests.home-assistant-components.wiim

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.wiim
- python314Packages.wiim
- tests.home-assistant-components.wiim

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.wiim
- python314Packages.wiim

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.wiim
- python314Packages.wiim
