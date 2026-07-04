From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwrite-mcp: fix mkdir to nix store #538295
Date: Sat, 04 Jul 2026 07:12:02 +0000
Message-ID: <538297.c4881097526@nixpkgs.nixlore.dev>
In-Reply-To: <538297@nixpkgs.nixlore.dev>
References: <538297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538297#issuecomment-4881097526
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538297`
Commit: [`f57e1ef6c7d91cdadc20b1aad26c438dc3bbb189`](https://github.com/NixOS/nixpkgs/commit/f57e1ef6c7d91cdadc20b1aad26c438dc3bbb189) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f57e1ef6c7d91cdadc20b1aad26c438dc3bbb189..pull/538297/head))
Merge: [`2b2d8137618dfcd622bd88ba033f1cd4a954b4bc`](https://github.com/NixOS/nixpkgs/commit/2b2d8137618dfcd622bd88ba033f1cd4a954b4bc)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28698668666/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/77hprzr8d1ylcfksysd62h4mhl1q0129-playwright-mcp-0.0.76
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5llfvjlh68iy6nv059z5wrb5r34rjghx-playwright-mcp-0.0.76
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pvfljwm95ypy61xiqg8jx3367gzf5laf-playwright-mcp-0.0.76
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- playwright-mcp

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- playwright-mcp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- playwright-mcp
