From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] zipline: 4.4.1 -> 4.5.2
Date: Tue, 07 Apr 2026 09:50:16 +0000
Message-ID: <507552.c4198102624@nixpkgs.nixlore.dev>
In-Reply-To: <507552@nixpkgs.nixlore.dev>
References: <507552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507552#issuecomment-4198102624
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507552 -a zipline.tests`
Commit: [`60ac9f817767986e9770c612ea4b06d0739c5610`](https://github.com/NixOS/nixpkgs/commit/60ac9f817767986e9770c612ea4b06d0739c5610) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60ac9f817767986e9770c612ea4b06d0739c5610..pull/507552/head))
Merge: [`55cfa8863bb33e0a1bc1ed74e5cd205731b8c9f7`](https://github.com/NixOS/nixpkgs/commit/55cfa8863bb33e0a1bc1ed74e5cd205731b8c9f7)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24074891866

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507552-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c7j7mfcjyi2j204a0rgxz6d95fhy1v3i-zipline-4.5.2 \
  /nix/store/ph41gxyryyjqv0ikqh6di0rn9qk8v1xw-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507552-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k1bkqjy6gmwgq1vbgqx14fsbn09cipx7-zipline-4.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline

  :grey_question: 1 package not supported by the current system:

- zipline.tests.zipline
