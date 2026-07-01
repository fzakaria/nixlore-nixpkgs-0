From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchtastic: 0.10.10 -> 0.10.11
Date: Wed, 01 Jul 2026 12:43:16 +0000
Message-ID: <537375.c4854959874@nixpkgs.nixlore.dev>
In-Reply-To: <537375@nixpkgs.nixlore.dev>
References: <537375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537375#issuecomment-4854959874
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537375`
Commit: [`ebf6b493d68f492ce7805ba818bc7dd6e9fff443`](https://github.com/NixOS/nixpkgs/commit/ebf6b493d68f492ce7805ba818bc7dd6e9fff443) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebf6b493d68f492ce7805ba818bc7dd6e9fff443..pull/537375/head))
Merge: [`5d3f025714e3a71b6f6af922de3210fe05d81993`](https://github.com/NixOS/nixpkgs/commit/5d3f025714e3a71b6f6af922de3210fe05d81993)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28517764175/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/01rnwscidpx64bcpdm9adps35bqhifck-fetchtastic-0.10.11 \
  /nix/store/wh2cbazj19baxcgp41b7g1p4rr2cja1s-fetchtastic-0.10.11-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qncn11hmf9rhzyq1ibn0h3n32jjwgh36-fetchtastic-0.10.11-dist \
  /nix/store/gv74lsipfwmnf5dmh0cvmra7q9kgjyrw-fetchtastic-0.10.11
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7cic31280q5zrbfqgyc2xr40z2bqm25k-fetchtastic-0.10.11 \
  /nix/store/3krc9f0jadfnslaxzwz7m8nal6bbnygr-fetchtastic-0.10.11-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/l6z5a4rid44bw8wxd41swx1zaacz6cc4-fetchtastic-0.10.11-dist \
  /nix/store/9jmwyfywb9bksrw9wyijyx876ddwr3m1-fetchtastic-0.10.11
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fetchtastic

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fetchtastic

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- fetchtastic

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- fetchtastic
