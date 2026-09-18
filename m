From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] olivetin-3k: 3000.19.0 -> 3000.20.0
Date: Fri, 18 Sep 2026 10:44:12 +0000
Message-ID: <564543.c5728883810@nixpkgs.nixlore.dev>
In-Reply-To: <564543@nixpkgs.nixlore.dev>
References: <564543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564543#issuecomment-5728883810
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d82efe8`](https://github.com/Defelo/nixpkgs-review-gha/commit/d82efe87a01d7844431db950d1eb0f2eaa3181d3))

Command: `nixpkgs-review pr 564543 --tests`
Commit: [`92a040d0f165803816f4f76568acaabd9ea2358a`](https://github.com/NixOS/nixpkgs/commit/92a040d0f165803816f4f76568acaabd9ea2358a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92a040d0f165803816f4f76568acaabd9ea2358a..pull/564543/head))
Merge: [`04c3f89a49e973344024b79856a3fd7fba8afd19`](https://github.com/NixOS/nixpkgs/commit/04c3f89a49e973344024b79856a3fd7fba8afd19)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/35335440739/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/il704simkkyb9m9v4g2zsp56v6i8rn3x-vm-test-run-olivetin \
  /nix/store/6sakph5nyi416d3kby1ikzf46z68ggsa-olivetin-3000.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2dn1092mfhw5443vmlm14k7lcxc8hldj-olivetin-3000.20.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lfzjbkpmi135rq520iadq95a0wbnj3fp-olivetin-3000.20.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- olivetin-3k.tests.olivetin
:white_check_mark: 1 package built:

- olivetin-3k

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin
