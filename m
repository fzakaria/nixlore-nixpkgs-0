From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit_3_15: init at 3.15.0
Date: Tue, 17 Nov 2026 20:28:59 +0000
Message-ID: <587999.c6960086667@nixpkgs.nixlore.dev>
In-Reply-To: <587999@nixpkgs.nixlore.dev>
References: <587999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587999#issuecomment-6960086667
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 587999`
Commit: [`05b7a78a936ab837464540752f26de5219354689`](https://github.com/NixOS/nixpkgs/commit/05b7a78a936ab837464540752f26de5219354689) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05b7a78a936ab837464540752f26de5219354689..pull/587999/head))
Merge: [`6a37c76ba69287d3deb4bda304ec1e3f8f34d6f8`](https://github.com/NixOS/nixpkgs/commit/6a37c76ba69287d3deb4bda304ec1e3f8f34d6f8)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/44168845744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/j8szx3m3av1af3b1pi9hggy4w2jx482s-gerrit-3.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/p2y6k4gnn5zm685flphj74724x5sv0vk-gerrit-3.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/95iaaviplxr0nx1v728fd3f96igb0fpx-gerrit-3.15.0
```
---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- gerrit (gerrit_3_15)

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- gerrit (gerrit_3_15)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- gerrit (gerrit_3_15)
