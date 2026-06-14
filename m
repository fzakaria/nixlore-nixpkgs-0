From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multica-cli: 0.3.16 -> 0.3.21
Date: Sun, 14 Jun 2026 13:24:30 +0000
Message-ID: <531623.c4701884745@nixpkgs.nixlore.dev>
In-Reply-To: <531623@nixpkgs.nixlore.dev>
References: <531623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531623#issuecomment-4701884745
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531623`
Commit: [`5e44f8373db4b9bbe7cca2ee8719f2228887abab`](https://github.com/NixOS/nixpkgs/commit/5e44f8373db4b9bbe7cca2ee8719f2228887abab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e44f8373db4b9bbe7cca2ee8719f2228887abab..pull/531623/head))
Merge: [`38b6fe4af605990276f4b8f89bfba36f055944ef`](https://github.com/NixOS/nixpkgs/commit/38b6fe4af605990276f4b8f89bfba36f055944ef)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27500080826/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ddbsfxckylqjcgdpzm78i2lw91k6pbf0-multica-cli-0.3.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/as3j609w7zprga5pl95acwfywr55w7qr-multica-cli-0.3.21
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- multica-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- multica-cli

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- multica-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- multica-cli
