From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.4.1 -> 6.5.0
Date: Thu, 30 Oct 2025 05:30:38 +0000
Message-ID: <456909.c3466190882@nixpkgs.nixlore.dev>
In-Reply-To: <456909@nixpkgs.nixlore.dev>
References: <456909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456909#issuecomment-3466190882
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456909 -a chhoto-url.tests`
Commit: [`11e8e34567cc2e7a54e7b283ca8363659ff59ba8`](https://github.com/NixOS/nixpkgs/commit/11e8e34567cc2e7a54e7b283ca8363659ff59ba8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11e8e34567cc2e7a54e7b283ca8363659ff59ba8..pull/456909/head))
Merge: [`3e3ccd6be810e847105baba9766a5bb8ea626a37`](https://github.com/NixOS/nixpkgs/commit/3e3ccd6be810e847105baba9766a5bb8ea626a37)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18930608049

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456909-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rcvvnyvps6pfy9h50392vaqkj8rh8r3j-chhoto-url-6.5.0 \
  /nix/store/jiawg08f3gjriphgcqs1piwnw17dcri8-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456909-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n3rdq5wypm12rx5nl7yinrrv3681pvh4-chhoto-url-6.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456909-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ps6653wpwh52qda9kr29hlf5a2j2cadn-chhoto-url-6.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456909-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zbk81gzyxv5ryymnw4ra077gry7p47m5-chhoto-url-6.5.0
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
