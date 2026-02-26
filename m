From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: 0.23.0 -> 0.24.0
Date: Thu, 26 Feb 2026 17:07:32 +0000
Message-ID: <494428.c3967959036@nixpkgs.nixlore.dev>
In-Reply-To: <494428@nixpkgs.nixlore.dev>
References: <494428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494428#issuecomment-3967959036
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494428 -a radicle-httpd.tests`
Commit: [`36930b738b1ddb4b32228f519cff6fb85b9ceb54`](https://github.com/NixOS/nixpkgs/commit/36930b738b1ddb4b32228f519cff6fb85b9ceb54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36930b738b1ddb4b32228f519cff6fb85b9ceb54..pull/494428/head))
Merge: [`1651618b67a8fcdb21df5dbbb0927691285909cc`](https://github.com/NixOS/nixpkgs/commit/1651618b67a8fcdb21df5dbbb0927691285909cc)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22452250215

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494428-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a7bjxrbiawpmn0qx802rklrk7r3nr132-radicle-explorer-0.24.0 \
  /nix/store/f7cihdsm5bmxsimw1clxj6ipvjk9z8gd-radicle-httpd-0.24.0 \
  /nix/store/7wh2a96891w22gi7npj0865s69ax1x67-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494428-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/72nvbdszhm6l2n9wp0da9a7h1iq49r7q-radicle-explorer-0.24.0 \
  /nix/store/5nylaf5zghwmwb1j7z49yhjphljyrwrs-radicle-httpd-0.24.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494428-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ljajsj8vaw8idrwiqdcgnwac01b8jwh8-radicle-explorer-0.24.0 \
  /nix/store/pyp68nbgizm1d8vh1kx81hpf22q74071-radicle-httpd-0.24.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- radicle-explorer
- radicle-httpd
- radicle-httpd.tests.radicle

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle
