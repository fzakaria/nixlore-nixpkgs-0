From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whoami: 1.11.0 -> 1.12.0
Date: Wed, 19 Aug 2026 14:00:13 +0000
Message-ID: <554286.c5343203126@nixpkgs.nixlore.dev>
In-Reply-To: <554286@nixpkgs.nixlore.dev>
References: <554286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554286#issuecomment-5343203126
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bd2d06d`](https://github.com/Defelo/nixpkgs-review-gha/commit/bd2d06d78f6a1790856113f9a3b93cb76e39dc76))

Command: `nixpkgs-review pr 554286 -a whoami.tests`
Commit: [`7918111dfb7db13f94c57309f3f66b39e25116e7`](https://github.com/NixOS/nixpkgs/commit/7918111dfb7db13f94c57309f3f66b39e25116e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7918111dfb7db13f94c57309f3f66b39e25116e7..pull/554286/head))
Merge: [`da8db905d601288848b879c6d6a101a256ae8fb2`](https://github.com/NixOS/nixpkgs/commit/da8db905d601288848b879c6d6a101a256ae8fb2)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/32258039372/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jn71zhbd2wncxvwccb4x4dfz3vvyyvga-vg-1.75.1 \
  /nix/store/45wpppirpgpjwmmc9s4cqccdr36g3grz-vm-test-run-echoip \
  /nix/store/mclv0lny8az5szr8zx1gpa6kald2mw5k-whoami-1.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f0fwjyi4lxl6c1h8m362dzwssg4ifdzi-vg-1.75.1 \
  /nix/store/4i3f1ahxzyhzahxl4719i80k6cqyxq9q-whoami-1.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jr72jlvm6ycjqkka2gdhq07cnsq5f37b-whoami-1.12.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- vg
- whoami
- whoami.tests.whoami

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- vg
- whoami
:grey_question: 1 package not supported on this runner:

- whoami.tests.whoami

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- whoami
:grey_question: 1 package not supported on this runner:

- whoami.tests.whoami
