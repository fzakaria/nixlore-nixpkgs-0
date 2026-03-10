From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] olivetin-3k: init at 3000.11.3, olivetin: update `gen` hash, refactor
Date: Tue, 10 Mar 2026 20:04:48 +0000
Message-ID: <498611.c4034112202@nixpkgs.nixlore.dev>
In-Reply-To: <498611@nixpkgs.nixlore.dev>
References: <498611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498611#issuecomment-4034112202
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498611 -a olivetin-3k.tests`
Commit: [`f6ea1bbf773fa4d9f510f0c14a99d369ef977ef8`](https://github.com/NixOS/nixpkgs/commit/f6ea1bbf773fa4d9f510f0c14a99d369ef977ef8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6ea1bbf773fa4d9f510f0c14a99d369ef977ef8..pull/498611/head))
Merge: [`6b1bb0ff9036e393c40b5d95e109d692a251de2d`](https://github.com/NixOS/nixpkgs/commit/6b1bb0ff9036e393c40b5d95e109d692a251de2d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22921619902

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498611-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gdkx8ij7qyd7158ifzvxqmw249izfwix-olivetin-3000.11.2 \
  /nix/store/9ypv1ph386jfhl4138gv9l0cg3l0fb05-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498611-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2cry1nza5hb1f1dx87nx87gb7rd4k8dk-olivetin-3000.11.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498611-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/swkng4hih98wjhqagrgy1246s0kyrx1z-olivetin-3000.11.2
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
