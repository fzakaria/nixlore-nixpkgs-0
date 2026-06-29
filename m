From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] pgrok: 1.5.0 -> 1.7.0, use pnpm 11
Date: Mon, 29 Jun 2026 11:20:07 +0000
Message-ID: <536615.c4831887638@nixpkgs.nixlore.dev>
In-Reply-To: <536615@nixpkgs.nixlore.dev>
References: <536615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536615#issuecomment-4831887638
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536615`
Commit: [`fae3e931b58bb907e9cb57113b09656e5cfb1b7c`](https://github.com/NixOS/nixpkgs/commit/fae3e931b58bb907e9cb57113b09656e5cfb1b7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fae3e931b58bb907e9cb57113b09656e5cfb1b7c..pull/536615/head))
Merge: [`64833f9b84b2313505f21fcbbe47dc647be6786c`](https://github.com/NixOS/nixpkgs/commit/64833f9b84b2313505f21fcbbe47dc647be6786c)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28367953536/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yk3sxc2zfmzd14p3iawr0p1skkxjn0x6-pgrok-1.7.0-server \
  /nix/store/h75p6vg33b2szqa1a4xb7v6h2rm4p042-pgrok-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/50w6zm92jcwc7syhrwb9wfg7hnx7j745-pgrok-1.7.0-server \
  /nix/store/4hjn5lrknkrydmhhg246z4f32vqdwckc-pgrok-1.7.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pgrok

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pgrok

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- pgrok

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- pgrok
