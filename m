From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workrave: 1.10.54 -> 1.11.1
Date: Thu, 13 Aug 2026 13:31:38 +0000
Message-ID: <550174.c5281101851@nixpkgs.nixlore.dev>
In-Reply-To: <550174@nixpkgs.nixlore.dev>
References: <550174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550174#issuecomment-5281101851
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550174`
Commit: [`76bb664215ed36a94fd7dbaf4889025eb5958034`](https://github.com/NixOS/nixpkgs/commit/76bb664215ed36a94fd7dbaf4889025eb5958034) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76bb664215ed36a94fd7dbaf4889025eb5958034..pull/550174/head))
Merge: [`96a3a63eac9e78eb9b2141ec184ed0abecf5bace`](https://github.com/NixOS/nixpkgs/commit/96a3a63eac9e78eb9b2141ec184ed0abecf5bace)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31704459717/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/g4s10npysqdgjsf109gym27n3143slip-workrave-1.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f5dmz41bnphvp5zi0mzlvc91ci78g0k4-workrave-1.11.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- workrave

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- workrave

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
