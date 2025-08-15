From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supabase-cli: fix version
Date: Fri, 15 Aug 2025 22:58:11 +0000
Message-ID: <434094.c3192959151@nixpkgs.nixlore.dev>
In-Reply-To: <434094@nixpkgs.nixlore.dev>
References: <434094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434094#issuecomment-3192959151
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434094 -a supabase-cli.tests`
Commit: [`3fa3c6b09d92d652d450daa0d81217719da25df7`](https://github.com/NixOS/nixpkgs/commit/3fa3c6b09d92d652d450daa0d81217719da25df7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fa3c6b09d92d652d450daa0d81217719da25df7..pull/434094/head))
Merge: [`1b33813bb66f4406984b93b9779c55582edbfcdb`](https://github.com/NixOS/nixpkgs/commit/1b33813bb66f4406984b93b9779c55582edbfcdb)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17000847053

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434094-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qgcy877asnbgpz6f309lywxbw7s9p186-supabase-cli-2.33.9 \
  /nix/store/vqribmfxxslbax3rf25bf6xxfszd8z06-supabase-cli-2.33.9-test-version
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434094-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/81ygv0qmd9il74cv6bhq8d3gbzc8hw73-supabase-cli-2.33.9 \
  /nix/store/b74dgakpzfmln2jqllqyinn32400qf2c-supabase-cli-2.33.9-test-version
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434094-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gs3v7xpldajw70rb96i84hldhp0c763b-supabase-cli-2.33.9 \
  /nix/store/9mshyylxr4kvhzrv611js75w1c94nbmd-supabase-cli-2.33.9-test-version
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- supabase-cli
- supabase-cli.tests.version

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- supabase-cli
- supabase-cli.tests.version

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- supabase-cli
- supabase-cli.tests.version

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- supabase-cli
- supabase-cli.tests.version
