From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.4.0 -> 6.4.1
Date: Fri, 24 Oct 2025 21:36:50 +0000
Message-ID: <455337.c3445000230@nixpkgs.nixlore.dev>
In-Reply-To: <455337@nixpkgs.nixlore.dev>
References: <455337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455337#issuecomment-3445000230
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455337 -a chhoto-url.tests`
Commit: [`32d9f1ee8e918e090596644258a5d6922e44393a`](https://github.com/NixOS/nixpkgs/commit/32d9f1ee8e918e090596644258a5d6922e44393a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32d9f1ee8e918e090596644258a5d6922e44393a..pull/455337/head))
Merge: [`9e6ea0b9f77d4ee9bf750e4e811b6f664096f344`](https://github.com/NixOS/nixpkgs/commit/9e6ea0b9f77d4ee9bf750e4e811b6f664096f344)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18789733740

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455337-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1scks9djlrnmwjlinvhhsj6qq3ca8syr-chhoto-url-6.4.1 \
  /nix/store/7qiqjr664zf9j6rcy3nwihw3njzip8zm-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455337-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mkmlj8kbqcp30rg13byhdm1mp2jdxi5p-chhoto-url-6.4.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455337-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4y9kayracz82knc9whsb77zxkv93g820-chhoto-url-6.4.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455337-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qfvz4vp10x25mvp1qsfayiffp46v72zs-chhoto-url-6.4.1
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
