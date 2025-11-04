From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.5.0 -> 6.5.1
Date: Tue, 04 Nov 2025 13:24:43 +0000
Message-ID: <458461.c3485995888@nixpkgs.nixlore.dev>
In-Reply-To: <458461@nixpkgs.nixlore.dev>
References: <458461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458461#issuecomment-3485995888
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458461 -a chhoto-url.tests`
Commit: [`e09b0e2e2d2ab65a36691dacfd9410a41b11b888`](https://github.com/NixOS/nixpkgs/commit/e09b0e2e2d2ab65a36691dacfd9410a41b11b888) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e09b0e2e2d2ab65a36691dacfd9410a41b11b888..pull/458461/head))
Merge: [`e33c1d82852e3eb7be41ea06d53ea57b87ebc7a8`](https://github.com/NixOS/nixpkgs/commit/e33c1d82852e3eb7be41ea06d53ea57b87ebc7a8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19069615835

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458461-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4dd3c7633ga3d8skdj6fkbnavcl01zq9-chhoto-url-6.5.1 \
  /nix/store/v32qs90bvffzmw4cvph3h1arv3bs2sgl-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458461-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/40hq182cbr4jj6g6jzrd1mj2q7m1gfhb-chhoto-url-6.5.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458461-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qllrwl49fsfl770gq1sj1mr05vr89c4r-chhoto-url-6.5.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458461-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b8krlclral4zbjly0xsdljqvgyancifc-chhoto-url-6.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
