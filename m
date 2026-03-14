From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] olivetin-3k: init at 3000.11.3, olivetin: update `gen` hash, refactor
Date: Sat, 14 Mar 2026 14:05:22 +0000
Message-ID: <498611.c4060603544@nixpkgs.nixlore.dev>
In-Reply-To: <498611@nixpkgs.nixlore.dev>
References: <498611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498611#issuecomment-4060603544
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498611 -a olivetin-3k.tests`
Commit: [`059e991229cc8dd5f38553a5b9227bbba9b6194f`](https://github.com/NixOS/nixpkgs/commit/059e991229cc8dd5f38553a5b9227bbba9b6194f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/059e991229cc8dd5f38553a5b9227bbba9b6194f..pull/498611/head))
Merge: [`90ce819e1a5e3df6cb0c2562651bafdc705bdba8`](https://github.com/NixOS/nixpkgs/commit/90ce819e1a5e3df6cb0c2562651bafdc705bdba8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23089375528

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498611-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xnkqayq9pbds4f5lc9842bcf1grfvj7l-olivetin-3000.11.3 \
  /nix/store/560f9sxqzswcg76sfvybcnrmii2mkpik-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498611-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wdpmab5wlbw1q6l7zq3zar8zdvmhcwqn-olivetin-3000.11.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498611-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ymj0r0gqbjxkan5vlf9gsmsmyf1q5bbj-olivetin-3000.11.3
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- olivetin

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- olivetin-3k
- olivetin-3k.tests.olivetin

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- olivetin

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- olivetin-3k

  :grey_question: 1 package not supported by the current system:

- olivetin-3k.tests.olivetin

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- olivetin

  :white_check_mark: 1 package built:

- olivetin-3k

  :grey_question: 1 package not supported by the current system:

- olivetin-3k.tests.olivetin
