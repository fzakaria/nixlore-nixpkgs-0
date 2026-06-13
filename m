From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy-server: 0.19.18 -> 0.19.19
Date: Sat, 13 Jun 2026 17:23:07 +0000
Message-ID: <531402.c4699242360@nixpkgs.nixlore.dev>
In-Reply-To: <531402@nixpkgs.nixlore.dev>
References: <531402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531402#issuecomment-4699242360
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531402`
Commit: [`ac0ed2b6369639196984701897f113cc20c811b5`](https://github.com/NixOS/nixpkgs/commit/ac0ed2b6369639196984701897f113cc20c811b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac0ed2b6369639196984701897f113cc20c811b5..pull/531402/head))
Merge: [`7346840e010c1e88684feee62274c4fd6f1f90b3`](https://github.com/NixOS/nixpkgs/commit/7346840e010c1e88684feee62274c4fd6f1f90b3)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27472610197/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2kmkk6lyb9zq2ah92fpigwmz688a11z7-lemmy-ui-0.19.19 \
  /nix/store/g24gmz42556akvsr1d4l0j2c7p6czpzl-lemmy-server-0.19.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6j8v6y7b9bsmpci3bdkda14hx38mnapq-lemmy-ui-0.19.19 \
  /nix/store/z84ciychs29zzk3aq0hk2jiwvzb2x0zb-lemmy-server-0.19.19
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dwaqhqwaywlg0y7294rrc9ca2c0jzr99-lemmy-ui-0.19.19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/g9pm0210qrk32j5sry3dizr2512vabq2-lemmy-ui-0.19.19
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- lemmy-server
- lemmy-ui

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- lemmy-server
- lemmy-ui

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- lemmy-server
:white_check_mark: 1 package built:

- lemmy-ui

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- lemmy-server
:white_check_mark: 1 package built:

- lemmy-ui
