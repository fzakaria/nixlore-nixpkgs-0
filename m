From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wipeout-rewrite: 0-unstable-2026-06-02 -> 0-unstable-2026-08-09
Date: Sun, 14 Jun 2026 10:30:16 +0000
Message-ID: <531556.c4701468547@nixpkgs.nixlore.dev>
In-Reply-To: <531556@nixpkgs.nixlore.dev>
References: <531556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531556#issuecomment-4701468547
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531556`
Commit: [`2bf9721cf8662f11e2105ccfcd78cbaee1acad32`](https://github.com/NixOS/nixpkgs/commit/2bf9721cf8662f11e2105ccfcd78cbaee1acad32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2bf9721cf8662f11e2105ccfcd78cbaee1acad32..pull/531556/head))
Merge: [`890d58a66f094c7301c7a3f6ec6dba82bcc5672d`](https://github.com/NixOS/nixpkgs/commit/890d58a66f094c7301c7a3f6ec6dba82bcc5672d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27495813206/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/51kkcw30kjmixd4zg7lz56jr9pdlb8d7-wipeout-rewrite-0-unstable-2026-06-13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5lal6qd5r56lb9wxi15x2ffy0bvnkz7r-wipeout-rewrite-0-unstable-2026-06-13
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/78sf6r6hzzd2km2dc19f6y8alsv9ic2i-wipeout-rewrite-0-unstable-2026-06-13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yvcfl0q7f3xiz61d4m8bw2q04xkfavrr-wipeout-rewrite-0-unstable-2026-06-13
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- wipeout-rewrite

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- wipeout-rewrite

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- wipeout-rewrite

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- wipeout-rewrite
