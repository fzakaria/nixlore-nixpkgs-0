From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chhoto-url: 6.5.5 -> 6.5.8
Date: Mon, 09 Feb 2026 18:03:34 +0000
Message-ID: <488806.c3873138894@nixpkgs.nixlore.dev>
In-Reply-To: <488806@nixpkgs.nixlore.dev>
References: <488806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488806#issuecomment-3873138894
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488806 -a chhoto-url.tests`
Commit: [`ac14c72df6a2889421350f904b54b8baf6cb0294`](https://github.com/NixOS/nixpkgs/commit/ac14c72df6a2889421350f904b54b8baf6cb0294) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac14c72df6a2889421350f904b54b8baf6cb0294..pull/488806/head))
Merge: [`cffdf76dad15c05382d41e695bfab95ec7c51926`](https://github.com/NixOS/nixpkgs/commit/cffdf76dad15c05382d41e695bfab95ec7c51926)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21835327389

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488806-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/834ibmsd78gqpg8pn4cqp1jbc35yjb5s-chhoto-url-6.5.8 \
  /nix/store/dir74cir08236g7fmz3l90hxv5w3b2an-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488806-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1yhrvg6xxm1ddpv1qw66agl0zy67c9mp-chhoto-url-6.5.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488806-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d0i00mnkgjl0c7k5dfc92qaf3lwvar1y-chhoto-url-6.5.8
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
