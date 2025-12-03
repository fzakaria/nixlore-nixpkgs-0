From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chhoto-url: 6.5.1 -> 6.5.2
Date: Wed, 03 Dec 2025 08:02:55 +0000
Message-ID: <467394.c3605557662@nixpkgs.nixlore.dev>
In-Reply-To: <467394@nixpkgs.nixlore.dev>
References: <467394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467394#issuecomment-3605557662
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467394 -a chhoto-url.tests`
Commit: [`c2a82369e9768676c2b5deaa663f71cc16601e51`](https://github.com/NixOS/nixpkgs/commit/c2a82369e9768676c2b5deaa663f71cc16601e51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2a82369e9768676c2b5deaa663f71cc16601e51..pull/467394/head))
Merge: [`d492aef45618409ad7378d6419a9201a321a4df9`](https://github.com/NixOS/nixpkgs/commit/d492aef45618409ad7378d6419a9201a321a4df9)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19886474526

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467394-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qv21c68mars263skj45ndmvwkcp3grmk-chhoto-url-6.5.2 \
  /nix/store/mlrnnkz0ngi1746bhryail3p09j4xp5c-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467394-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mbnkh26vzzlqh40wwdw3xg2d06h7rnnc-chhoto-url-6.5.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467394-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kbgvb2lzcyn6g30a46ig145y87384zgg-chhoto-url-6.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467394-aarch64-darwin \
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
