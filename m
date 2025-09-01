From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glitchtip: 5.1.0 -> 5.1.1
Date: Mon, 01 Sep 2025 17:47:47 +0000
Message-ID: <438667.c3243009581@nixpkgs.nixlore.dev>
In-Reply-To: <438667@nixpkgs.nixlore.dev>
References: <438667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438667#issuecomment-3243009581
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438667 -a glitchtip.tests`
Commit: [`4b2fffef22d058389f86ac61269242414fb5cb8c`](https://github.com/NixOS/nixpkgs/commit/4b2fffef22d058389f86ac61269242414fb5cb8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b2fffef22d058389f86ac61269242414fb5cb8c..pull/438667/head))
Merge: [`90e82127019a45cabffc4ea7627d76ff5f8ff804`](https://github.com/NixOS/nixpkgs/commit/90e82127019a45cabffc4ea7627d76ff5f8ff804)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17383841728

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438667-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kghjr7qmhli8ydcqlj4jf1p97qlpabv6-glitchtip-5.1.1 \
  /nix/store/phkvyhfifv2qc1lbywmbhynphnypqgaw-vm-test-run-glitchtip
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438667-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nzk5z2g3dm7v1yxjkvip6d3z2x42q5jq-glitchtip-5.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- glitchtip
- glitchtip.tests.glitchtip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glitchtip

  :grey_question: 1 package not supported by the current system:

- glitchtip.tests.glitchtip

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
