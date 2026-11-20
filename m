From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: patch CVE-2026-130156 and GHSA-cf4p-fcvr-78pp
Date: Fri, 20 Nov 2026 10:46:53 +0000
Message-ID: <590743.c7037570508@nixpkgs.nixlore.dev>
In-Reply-To: <590743@nixpkgs.nixlore.dev>
References: <590743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590743#issuecomment-7037570508
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 590743`
Commit: [`d1b7ff99a57554cad9e792ca8ffc764a1c29ad0d`](https://github.com/NixOS/nixpkgs/commit/d1b7ff99a57554cad9e792ca8ffc764a1c29ad0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1b7ff99a57554cad9e792ca8ffc764a1c29ad0d..pull/590743/head))
Merge: [`674a95cc2759a309ba5a4800a8c13442dbee1312`](https://github.com/NixOS/nixpkgs/commit/674a95cc2759a309ba5a4800a8c13442dbee1312)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/44721018813/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/q3dpcplni3lmfhk93ds6gy871ab4yrvn-bazarr-1.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/63cdbazp1aq04zwxnh50bvh8qhdh7mys-bazarr-1.6.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- bazarr

---
### `aarch64-linux`
:x: 1 package failed to build:

- bazarr

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- bazarr
