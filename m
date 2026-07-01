From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pretix: 2026.5.3 -> 2026.6.0
Date: Wed, 01 Jul 2026 23:30:48 +0000
Message-ID: <537617.c4860856240@nixpkgs.nixlore.dev>
In-Reply-To: <537617@nixpkgs.nixlore.dev>
References: <537617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537617#issuecomment-4860856240
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537617`
Commit: [`be7ff532045690baa3514aa2779ce05750ed7113`](https://github.com/NixOS/nixpkgs/commit/be7ff532045690baa3514aa2779ce05750ed7113) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be7ff532045690baa3514aa2779ce05750ed7113..pull/537617/head))
Merge: [`82b926d0772126de36516a9b721c28431f8119ad`](https://github.com/NixOS/nixpkgs/commit/82b926d0772126de36516a9b721c28431f8119ad)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28554228827/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/39ca0dbjid0rx96mad0pnrynp4swqs5n-pretix-2026.6.0 \
  /nix/store/7fsjv7flgms1hfcgzp8si1s9122bpyc5-pretix-2026.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/05lm76dil5cfi1gah3116ijmayqrw2ja-pretix-2026.6.0-dist \
  /nix/store/xrxfjjmfb5xq0nr0vp6brzbzppqgfcm9-pretix-2026.6.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pretix

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pretix

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
