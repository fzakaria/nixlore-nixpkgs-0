From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: unpin nodejs_22
Date: Fri, 20 Nov 2026 11:02:28 +0000
Message-ID: <590715.c7037873768@nixpkgs.nixlore.dev>
In-Reply-To: <590715@nixpkgs.nixlore.dev>
References: <590715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590715#issuecomment-7037873768
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 590715`
Commit: [`1d2d26609fde3099042cd71617efa88088216d40`](https://github.com/NixOS/nixpkgs/commit/1d2d26609fde3099042cd71617efa88088216d40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d2d26609fde3099042cd71617efa88088216d40..pull/590715/head))
Merge: [`70fec2b1743d56e3e8a1522431f7c8c4523d60a4`](https://github.com/NixOS/nixpkgs/commit/70fec2b1743d56e3e8a1522431f7c8c4523d60a4)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/44721333410/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/5v0x712s0cqml6bxv33k6y8bg45mh8a5-meshcentral-1.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/vzym5yylybbjdy8cw7drhb1dvdxc71vi-meshcentral-1.3.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- meshcentral

---
### `aarch64-linux`
:x: 1 package failed to build:

- meshcentral

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- meshcentral
