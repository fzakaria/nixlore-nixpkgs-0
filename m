From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundsource: 6.1.1 -> 6.2.0
Date: Thu, 12 Nov 2026 21:14:06 +0000
Message-ID: <579773.c6836116689@nixpkgs.nixlore.dev>
In-Reply-To: <579773@nixpkgs.nixlore.dev>
References: <579773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579773#issuecomment-6836116689
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 579773 --tests`
Commit: [`47b52bf6de5606caca64dd1a3bbd935eea9a27a2`](https://github.com/NixOS/nixpkgs/commit/47b52bf6de5606caca64dd1a3bbd935eea9a27a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47b52bf6de5606caca64dd1a3bbd935eea9a27a2..pull/579773/head))
Merge: [`ab5867f3da713009f4bb6ac4844254e57ad9d2e7`](https://github.com/NixOS/nixpkgs/commit/ab5867f3da713009f4bb6ac4844254e57ad9d2e7)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43306963228/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/b5hjy6i0395fnjsqfdkl04w69h290jqi-soundsource-6.2.0
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- soundsource
