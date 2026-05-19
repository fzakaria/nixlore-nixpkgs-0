From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.6.0 -> 7.0.4
Date: Tue, 19 May 2026 10:01:05 +0000
Message-ID: <521798.c4486627945@nixpkgs.nixlore.dev>
In-Reply-To: <521798@nixpkgs.nixlore.dev>
References: <521798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521798#issuecomment-4486627945
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#521798](https://github.com/NixOS/nixpkgs/pull/521798)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521798 -a chhoto-url.tests`
Commit: [`5f05f9384e1fbde5df3008721a8ae299e41e4008`](https://github.com/NixOS/nixpkgs/commit/5f05f9384e1fbde5df3008721a8ae299e41e4008) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f05f9384e1fbde5df3008721a8ae299e41e4008..pull/521798/head))
Merge: [`1baba3dc6b20f6e368015dcc062b01d1990e843f`](https://github.com/NixOS/nixpkgs/commit/1baba3dc6b20f6e368015dcc062b01d1990e843f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26089775246

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521798-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ms3w78i645ggfwkbkfcg3a8v8dn0rqjc-chhoto-url-7.0.4 \
  /nix/store/yn3q1hgri4idxfpgyrzdz1b9rd5gpfbf-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521798-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a39jbsf646jm3810zpjh6nf3sqj8xn2r-chhoto-url-7.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521798-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k0hybacx2izfjk4kadglqv18xb4qvkrz-chhoto-url-7.0.4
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
