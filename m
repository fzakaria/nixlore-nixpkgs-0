From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml-test: 2.0.0 -> 2.1.0
Date: Sat, 27 Dec 2025 12:14:24 +0000
Message-ID: <474546.c3693940238@nixpkgs.nixlore.dev>
In-Reply-To: <474546@nixpkgs.nixlore.dev>
References: <474546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474546#issuecomment-3693940238
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474546 -a taplo.tests`
Commit: [`f5355591efc08ebe2af2c02df5a8fee00504f804`](https://github.com/NixOS/nixpkgs/commit/f5355591efc08ebe2af2c02df5a8fee00504f804) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5355591efc08ebe2af2c02df5a8fee00504f804..pull/474546/head))
Merge: [`056ddf8c640f25b4e186833b8bc45fb7fa4453ab`](https://github.com/NixOS/nixpkgs/commit/056ddf8c640f25b4e186833b8bc45fb7fa4453ab)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20538836415

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474546-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bmdwmcabd4bz7j7j9m3an7pydf5gmg64-taplo-toml-test \
  /nix/store/7m2w1k7rrhvmibzw1j317nnbdvlgi8al-toml-test-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474546-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k0dvphdx34sdpcllp3hclw9nahwx0z51-taplo-toml-test \
  /nix/store/jxxnb1lf9xazpzwhagl45kcyhwnkdzjm-toml-test-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474546-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gj48w28bqcyshhnwgjcqh3fpvypplm1d-taplo-toml-test \
  /nix/store/fmnci9w8vxysrx6001y14ia0rylax0a8-toml-test-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- taplo.tests.toml-test
- toml-test

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- taplo.tests.toml-test
- toml-test

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- taplo.tests.toml-test
- toml-test
