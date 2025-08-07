From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.2.11 -> 6.2.12
Date: Thu, 07 Aug 2025 11:08:38 +0000
Message-ID: <431716.c3163618047@nixpkgs.nixlore.dev>
In-Reply-To: <431716@nixpkgs.nixlore.dev>
References: <431716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431716#issuecomment-3163618047
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431716`
Commit: [`1f70705173ff2cbf5178bddc8715234edf3233fd`](https://github.com/NixOS/nixpkgs/commit/1f70705173ff2cbf5178bddc8715234edf3233fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f70705173ff2cbf5178bddc8715234edf3233fd..pull/431716/head))
Merge: [`3b83f4f0ba234b500bc687869e1a03e4b451c0bb`](https://github.com/NixOS/nixpkgs/commit/3b83f4f0ba234b500bc687869e1a03e4b451c0bb)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16802529585

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431716-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y85hyi4dirf5ca8r1f2jpzz2vsnqwx3w-chhoto-url-6.2.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431716-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sy3bcap5bxqa1xkwcjh207hg9djp9m3j-chhoto-url-6.2.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431716-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v0hlsb9a9a281120dhbf1mcsl6gklk6r-chhoto-url-6.2.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url
