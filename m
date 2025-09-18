From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: remove vips override
Date: Thu, 18 Sep 2025 12:13:02 +0000
Message-ID: <444009.c3307123555@nixpkgs.nixlore.dev>
In-Reply-To: <444009@nixpkgs.nixlore.dev>
References: <444009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444009#issuecomment-3307123555
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444009 -a zipline.tests`
Commit: [`e6822a540ae9138275dd60f94b11339b6325c7e5`](https://github.com/NixOS/nixpkgs/commit/e6822a540ae9138275dd60f94b11339b6325c7e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6822a540ae9138275dd60f94b11339b6325c7e5..pull/444009/head))
Merge: [`736bc47f5900f10d39918e40fe9f5b31c9d49f88`](https://github.com/NixOS/nixpkgs/commit/736bc47f5900f10d39918e40fe9f5b31c9d49f88)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17827995266

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444009-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w1fyv4lggkv0ms7nbdacy1xw60ad6pdj-zipline-4.3.1 \
  /nix/store/y4pp6wrzp544vxxc6z1inbx3gi7khxba-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444009-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g6s31pyhvg6nhd1prmzhlmqa04qh4mp5-zipline-4.3.1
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

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
