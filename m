From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] hurl: 7.0.0 -> 7.1.0
Date: Tue, 25 Nov 2025 17:33:45 +0000
Message-ID: <464989.c3576769687@nixpkgs.nixlore.dev>
In-Reply-To: <464989@nixpkgs.nixlore.dev>
References: <464989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464989#issuecomment-3576769687
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464989`
Commit: [`2de01454647dea4d8a769a7c5b2ea9702977aca3`](https://github.com/NixOS/nixpkgs/commit/2de01454647dea4d8a769a7c5b2ea9702977aca3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2de01454647dea4d8a769a7c5b2ea9702977aca3..pull/464989/head))
Merge: [`c0c9b2b4dc5ad9e9aaa5ed486f24ce78c7774ec3`](https://github.com/NixOS/nixpkgs/commit/c0c9b2b4dc5ad9e9aaa5ed486f24ce78c7774ec3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19678225489

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464989-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/53amxrvvgjb5d15gzx4pa0nmwjzak0z2-hurl-7.1.0 \
  /nix/store/cagp3af17qhb1yriwcll9aqqqjdkz2cl-vimplugin-hurl-7.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464989-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y2czrcf4py64hxi9vjdwg377ijc3jnz7-hurl-7.1.0 \
  /nix/store/pc0j7wgv8lkldmb7k2lfxyqw0cz44xrq-vimplugin-hurl-7.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464989-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rj1h2km4vyw18gjbqx4qaxgqljfiiln4-hurl-7.1.0 \
  /nix/store/5b683x8zcn1mlrqhs3b4y7qskxa4jv0q-vimplugin-hurl-7.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464989-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nia6asjyfzc242wlyy52xm8jxvbnbz1y-hurl-7.1.0 \
  /nix/store/hhzshkrx0gzjnjk5brmij954zw585xvq-vimplugin-hurl-7.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hurl
- vimPlugins.hurl

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hurl
- vimPlugins.hurl

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- hurl
- vimPlugins.hurl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- hurl
- vimPlugins.hurl
