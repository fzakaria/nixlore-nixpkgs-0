From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.22.0 -> 1.23.0
Date: Thu, 30 Oct 2025 05:56:53 +0000
Message-ID: <456914.c3466235268@nixpkgs.nixlore.dev>
In-Reply-To: <456914@nixpkgs.nixlore.dev>
References: <456914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456914#issuecomment-3466235268
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456914 -a anubis.tests`
Commit: [`44fb977bd4fa9e3ca0b9126077ec64fd5f818583`](https://github.com/NixOS/nixpkgs/commit/44fb977bd4fa9e3ca0b9126077ec64fd5f818583) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44fb977bd4fa9e3ca0b9126077ec64fd5f818583..pull/456914/head))
Merge: [`81dda3ec8a48ec8d7f29ecdc89406e81b3fa2f01`](https://github.com/NixOS/nixpkgs/commit/81dda3ec8a48ec8d7f29ecdc89406e81b3fa2f01)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18930889491

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456914-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1kxwbj0biwwkxcibr1m8qv2c551hfiaj-anubis-1.23.0 \
  /nix/store/yb3j2xixhk80fmbv2z76xdr829x1ipl9-vm-test-run-anubis
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456914-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pxlwdrih1hh8hhkc1mgsw5gq0v02j9y5-anubis-1.23.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456914-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pziqk0vzz791h8l546bmafq9g4h23y0k-anubis-1.23.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456914-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yr7kjw7i1jq8w7ghb5l1165287746f1h-anubis-1.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anubis
- anubis.tests.anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis
