From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-httpbin: enable tests
Date: Mon, 13 Apr 2026 23:22:19 +0000
Message-ID: <509766.c4240233230@nixpkgs.nixlore.dev>
In-Reply-To: <509766@nixpkgs.nixlore.dev>
References: <509766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509766#issuecomment-4240233230
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509766 -a go-httpbin.tests`
Commit: [`5715c23f408af18a3b558c2106f326ea7c7af24c`](https://github.com/NixOS/nixpkgs/commit/5715c23f408af18a3b558c2106f326ea7c7af24c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5715c23f408af18a3b558c2106f326ea7c7af24c..pull/509766/head))
Merge: [`fe8b844bfb4d630190303ee14eb9ce2dc5d73fd5`](https://github.com/NixOS/nixpkgs/commit/fe8b844bfb4d630190303ee14eb9ce2dc5d73fd5)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24371749464

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509766-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z279f7n5f3l54ainw5lm3bgzwq81n0kf-go-httpbin-2.22.0 \
  /nix/store/kwvvm8l3w3aq5gd59p3ws4kwfhcgq195-vm-test-run-go-httpbin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509766-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dj1wwjh4y52vna04xw761n48pr54cvz6-go-httpbin-2.22.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509766-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/49hyzlrwyn8kskcvgd5rpb5qb1nqdqn3-go-httpbin-2.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- go-httpbin
- go-httpbin.tests.go-httpbin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-httpbin

  :grey_question: 1 package not supported by the current system:

- go-httpbin.tests.go-httpbin

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- go-httpbin

  :grey_question: 1 package not supported by the current system:

- go-httpbin.tests.go-httpbin
