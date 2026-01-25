From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zipline: 4.4.0 -> 4.4.1
Date: Sun, 25 Jan 2026 12:05:55 +0000
Message-ID: <483619.c3796516196@nixpkgs.nixlore.dev>
In-Reply-To: <483619@nixpkgs.nixlore.dev>
References: <483619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483619#issuecomment-3796516196
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483619 -a zipline.tests`
Commit: [`4be371e77e259054f0660e2df36f846e677fa097`](https://github.com/NixOS/nixpkgs/commit/4be371e77e259054f0660e2df36f846e677fa097) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4be371e77e259054f0660e2df36f846e677fa097..pull/483619/head))
Merge: [`98ea8cdb465e0a73e93bb5ae1afbfddb04691d83`](https://github.com/NixOS/nixpkgs/commit/98ea8cdb465e0a73e93bb5ae1afbfddb04691d83)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21332169603

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483619-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8z4cc4rml7y5dljpyr6wraj4fsilamda-zipline-4.4.1 \
  /nix/store/605kd54j25aq31kb0hw5j7jpyc7rj1xz-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483619-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r43c5p8ja98wsxzzw8xjw8j7vn00550j-zipline-4.4.1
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
