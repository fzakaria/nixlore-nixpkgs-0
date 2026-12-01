From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttl: 0.24.1 -> 0.26.0
Date: Tue, 01 Dec 2026 21:47:55 +0000
Message-ID: <596251.c7326796575@nixpkgs.nixlore.dev>
In-Reply-To: <596251@nixpkgs.nixlore.dev>
References: <596251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596251#issuecomment-7326796575
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596251`
Commit: [`3ec8220a97be135ca6b94ffb698bd8e6d8998f31`](https://github.com/NixOS/nixpkgs/commit/3ec8220a97be135ca6b94ffb698bd8e6d8998f31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ec8220a97be135ca6b94ffb698bd8e6d8998f31..pull/596251/head))
Merge: [`6b8c42442ee53ac8448921dbbce790f27f64af15`](https://github.com/NixOS/nixpkgs/commit/6b8c42442ee53ac8448921dbbce790f27f64af15)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/46749789248/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/998wg8vy383r2g44n1pp8kkqhq7gv5m0-ttl-0.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/dfrw3yklwd25b6b5nm5xkxxg2f9xk8a2-ttl-0.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/p6kycyl2lyalicvaga97xp3ssrd7sh3c-ttl-0.26.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ttl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ttl

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- ttl
