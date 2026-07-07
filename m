From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin: dev-2026-05 -> dev-2026-07, ols: remove haiku support for dev-2026-05
Date: Tue, 07 Jul 2026 14:08:37 +0000
Message-ID: <531578.c4904716374@nixpkgs.nixlore.dev>
In-Reply-To: <531578@nixpkgs.nixlore.dev>
References: <531578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531578#issuecomment-4904716374
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 531578`
Commit: [`93d0f36ba0eec7fd6e15edf95349c76248a8f1a8`](https://github.com/NixOS/nixpkgs/commit/93d0f36ba0eec7fd6e15edf95349c76248a8f1a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93d0f36ba0eec7fd6e15edf95349c76248a8f1a8..pull/531578/head))
Merge: [`8feabefcaefb5a1e2ff7b19dcbbb598785a3a3c1`](https://github.com/NixOS/nixpkgs/commit/8feabefcaefb5a1e2ff7b19dcbbb598785a3a3c1)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28871957666/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hq3zrma6gnzkrdl3lbx58kw7vv82qzs4-ols-dev-2026-05 \
  /nix/store/rshbqdbyzmsglxxfnhx5ksi0h1y2wqph-odin-dev-2026-07
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wn1dka9n22d2n541kzk7xy7picalpsas-odin-dev-2026-07 \
  /nix/store/xw34svs08gx2yhs0yn3v3jmy0wszhml5-ols-dev-2026-05
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- odin
- ols

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- odin
- ols

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages still failing to build (also failed on master):

- odin
- ols
