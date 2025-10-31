From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.10.27 -> 2025.10.30
Date: Fri, 31 Oct 2025 06:31:06 +0000
Message-ID: <457171.c3471509415@nixpkgs.nixlore.dev>
In-Reply-To: <457171@nixpkgs.nixlore.dev>
References: <457171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457171#issuecomment-3471509415
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457171 -a olivetin.tests`
Commit: [`71cdfb59e09c5c37ac77c53f6460a7a9ac99ac80`](https://github.com/NixOS/nixpkgs/commit/71cdfb59e09c5c37ac77c53f6460a7a9ac99ac80) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71cdfb59e09c5c37ac77c53f6460a7a9ac99ac80..pull/457171/head))
Merge: [`c0c04f5ab141f86911393f0af6190d9fcec17767`](https://github.com/NixOS/nixpkgs/commit/c0c04f5ab141f86911393f0af6190d9fcec17767)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18964372946

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457171-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2568b4b8vfg2mdq14dbg92d2l75zlyyq-olivetin-2025.10.30 \
  /nix/store/4ky6b91zsfn8klrwr1g66ilkr8si5ivl-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457171-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ri416wzv1ibmz9dg3y6vpy61ri3w7fc0-olivetin-2025.10.30
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457171-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lgckglf9c1gj4m3xfnrc0c2lk8virz60-olivetin-2025.10.30
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457171-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d5sgs0r69fncimcg3d09himmvyvm1xl6-olivetin-2025.10.30
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- olivetin
- olivetin.tests.olivetin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin
