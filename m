From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg: 0.8.9 -> 0.9.0
Date: Mon, 15 Jun 2026 16:22:34 +0000
Message-ID: <532003.c4710010603@nixpkgs.nixlore.dev>
In-Reply-To: <532003@nixpkgs.nixlore.dev>
References: <532003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532003#issuecomment-4710010603
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 532003`
Commit: [`2e39fffc75b403f4016ed55564f128ebe3147808`](https://github.com/NixOS/nixpkgs/commit/2e39fffc75b403f4016ed55564f128ebe3147808) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e39fffc75b403f4016ed55564f128ebe3147808..pull/532003/head))
Merge: [`df489e49b826173ec2ce3eac7a0fa7470939e410`](https://github.com/NixOS/nixpkgs/commit/df489e49b826173ec2ce3eac7a0fa7470939e410)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27559716051/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/b1q6ql0cagz7nh97h6pgnlkq32y3ivdc-rmg-0.9.0 \
  /nix/store/11sg2rph76rrdyx04brc5rz2lmms5xnn-rmg-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vj6zyssw08zw8fx9xhbr15m52swhd4mp-rmg-0.9.0 \
  /nix/store/354kzs4mkbq94mybhdj7alyg1cjsapxl-rmg-0.9.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- rmg
- rmg-wayland

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- rmg
- rmg-wayland

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
