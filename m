From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zilf: 1.8 -> 1.10
Date: Sun, 15 Nov 2026 12:00:08 +0000
Message-ID: <588553.c6893983850@nixpkgs.nixlore.dev>
In-Reply-To: <588553@nixpkgs.nixlore.dev>
References: <588553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588553#issuecomment-6893983850
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 588553`
Commit: [`27c1b104373808cfcdaaa304686fa53cc4eec8fe`](https://github.com/NixOS/nixpkgs/commit/27c1b104373808cfcdaaa304686fa53cc4eec8fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27c1b104373808cfcdaaa304686fa53cc4eec8fe..pull/588553/head))
Merge: [`f37f1c347e62f0a7638c1b8d9eeeb4b204744586`](https://github.com/NixOS/nixpkgs/commit/f37f1c347e62f0a7638c1b8d9eeeb4b204744586)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43711299002/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/yx8hmpn4cm98qq9nsjb08did8lf7klkd-zilf-1.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/2lphx0q77y3963f4ya3liq1piahg5jbi-zilf-1.10
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- zilf

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zilf

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
