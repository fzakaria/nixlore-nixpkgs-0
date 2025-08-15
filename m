From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.2.12 -> 6.2.13
Date: Fri, 15 Aug 2025 07:46:09 +0000
Message-ID: <433917.c3190865561@nixpkgs.nixlore.dev>
In-Reply-To: <433917@nixpkgs.nixlore.dev>
References: <433917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433917#issuecomment-3190865561
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433917 -a chhoto-url.tests`
Commit: [`aaed380fca00212c0d9958d6b5d7ac6fb8d9c803`](https://github.com/NixOS/nixpkgs/commit/aaed380fca00212c0d9958d6b5d7ac6fb8d9c803) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aaed380fca00212c0d9958d6b5d7ac6fb8d9c803..pull/433917/head))
Merge: [`4d2df78a26f273eac05422e5d2995aa6a70d50cb`](https://github.com/NixOS/nixpkgs/commit/4d2df78a26f273eac05422e5d2995aa6a70d50cb)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16985377256

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433917-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vn5w0vy38hxvlvyksx6hd9i60d11b04r-chhoto-url-6.2.13 \
  /nix/store/1rq4q8qmx774kfi12wa2wwimfm6c2vdm-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433917-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d62zyja86sm0imaadgc7b2i8z55ifjpn-chhoto-url-6.2.13
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433917-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c6gvx79krf0lwf8d2hh1ifanaw1b3pac-chhoto-url-6.2.13
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
