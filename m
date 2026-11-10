From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttl: fix build with system aws-lc
Date: Tue, 10 Nov 2026 15:15:09 +0000
Message-ID: <586167.c6771107779@nixpkgs.nixlore.dev>
In-Reply-To: <586167@nixpkgs.nixlore.dev>
References: <586167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586167#issuecomment-6771107779
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 586167`
Commit: [`182057d0c7c1f51478f77287641db0aa1a22574f`](https://github.com/NixOS/nixpkgs/commit/182057d0c7c1f51478f77287641db0aa1a22574f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/182057d0c7c1f51478f77287641db0aa1a22574f..pull/586167/head))
Merge: [`47b7ef4ab27eb2bfeb7642da9a51b9f4a1e71be3`](https://github.com/NixOS/nixpkgs/commit/47b7ef4ab27eb2bfeb7642da9a51b9f4a1e71be3)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42840073154/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/58lq8p4pc7qjx433alwy2gj9vznm7cz4-ttl-0.24.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/x5pv5795mjbqq7vxdm70pjw70kymdzlq-ttl-0.24.1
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
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- ttl
