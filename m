From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.3.0 -> 6.3.1
Date: Mon, 01 Sep 2025 22:09:03 +0000
Message-ID: <439343.c3243315389@nixpkgs.nixlore.dev>
In-Reply-To: <439343@nixpkgs.nixlore.dev>
References: <439343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439343#issuecomment-3243315389
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439343 -a chhoto-url.tests`
Commit: [`71701ca8a54608a30455fd91b06672bace2376de`](https://github.com/NixOS/nixpkgs/commit/71701ca8a54608a30455fd91b06672bace2376de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71701ca8a54608a30455fd91b06672bace2376de..pull/439343/head))
Merge: [`1e21c6484f6089eb263f920eefa55bdd30400c30`](https://github.com/NixOS/nixpkgs/commit/1e21c6484f6089eb263f920eefa55bdd30400c30)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17387677034

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439343-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nvcxvaa7nc817zcrfjz202qhbzc2n1sc-chhoto-url-6.3.1 \
  /nix/store/h1mvf6xldrkw658hjy4li2lx7mrmq14q-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439343-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lx0aqr4b0s6bbhdfv4wky46vxxx4sfy0-chhoto-url-6.3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439343-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dyx2bw3k01yhsr9yr74224r6jld0j0zr-chhoto-url-6.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439343-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9mvk37ri6ipr440z2nk2xs09daig7c7a-chhoto-url-6.3.1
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
