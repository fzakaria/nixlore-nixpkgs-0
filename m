From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.4.0 -> 6.4.1
Date: Fri, 24 Oct 2025 18:58:40 +0000
Message-ID: <455284.c3444482728@nixpkgs.nixlore.dev>
In-Reply-To: <455284@nixpkgs.nixlore.dev>
References: <455284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455284#issuecomment-3444482728
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455284 -a chhoto-url.tests`
Commit: [`be4f4feaa2f87322729a993519def7bc80059dcc`](https://github.com/NixOS/nixpkgs/commit/be4f4feaa2f87322729a993519def7bc80059dcc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be4f4feaa2f87322729a993519def7bc80059dcc..pull/455284/head))
Merge: [`37c8f83c7b7dfcaa74b862cce37903741f4da0e3`](https://github.com/NixOS/nixpkgs/commit/37c8f83c7b7dfcaa74b862cce37903741f4da0e3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18785467632

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455284-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4wkfzpdqk5lyw2fmgq70gn6144zj4yjk-chhoto-url-6.4.1 \
  /nix/store/h6r4dy3q0g6v4nhnkmri98nf04mbkarh-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455284-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1f0i1s1g1i6vix2l4ixinzpcqc0xasf1-chhoto-url-6.4.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455284-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/84v78y7xypmq0sy5ajnybkdwb00mmssw-chhoto-url-6.4.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455284-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qyxywp9iv6mnj919ylaybvkrkxz2wn3l-chhoto-url-6.4.1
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
