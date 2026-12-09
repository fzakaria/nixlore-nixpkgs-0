From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Wed, 09 Dec 2026 06:23:38 +0000
Message-ID: <598551.c7542433623@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#issuecomment-7542433623
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209062338.8m4Wg-zCLJBZI7NcbvFuW0q31L2vKbH4mEElgiGldAQ@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 598551`
Commit: [`bc4b9d1c687a89ecc70a4d12f6490b531b41aa6a`](https://github.com/NixOS/nixpkgs/commit/bc4b9d1c687a89ecc70a4d12f6490b531b41aa6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc4b9d1c687a89ecc70a4d12f6490b531b41aa6a..pull/598551/head))
Merge: [`e6eee77ea17b7e9fbda80ea2f1777e8eb4b54d40`](https://github.com/NixOS/nixpkgs/commit/e6eee77ea17b7e9fbda80ea2f1777e8eb4b54d40)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/47771135611/attempts/4

---
### `x86_64-linux`
:x: 1 package failed to build:

- uradvd
:white_check_mark: 5 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- styluslabs-write
- trailbase
- vkd3d-proton

---
### `aarch64-linux`
:x: 1 package failed to build:

- uradvd
:white_check_mark: 4 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- styluslabs-write
- trailbase

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- trailbase
