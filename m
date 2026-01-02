From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chhoto-url: 6.5.2 -> 6.5.3
Date: Fri, 02 Jan 2026 13:11:08 +0000
Message-ID: <475869.c3705293190@nixpkgs.nixlore.dev>
In-Reply-To: <475869@nixpkgs.nixlore.dev>
References: <475869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475869#issuecomment-3705293190
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475869 -a chhoto-url.tests`
Commit: [`3cc94024f82be6547e14c90fbb5823feeb7f73e5`](https://github.com/NixOS/nixpkgs/commit/3cc94024f82be6547e14c90fbb5823feeb7f73e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cc94024f82be6547e14c90fbb5823feeb7f73e5..pull/475869/head))
Merge: [`770c034c96d4ac7ce63adc7ed7707bd2b3120b5e`](https://github.com/NixOS/nixpkgs/commit/770c034c96d4ac7ce63adc7ed7707bd2b3120b5e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20658468363

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475869-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yxpxi9z8jsxpgydmm667wdndjfp0gl0y-chhoto-url-6.5.3 \
  /nix/store/5mg0fr08dsxnv1qp8xspanhb2w8gs434-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475869-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vdibc2ln024ai8aghpnbqrx4sssbg140-chhoto-url-6.5.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475869-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1y0hvkhl9fqrxarvld2irs3kn027sk61-chhoto-url-6.5.3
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
