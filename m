From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-smarttub: 0.0.47 -> 0.0.48
Date: Sat, 27 Jun 2026 06:28:49 +0000
Message-ID: <535919.c4815639861@nixpkgs.nixlore.dev>
In-Reply-To: <535919@nixpkgs.nixlore.dev>
References: <535919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535919#issuecomment-4815639861
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535919`
Commit: [`6ba6b67a9c491b82ab4d9468e36840b9163270d3`](https://github.com/NixOS/nixpkgs/commit/6ba6b67a9c491b82ab4d9468e36840b9163270d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ba6b67a9c491b82ab4d9468e36840b9163270d3..pull/535919/head))
Merge: [`8f2bee6cb0190db168e6fd292e8f88ab2ab04446`](https://github.com/NixOS/nixpkgs/commit/8f2bee6cb0190db168e6fd292e8f88ab2ab04446)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28281103581/attempts/1

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dxq990yvhn24wq0p10fxm98cxbm2n9n5-python3.13-python-smarttub-0.0.48-dist \
  /nix/store/jpwrmcn0xcpy8fc204inf5bsqmzlzri5-python3.14-python-smarttub-0.0.48 \
  /nix/store/qgyg0psr1zcnssqp5gziqn8npbzw9753-python3.13-python-smarttub-0.0.48 \
  /nix/store/10yynj8kix45prmqzdaqzhx28dxg54hl-python3.14-python-smarttub-0.0.48-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/x6fbkvad521y0rac9ng6pr8dz9izjp44-python3.14-python-smarttub-0.0.48 \
  /nix/store/lmr8ygpbpizgvb8waf32dck5z2wzfqjs-python3.14-python-smarttub-0.0.48-dist \
  /nix/store/ig9xprbpxny1li8dc0whpg21c8jc0703-python3.13-python-smarttub-0.0.48 \
  /nix/store/2wclx8fbjnnxazim7nsxnc40xzjcmypa-python3.13-python-smarttub-0.0.48-dist
```
---
### `x86_64-darwin` (sandbox = false)
:white_check_mark: 2 packages built:

- python313Packages.python-smarttub
- python314Packages.python-smarttub

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 2 packages built:

- python313Packages.python-smarttub
- python314Packages.python-smarttub
