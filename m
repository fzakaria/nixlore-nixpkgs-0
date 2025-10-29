From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.4.1 -> 6.5.0
Date: Wed, 29 Oct 2025 17:43:00 +0000
Message-ID: <456741.c3462842989@nixpkgs.nixlore.dev>
In-Reply-To: <456741@nixpkgs.nixlore.dev>
References: <456741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456741#issuecomment-3462842989
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456741 -a chhoto-url.tests`
Commit: [`f7ddd33f3142b731dda207c4a5b05ef26ed81faa`](https://github.com/NixOS/nixpkgs/commit/f7ddd33f3142b731dda207c4a5b05ef26ed81faa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7ddd33f3142b731dda207c4a5b05ef26ed81faa..pull/456741/head))
Merge: [`8c2caf0f441c31d014bb5fd8f408589ef0947235`](https://github.com/NixOS/nixpkgs/commit/8c2caf0f441c31d014bb5fd8f408589ef0947235)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18912004250

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456741-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wy6igpxm87z05c134pf580045x1y3kn7-chhoto-url-6.5.0 \
  /nix/store/a7j1rdzss4cckkg3i5rzcl2baml5197m-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456741-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n8r9agppqa9ahq1pyv3sij9c7miwn7w5-chhoto-url-6.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456741-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rmp9jghm4ysdn8wmff9xdgwsaflxv0bn-chhoto-url-6.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456741-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0rnqk411jc3y2bdz7wfn595xkxs4xm6d-chhoto-url-6.5.0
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
