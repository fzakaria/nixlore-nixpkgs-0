From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.3.2 -> 6.4.0
Date: Thu, 23 Oct 2025 17:36:21 +0000
Message-ID: <454972.c3438278106@nixpkgs.nixlore.dev>
In-Reply-To: <454972@nixpkgs.nixlore.dev>
References: <454972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454972#issuecomment-3438278106
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454972 -a chhoto-url.tests`
Commit: [`1a138cea6110535a00a8e3b55902edcb4d3601b4`](https://github.com/NixOS/nixpkgs/commit/1a138cea6110535a00a8e3b55902edcb4d3601b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a138cea6110535a00a8e3b55902edcb4d3601b4..pull/454972/head))
Merge: [`8defcb9b4ba04fe58e58bd163d65ac41fd15b998`](https://github.com/NixOS/nixpkgs/commit/8defcb9b4ba04fe58e58bd163d65ac41fd15b998)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18756513002

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454972-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9g33g6m3g92z95kfwglvnnx37zbrqd1n-chhoto-url-6.4.0 \
  /nix/store/85wd08bzy9dv2kqd3klr5dqc23g0kl26-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454972-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/np07raynl7sf6abfz752n8mdy059sw3r-chhoto-url-6.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454972-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p8lwxvv5zinb475rxn5y33psn9clkz9b-chhoto-url-6.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454972-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/crgs7l5cilqhd7jn3v0sb77h9q2hxmrc-chhoto-url-6.4.0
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
