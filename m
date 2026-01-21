From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: 0.22.0 -> 0.23.0
Date: Wed, 21 Jan 2026 17:46:35 +0000
Message-ID: <482359.c3780061094@nixpkgs.nixlore.dev>
In-Reply-To: <482359@nixpkgs.nixlore.dev>
References: <482359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482359#issuecomment-3780061094
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482359 -a radicle-httpd.tests`
Commit: [`41319358d9a6fea1d8c089b04060d1bd38fa59d6`](https://github.com/NixOS/nixpkgs/commit/41319358d9a6fea1d8c089b04060d1bd38fa59d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41319358d9a6fea1d8c089b04060d1bd38fa59d6..pull/482359/head))
Merge: [`d2109639da67d7ce4c29b98c066f1ddb7eb1b094`](https://github.com/NixOS/nixpkgs/commit/d2109639da67d7ce4c29b98c066f1ddb7eb1b094)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21219205544

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482359-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/102jfigcm89li7nwb64pyi8n7hf6zbvk-radicle-explorer-0.23.0 \
  /nix/store/cwii9c0sbrm2hp9kkpxqp3vf2yrkh9ih-radicle-httpd-0.23.0 \
  /nix/store/knggc6yjsbj5kdv0k3iha5ijwfgjizsk-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482359-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pr0h68wz7k5ynij5bn4ccr48axk6c25w-radicle-explorer-0.23.0 \
  /nix/store/s27h12ynkkkkw4vk57sdk799ajlhx28f-radicle-httpd-0.23.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482359-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/adzg8f6n3xz9pdy4yxjk88r6pkvv54jw-radicle-explorer-0.23.0 \
  /nix/store/ja1bbdmf6ri98acnclgc1d2y0kymb7f0-radicle-httpd-0.23.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482359-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6pg62x67a49caglbc25ldlhhqnm8x74i-radicle-explorer-0.23.0 \
  /nix/store/w7izlhv12mninh7ds3vbvimindp07k8m-radicle-httpd-0.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- radicle-explorer
- radicle-httpd
- radicle-httpd.tests.radicle

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle
