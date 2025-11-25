From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurl: 7.0.0 -> 7.1.0
Date: Tue, 25 Nov 2025 16:56:18 +0000
Message-ID: <464980.c3576621527@nixpkgs.nixlore.dev>
In-Reply-To: <464980@nixpkgs.nixlore.dev>
References: <464980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464980#issuecomment-3576621527
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464980`
Commit: [`fb34ec9e8e59f1a05a88be8cc3fcb416607799da`](https://github.com/NixOS/nixpkgs/commit/fb34ec9e8e59f1a05a88be8cc3fcb416607799da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb34ec9e8e59f1a05a88be8cc3fcb416607799da..pull/464980/head))
Merge: [`03072b1b1fc09b35157b6f3e2ee15fc355f5a69c`](https://github.com/NixOS/nixpkgs/commit/03072b1b1fc09b35157b6f3e2ee15fc355f5a69c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19676964760

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464980-x86_64-linux \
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
nix-store -r --add-root nixpkgs-pr-464980-aarch64-linux \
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
nix-store -r --add-root nixpkgs-pr-464980-x86_64-darwin \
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
nix-store -r --add-root nixpkgs-pr-464980-aarch64-darwin \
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
