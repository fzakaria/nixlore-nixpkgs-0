From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-native-ci: 0.12.0 -> 0.13.0
Date: Fri, 06 Mar 2026 11:10:52 +0000
Message-ID: <497176.c4011104559@nixpkgs.nixlore.dev>
In-Reply-To: <497176@nixpkgs.nixlore.dev>
References: <497176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497176#issuecomment-4011104559
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497176 -a nixosTests.radicle-ci-broker`
Commit: [`e61e7980a389f4dec7c719d2eb4a1eec69ee5715`](https://github.com/NixOS/nixpkgs/commit/e61e7980a389f4dec7c719d2eb4a1eec69ee5715) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e61e7980a389f4dec7c719d2eb4a1eec69ee5715..pull/497176/head))
Merge: [`0a7af983bdd3b55362f7c47f56a80f8b438066d2`](https://github.com/NixOS/nixpkgs/commit/0a7af983bdd3b55362f7c47f56a80f8b438066d2)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22760433219

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497176-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4g51wnyfjnnrx22pqdbhcs5ia0p5k09w-vm-test-run-radicle-ci-broker \
  /nix/store/lhkgvwvdw2p8yg5raykh67mznppfdpws-radicle-native-ci-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497176-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mdibdhnk6jqjpgm3niwzy1hk3aw5279x-radicle-native-ci-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497176-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ilhw8xbqqs9ky77g10q02svrwpn8fxac-radicle-native-ci-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-native-ci

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
