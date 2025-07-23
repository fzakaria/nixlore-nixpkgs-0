From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-httpbin: init at 2.18.3, nixos/go-httpbin: init module
Date: Wed, 23 Jul 2025 14:25:54 +0000
Message-ID: <427717.c3108889745@nixpkgs.nixlore.dev>
In-Reply-To: <427717@nixpkgs.nixlore.dev>
References: <427717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427717#issuecomment-3108889745
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427717`
Commit: [`e1b8c6c49379913cf22cbcabd9a0d0dade2cfa03`](https://github.com/NixOS/nixpkgs/commit/e1b8c6c49379913cf22cbcabd9a0d0dade2cfa03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1b8c6c49379913cf22cbcabd9a0d0dade2cfa03..pull/427717/head))
Merge: [`d557199340869afacdf2af1307bf7c9bd68348da`](https://github.com/NixOS/nixpkgs/commit/d557199340869afacdf2af1307bf7c9bd68348da)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16473267421

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427717-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6l73yygaj7lla4q57i8x7i62yvgkq0b3-go-httpbin-2.18.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427717-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wfmsrqsjiqzxc4ypw69frpys1p4q3izy-go-httpbin-2.18.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427717-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g0fb42nv1dhhs0dzv3rw1qn5gdczg9pd-go-httpbin-2.18.3
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- go-httpbin

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- go-httpbin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-httpbin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-httpbin
