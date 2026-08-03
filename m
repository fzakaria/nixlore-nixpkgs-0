From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivy: 0.72.0 -> 0.73.0
Date: Mon, 03 Aug 2026 14:16:21 +0000
Message-ID: <548824.c5167540392@nixpkgs.nixlore.dev>
In-Reply-To: <548824@nixpkgs.nixlore.dev>
References: <548824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548824#issuecomment-5167540392
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548824`
Commit: [`e3a35f8602e1382cb26fa16720e436e4747d8720`](https://github.com/NixOS/nixpkgs/commit/e3a35f8602e1382cb26fa16720e436e4747d8720) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3a35f8602e1382cb26fa16720e436e4747d8720..pull/548824/head))
Merge: [`5f2fc2e31fb28bd41f7cc2ae12fbd089b740270e`](https://github.com/NixOS/nixpkgs/commit/5f2fc2e31fb28bd41f7cc2ae12fbd089b740270e)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/30820421699/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hwh86l47vg4h9ilgjw6sxn84yfpa1mpg-lazytrivy-1.4.1 \
  /nix/store/gpp8c0bh6642pf0pj4k1vnxsfg4y67fl-trivy-0.73.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1zmxx74yy7im7nk62az4kvbwv7y0hpc3-trivy-0.73.0 \
  /nix/store/52an7xrnv7npp8kw57b0a2lx48ymqyqp-lazytrivy-1.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/n4p9zkksrmg9r794rdlawkqndyzgk6bs-trivy-0.73.0 \
  /nix/store/rg1sx80q6n9p7apcl314z825pb797vcr-lazytrivy-1.4.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- lazytrivy
- trivy

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- lazytrivy
- trivy

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- lazytrivy
- trivy
