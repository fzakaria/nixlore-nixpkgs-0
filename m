From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-grafana: 0.16.0 -> 0.17.0
Date: Sun, 28 Jun 2026 12:08:48 +0000
Message-ID: <536255.c4826043237@nixpkgs.nixlore.dev>
In-Reply-To: <536255@nixpkgs.nixlore.dev>
References: <536255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536255#issuecomment-4826043237
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536255`
Commit: [`19bd60de3646c206ae8872650e0d0edd52555234`](https://github.com/NixOS/nixpkgs/commit/19bd60de3646c206ae8872650e0d0edd52555234) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19bd60de3646c206ae8872650e0d0edd52555234..pull/536255/head))
Merge: [`409a71c2ec90673da70278cdb46d70e144a77916`](https://github.com/NixOS/nixpkgs/commit/409a71c2ec90673da70278cdb46d70e144a77916)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28321331113/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bbpy8ma5lqgv1a5iik1xqmirf2p1g6c7-mcp-grafana-0.17.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f19syvl6djx5rk4f8bcnxz42pmjmfsyx-mcp-grafana-0.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/52vkvq1sgmb088kqqnrd4vaiwb8j4k27-mcp-grafana-0.17.0
```
---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mcp-grafana

---
### `x86_64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- mcp-grafana

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- mcp-grafana
