From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: 4.4 -> 4.5
Date: Sun, 08 Nov 2026 22:51:07 +0000
Message-ID: <585135.c6728263059@nixpkgs.nixlore.dev>
In-Reply-To: <585135@nixpkgs.nixlore.dev>
References: <585135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585135#issuecomment-6728263059
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 585135 --tests`
Commit: [`6438d0058bdf4e270b02008bd81fe2435b241683`](https://github.com/NixOS/nixpkgs/commit/6438d0058bdf4e270b02008bd81fe2435b241683) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6438d0058bdf4e270b02008bd81fe2435b241683..pull/585135/head))
Merge: [`da78e4c9716977e9a6e5c7b40f1096e0558b50ad`](https://github.com/NixOS/nixpkgs/commit/da78e4c9716977e9a6e5c7b40f1096e0558b50ad)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42531907826/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/6wpf1nak93p04ycylfbk26hvg4qdanwk-winbox-4.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/pqjngn5nn8iv6q5yi1dph7iswjgr61xl-winbox-4.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- winbox (winbox4)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- winbox (winbox4)
