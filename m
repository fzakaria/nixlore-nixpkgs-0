From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocrypt{,-ng}: fix build on darwin
Date: Sun, 12 Jul 2026 05:09:28 +0000
Message-ID: <540852.c4950045429@nixpkgs.nixlore.dev>
In-Reply-To: <540852@nixpkgs.nixlore.dev>
References: <540852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540852#issuecomment-4950045429
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540852`
Commit: [`53bd18aca0a74eae9553c36ecccb84211d75a206`](https://github.com/NixOS/nixpkgs/commit/53bd18aca0a74eae9553c36ecccb84211d75a206) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53bd18aca0a74eae9553c36ecccb84211d75a206..pull/540852/head))
Merge: [`a1906e66ff167c848ed2a8f4a575a7f7baa73be0`](https://github.com/NixOS/nixpkgs/commit/a1906e66ff167c848ed2a8f4a575a7f7baa73be0)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/29180372422/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/z0am0badz1rrqk2zc7mx5c1ra6m3ws1h-picocrypt-ng-2.18 \
  /nix/store/63v9057y35shk915ad457nfb2ymahbab-picocrypt-1.49
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- picocrypt
- picocrypt-ng
