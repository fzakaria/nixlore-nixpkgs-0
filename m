From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phrase-cli: 2.64.0 -> 2.65.0
Date: Tue, 16 Jun 2026 15:23:16 +0000
Message-ID: <532335.c4720416153@nixpkgs.nixlore.dev>
In-Reply-To: <532335@nixpkgs.nixlore.dev>
References: <532335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532335#issuecomment-4720416153
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532335`
Commit: [`ffae09286f3cbb1a9082935a3d01fe8814a8f4da`](https://github.com/NixOS/nixpkgs/commit/ffae09286f3cbb1a9082935a3d01fe8814a8f4da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffae09286f3cbb1a9082935a3d01fe8814a8f4da..pull/532335/head))
Merge: [`99497e56b03480527c3d2be63b11ff3456c5bfa8`](https://github.com/NixOS/nixpkgs/commit/99497e56b03480527c3d2be63b11ff3456c5bfa8)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27627945096/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/c5wka90nzx5jj4yl3n38kdlnbf86sl47-phrase-cli-2.65.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3b6cvyxcw63h8fqzqhzm546r1dn26f05-phrase-cli-2.65.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- phrase-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- phrase-cli

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- phrase-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- phrase-cli
