From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alertmanager-ntfy: 1.0.1 -> 1.0.2
Date: Mon, 06 Oct 2025 15:56:53 +0000
Message-ID: <449174.c3372457446@nixpkgs.nixlore.dev>
In-Reply-To: <449174@nixpkgs.nixlore.dev>
References: <449174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449174#issuecomment-3372457446
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449174 -a alertmanager-ntfy.tests`
Commit: [`ab2deeb8085f4d6a801c011ffa56cdbcfd148247`](https://github.com/NixOS/nixpkgs/commit/ab2deeb8085f4d6a801c011ffa56cdbcfd148247) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab2deeb8085f4d6a801c011ffa56cdbcfd148247..pull/449174/head))
Merge: [`9060e2a13d4208c0f5d389662fe2ba70b1ed15fb`](https://github.com/NixOS/nixpkgs/commit/9060e2a13d4208c0f5d389662fe2ba70b1ed15fb)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18286396690

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449174-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2v9s85005ykai167axs97ar3kmkkzk49-alertmanager-ntfy-1.0.2 \
  /nix/store/49md4mnngcj25ss53gjarl69h9lvg2qi-vm-test-run-alertmanager-ntfy
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449174-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xqk5wp2y84qmchq7gxy62lqvhc15jz4h-alertmanager-ntfy-1.0.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449174-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x8pvhqi2ni04bsna1y0hzc4h17qz9r43-alertmanager-ntfy-1.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449174-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1vrkzm39rql53n7h436mpbzsb2f04scr-alertmanager-ntfy-1.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- alertmanager-ntfy
- alertmanager-ntfy.tests.alertmanager-ntfy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- alertmanager-ntfy

  :grey_question: 1 package not supported by the current system:

- alertmanager-ntfy.tests.alertmanager-ntfy

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- alertmanager-ntfy

  :grey_question: 1 package not supported by the current system:

- alertmanager-ntfy.tests.alertmanager-ntfy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- alertmanager-ntfy

  :grey_question: 1 package not supported by the current system:

- alertmanager-ntfy.tests.alertmanager-ntfy
