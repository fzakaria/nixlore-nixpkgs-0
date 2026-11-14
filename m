From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lianad: fix build with system sqlite
Date: Sat, 14 Nov 2026 14:29:17 +0000
Message-ID: <588161.c6878822409@nixpkgs.nixlore.dev>
In-Reply-To: <588161@nixpkgs.nixlore.dev>
References: <588161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588161#issuecomment-6878822409
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 588161 --tests`
Commit: [`a322eed05592e206addf20ef7678d6a7d693630d`](https://github.com/NixOS/nixpkgs/commit/a322eed05592e206addf20ef7678d6a7d693630d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a322eed05592e206addf20ef7678d6a7d693630d..pull/588161/head))
Merge: [`5be1d874fb1467096a4baecb4b0716bea0cedead`](https://github.com/NixOS/nixpkgs/commit/5be1d874fb1467096a4baecb4b0716bea0cedead)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43604786651/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/50mnbqnw8s16wkxhgqp28wddkm6dchjz-lianad-16.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- lianad

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
