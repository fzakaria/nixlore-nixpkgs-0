From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.10.24 -> 2025.10.27
Date: Tue, 28 Oct 2025 20:48:01 +0000
Message-ID: <456574.c3458426488@nixpkgs.nixlore.dev>
In-Reply-To: <456574@nixpkgs.nixlore.dev>
References: <456574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456574#issuecomment-3458426488
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456574 -a olivetin.tests`
Commit: [`c46eda40eacd1d03e3cb67365207f733189fb68e`](https://github.com/NixOS/nixpkgs/commit/c46eda40eacd1d03e3cb67365207f733189fb68e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c46eda40eacd1d03e3cb67365207f733189fb68e..pull/456574/head))
Merge: [`b1e11f52ec09f9a9ba384f783b12f578e775fa6e`](https://github.com/NixOS/nixpkgs/commit/b1e11f52ec09f9a9ba384f783b12f578e775fa6e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18888269266

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456574-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fzxi8s8pk77wsr7bvmmpiahjnxyzikka-olivetin-2025.10.27 \
  /nix/store/4x7zspacyf1hl41jd6wixpwl0y5knv5f-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456574-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lzzhd3i44rj3xjpvh4f5hsy6s812by37-olivetin-2025.10.27
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456574-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n3mfcbg9s0qircvlqajmy6nkvhzyghmj-olivetin-2025.10.27
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456574-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/505zraskpwwvjq4d9jypd4q5l3rwfqm8-olivetin-2025.10.27
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- olivetin
- olivetin.tests.olivetin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin
