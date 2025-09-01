From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.3.0 -> 6.3.1
Date: Mon, 01 Sep 2025 22:34:58 +0000
Message-ID: <439356.c3243337496@nixpkgs.nixlore.dev>
In-Reply-To: <439356@nixpkgs.nixlore.dev>
References: <439356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439356#issuecomment-3243337496
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439356 -a chhoto-url.tests`
Commit: [`8531d35134595642273346a2860d28c0ab3192a5`](https://github.com/NixOS/nixpkgs/commit/8531d35134595642273346a2860d28c0ab3192a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8531d35134595642273346a2860d28c0ab3192a5..pull/439356/head))
Merge: [`8aeb063c121dad2c06aaa53bc75636ef858502db`](https://github.com/NixOS/nixpkgs/commit/8aeb063c121dad2c06aaa53bc75636ef858502db)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17388126923

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439356-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/02h08clsf9xqbngayqb8aychfy1w0s4y-chhoto-url-6.3.1 \
  /nix/store/iwvk2a4s7l3nmsdwxxx38ciydjaj9yn0-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439356-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/csrlpll8m0qa1f9l50il21g3gsywi4li-chhoto-url-6.3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439356-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hpr5ij6s0kw2prpl6f7x9ccy206s7wkm-chhoto-url-6.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439356-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0fhfwpkxqazbp0rd0ahq634pl9pgnzzc-chhoto-url-6.3.1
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
