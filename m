From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.5.1 -> 6.5.2
Date: Tue, 02 Dec 2025 21:58:13 +0000
Message-ID: <467278.c3604136339@nixpkgs.nixlore.dev>
In-Reply-To: <467278@nixpkgs.nixlore.dev>
References: <467278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467278#issuecomment-3604136339
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467278 -a chhoto-url.tests`
Commit: [`3e5c9f9204ff4aa4a749ffe6aede9c32bbaed52f`](https://github.com/NixOS/nixpkgs/commit/3e5c9f9204ff4aa4a749ffe6aede9c32bbaed52f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e5c9f9204ff4aa4a749ffe6aede9c32bbaed52f..pull/467278/head))
Merge: [`ee649fe0109d6e2b4c108d70c330d9fde885fa1c`](https://github.com/NixOS/nixpkgs/commit/ee649fe0109d6e2b4c108d70c330d9fde885fa1c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19874557320

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467278-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qv21c68mars263skj45ndmvwkcp3grmk-chhoto-url-6.5.2 \
  /nix/store/ra5lq8ypm10bgpr5kbw74qnfdhcx6zwx-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467278-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mbnkh26vzzlqh40wwdw3xg2d06h7rnnc-chhoto-url-6.5.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467278-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kbgvb2lzcyn6g30a46ig145y87384zgg-chhoto-url-6.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467278-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dprxns7wwzg53hh2cs2lnww40v547d9w-chhoto-url-6.5.2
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
