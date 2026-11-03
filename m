From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: enable structuredAttrs
Date: Tue, 03 Nov 2026 16:25:15 +0000
Message-ID: <582472.c6609474794@nixpkgs.nixlore.dev>
In-Reply-To: <582472@nixpkgs.nixlore.dev>
References: <582472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582472#issuecomment-6609474794
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6212f83`](https://github.com/Defelo/nixpkgs-review-gha/commit/6212f835e1fb85f049f2002315356c5bc33fc756))

Command: `nixpkgs-review pr 582472 --tests`
Commit: [`e30ba865bde108dac3011115e4aa329f623dba7e`](https://github.com/NixOS/nixpkgs/commit/e30ba865bde108dac3011115e4aa329f623dba7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e30ba865bde108dac3011115e4aa329f623dba7e..pull/582472/head))
Merge: [`fe3e2fcd4ec4496dcb056d9b1694516121b72529`](https://github.com/NixOS/nixpkgs/commit/fe3e2fcd4ec4496dcb056d9b1694516121b72529)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/41670397532/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c4rvxdrjcpisk9h861rx0j4d7p18m752-attic-0-unstable-2026-07-06 \
  /nix/store/585x9p7qsz9gvspxvqvxmp9j12fnzafj-vm-test-run-atticd \
  /nix/store/15s8sx7ywrh8sh2jf6c5r2lx1zvxgrv7-attic-0-unstable-2026-07-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/avm65zjjyg64fc69k5yjpaj2h9fg6v9x-attic-0-unstable-2026-07-06 \
  /nix/store/h9144960qd26d6zlyf22bxsc70amjlxy-attic-0-unstable-2026-07-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/37l3pmrrz6hda7gx9xgrry5fidxfk5z8-attic-0-unstable-2026-07-06 \
  /nix/store/1bgbzadv9j5mrrrsyk5zmrkcxl6cqs4y-attic-0-unstable-2026-07-06
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- attic-server.tests.atticd (attic-client.tests.atticd)
:white_check_mark: 2 packages built:

- attic-server
- attic-client

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- attic-server
- attic-client
:grey_question: 1 package not supported on this runner:

- attic-server.tests.atticd (attic-client.tests.atticd)

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 2 packages marked as broken and skipped:

- attic-client.tests.atticd
- attic-server.tests.atticd
:white_check_mark: 2 packages built:

- attic-client
- attic-server
