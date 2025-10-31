From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] anubis: 1.21.3 -> 1.23.0
Date: Fri, 31 Oct 2025 05:23:23 +0000
Message-ID: <457147.c3471386180@nixpkgs.nixlore.dev>
In-Reply-To: <457147@nixpkgs.nixlore.dev>
References: <457147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457147#issuecomment-3471386180
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457147 -a anubis.tests`
Commit: [`938e969333ba75cadaf4794be6b463462674afc1`](https://github.com/NixOS/nixpkgs/commit/938e969333ba75cadaf4794be6b463462674afc1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/938e969333ba75cadaf4794be6b463462674afc1..pull/457147/head))
Merge: [`c86d8c0fd3253d187551b572bd34ea7ef7f16799`](https://github.com/NixOS/nixpkgs/commit/c86d8c0fd3253d187551b572bd34ea7ef7f16799)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18963292805

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457147-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qwi260gdq30l0hqi62n37gdq8bzj27pv-anubis-1.23.0 \
  /nix/store/qkacqdyykm0gja4z4s1l6sz4grmy6i16-vm-test-run-anubis
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457147-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/svhxdbrkhjm0hsc4m4555bzw1qlb7va8-anubis-1.23.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457147-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h8pxzmsxfrb69n28g26fkwjikvj1gsbr-anubis-1.23.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457147-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qwbaa88lk3l4p78537lpcyy228g5f66h-anubis-1.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anubis
- anubis.tests.anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis
