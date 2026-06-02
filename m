From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] flap-alerted: init at 4.5.0; nixos/flap-alerted: init module
Date: Tue, 02 Jun 2026 14:05:08 +0000
Message-ID: <527136.c4603193176@nixpkgs.nixlore.dev>
In-Reply-To: <527136@nixpkgs.nixlore.dev>
References: <527136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527136#issuecomment-4603193176
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1ff8bd7`](https://github.com/Defelo/nixpkgs-review-gha/commit/1ff8bd7351b82a6de9aa93d0a1d22fd1661190ee))

Command: `nixpkgs-review pr 527136 -a flap-alerted.tests`
Commit: [`1c4ea4129ceba59b2076bd9e080f2212a485a792`](https://github.com/NixOS/nixpkgs/commit/1c4ea4129ceba59b2076bd9e080f2212a485a792) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c4ea4129ceba59b2076bd9e080f2212a485a792..pull/527136/head))
Merge: [`73de4fc8cb90bff0a31ae4393168edd17332d265`](https://github.com/NixOS/nixpkgs/commit/73de4fc8cb90bff0a31ae4393168edd17332d265)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26824686450

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qid9c8nvw6m9sa3jasqqaxgkc7qddpbl-flap-alerted-4.5.0 \
  /nix/store/0qbf6im4n816arighsdaaq0bys0pyy38-vm-test-run-flap-alerted
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/id1j9x0qsixan4fxasfs6kqav4i4bw0l-flap-alerted-4.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sx0rvnqsiskw00n483r01j0zdq3jyclv-flap-alerted-4.5.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- flap-alerted
- flap-alerted.tests.flap-alerted

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- flap-alerted

  :grey_question: 1 package not supported on this runner:

- flap-alerted.tests.flap-alerted

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- flap-alerted

  :grey_question: 1 package not supported on this runner:

- flap-alerted.tests.flap-alerted
