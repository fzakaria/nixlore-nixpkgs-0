From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flap-alerted: 4.5.0 -> 4.6.0
Date: Tue, 27 Oct 2026 14:33:31 +0000
Message-ID: <579673.c6444755647@nixpkgs.nixlore.dev>
In-Reply-To: <579673@nixpkgs.nixlore.dev>
References: <579673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579673#issuecomment-6444755647
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6212f83`](https://github.com/Defelo/nixpkgs-review-gha/commit/6212f835e1fb85f049f2002315356c5bc33fc756))

Command: `nixpkgs-review pr 579673 --tests`
Commit: [`d88d71efdc3325166618621c985ea2e6258b354d`](https://github.com/NixOS/nixpkgs/commit/d88d71efdc3325166618621c985ea2e6258b354d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d88d71efdc3325166618621c985ea2e6258b354d..pull/579673/head))
Merge: [`32e148800aaa72ec83fc1fcb937cd2c740d8e752`](https://github.com/NixOS/nixpkgs/commit/32e148800aaa72ec83fc1fcb937cd2c740d8e752)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/40520960200/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vikzgfyd3lvdppi88anzgsksay4pzhd1-flap-alerted-4.6.0 \
  /nix/store/hxmx03jk98mszx3g8yyfz4fsmp29g92z-vm-test-run-flap-alerted
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/msvz5xy6527lpf09aciyddhz1lqhkb8r-flap-alerted-4.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w0md78f3x7qza1ral485h5103alh0k17-flap-alerted-4.6.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- flap-alerted.tests.flap-alerted
:white_check_mark: 1 package built:

- flap-alerted

---
### `aarch64-linux`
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
