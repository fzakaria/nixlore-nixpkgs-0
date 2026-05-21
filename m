From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.18.1 -> 0.19.0-dev.4
Date: Thu, 21 May 2026 15:13:03 +0000
Message-ID: <522632.c4509639270@nixpkgs.nixlore.dev>
In-Reply-To: <522632@nixpkgs.nixlore.dev>
References: <522632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522632#issuecomment-4509639270
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522632 -a uiua-unstable.tests`
Commit: [`6374098909af23b732cf88a5af5b3189772cab86`](https://github.com/NixOS/nixpkgs/commit/6374098909af23b732cf88a5af5b3189772cab86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6374098909af23b732cf88a5af5b3189772cab86..pull/522632/head))
Merge: [`eb078262bb4c7da1401242a87323004c8bdf66cd`](https://github.com/NixOS/nixpkgs/commit/eb078262bb4c7da1401242a87323004c8bdf66cd)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26233869920

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522632-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d38qa89hzs4fwvyamap81yd0vim8vly6-uiua-0.19.0-dev.4 \
  /nix/store/9iwdggmgmfsxizjzxjjs1x32v5px3zgh-uiua-test-run
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522632-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/srx32r6p22b229gmrxh6f0qw1k3hniwa-uiua-0.19.0-dev.4 \
  /nix/store/p0q2lkf0b3sggdlpzyy0140jc15v2iib-uiua-test-run
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522632-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0di97kqq9ismn8zx1rcmsjk2s9hp7aml-uiua-0.19.0-dev.4 \
  /nix/store/sf19mddwbadww5dbspclqgfc9fqp11g1-uiua-test-run
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- uiua-unstable
- uiua-unstable.tests.run

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- uiua-unstable
- uiua-unstable.tests.run

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- uiua-unstable
- uiua-unstable.tests.run
