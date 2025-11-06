From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] toml-test: init at 1.6.0; taplo: add test
Date: Thu, 06 Nov 2025 08:26:43 +0000
Message-ID: <458692.c3495818567@nixpkgs.nixlore.dev>
In-Reply-To: <458692@nixpkgs.nixlore.dev>
References: <458692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458692#issuecomment-3495818567
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458692 -a taplo.tests --skip-package servo`
Commit: [`74cfe4614562bff690aaf4ac5516bd552a00ed70`](https://github.com/NixOS/nixpkgs/commit/74cfe4614562bff690aaf4ac5516bd552a00ed70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74cfe4614562bff690aaf4ac5516bd552a00ed70..pull/458692/head))
Merge: [`e76654d56cce53052e08a909135e605058154744`](https://github.com/NixOS/nixpkgs/commit/e76654d56cce53052e08a909135e605058154744)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19129030175

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458692-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iji23j3grs8k7hqmgsjvr8qyv2xpsc7k-taplo-0.10.0 \
  /nix/store/52c197228qcflzknxc0rpg6snigg13lk-taplo-toml-test \
  /nix/store/b2lq2zq5311ayz4gma1pc1fkxjxmwdh9-toml-test-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458692-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nwxijv9vva842lz28h9r5mc9yqd4jjb9-taplo-0.10.0 \
  /nix/store/jfjw36vc39pd3zcz5cad5qzxrhr2jdn5-taplo-toml-test \
  /nix/store/p2amb8g23d7pbmv1spb6vnbs1zrn6x3y-toml-test-1.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458692-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w6k82prlp2f1g3vg6i7dvixnby10vcyl-taplo-0.10.0 \
  /nix/store/xaa15n9czhavr8kigsp7f0ri77qwsz9n-toml-test-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458692-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3w6rw5fn96irl1fmpcjf8a0h9ixnj1r7-taplo-0.10.0 \
  /nix/store/734wz6qvj2ka8asnxwhpzzn809jdsy4k-taplo-toml-test \
  /nix/store/vccbzr5p406bf0s04y3lflm7vr4h5imq-toml-test-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- taplo
- taplo.tests.toml-test
- toml-test

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- taplo
- taplo.tests.toml-test
- toml-test

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- taplo.tests.toml-test

  :white_check_mark: 2 packages built:

- taplo
- toml-test

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- taplo
- taplo.tests.toml-test
- toml-test
