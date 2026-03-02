From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] echoip: 0-unstable-2026-02-17 -> 0-unstable-2026-02-28
Date: Mon, 02 Mar 2026 14:26:13 +0000
Message-ID: <495849.c3984729210@nixpkgs.nixlore.dev>
In-Reply-To: <495849@nixpkgs.nixlore.dev>
References: <495849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495849#issuecomment-3984729210
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495849 -a echoip.tests`
Commit: [`c169591c3a32f83401642f85000bd60d50bce828`](https://github.com/NixOS/nixpkgs/commit/c169591c3a32f83401642f85000bd60d50bce828) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c169591c3a32f83401642f85000bd60d50bce828..pull/495849/head))
Merge: [`6ef867d4de33f1d4408d8d834e37ab37b897427e`](https://github.com/NixOS/nixpkgs/commit/6ef867d4de33f1d4408d8d834e37ab37b897427e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22580135213

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495849-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7hiqwshi3hkaqdqvsm1dm6a48plrw0hc-echoip-0-unstable-2026-02-28 \
  /nix/store/7jlqz828bq2kf4vxr7h112m4pm43sw9n-vm-test-run-echoip
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495849-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r2n9z0zkgc7x1ivqb78dz6qmflmj09p1-echoip-0-unstable-2026-02-28
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- echoip
- echoip.tests.echoip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- echoip

  :grey_question: 1 package not supported by the current system:

- echoip.tests.echoip
