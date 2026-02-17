From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] echoip: 0-unstable-2023-05-21 -> 0-unstable-2026-02-14
Date: Tue, 17 Feb 2026 12:54:47 +0000
Message-ID: <491381.c3914555653@nixpkgs.nixlore.dev>
In-Reply-To: <491381@nixpkgs.nixlore.dev>
References: <491381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491381#issuecomment-3914555653
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491381 -a echoip.tests`
Commit: [`b1441f8d7694648f7153420d6310f53387eab1d1`](https://github.com/NixOS/nixpkgs/commit/b1441f8d7694648f7153420d6310f53387eab1d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1441f8d7694648f7153420d6310f53387eab1d1..pull/491381/head))
Merge: [`eb0903f9440f85c9db652d29ffe8c631a195adcb`](https://github.com/NixOS/nixpkgs/commit/eb0903f9440f85c9db652d29ffe8c631a195adcb)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22099153213

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491381-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d0svzynpy7sac287sdpcid9s8vrwyvkk-echoip-0-unstable-2026-02-14 \
  /nix/store/7r8xalkdjl00vi88nk0q9r6l8lidp4ln-vm-test-run-echoip
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491381-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c447iz6j016dvhbgyqs0mihh7dsgcw0x-echoip-0-unstable-2026-02-14
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- echoip
- echoip.tests.echoip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- echoip

  :grey_question: 1 package not supported by the current system:

- echoip.tests.echoip
