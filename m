From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.3.0 -> 4.3.1
Date: Tue, 09 Sep 2025 15:08:13 +0000
Message-ID: <441475.c3271155925@nixpkgs.nixlore.dev>
In-Reply-To: <441475@nixpkgs.nixlore.dev>
References: <441475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441475#issuecomment-3271155925
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441475 -a zipline.tests`
Commit: [`86283ed33c9ef4723393569207f2d634b8b14215`](https://github.com/NixOS/nixpkgs/commit/86283ed33c9ef4723393569207f2d634b8b14215) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86283ed33c9ef4723393569207f2d634b8b14215..pull/441475/head))
Merge: [`bdc7ef1d68449456ccae2ceb8c146c2c10f41200`](https://github.com/NixOS/nixpkgs/commit/bdc7ef1d68449456ccae2ceb8c146c2c10f41200)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17586809273

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441475-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1cf3c2xqqz1zbx8aj70hhnhbnprr711i-zipline-4.3.1 \
  /nix/store/gqa749ncsb31a64wcndrpyw9bw63fpz4-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441475-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qy04qcanplwwzlyilp5pbfcyhinb80s4-zipline-4.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline

  :grey_question: 1 package not supported by the current system:

- zipline.tests.zipline
