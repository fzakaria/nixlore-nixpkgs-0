From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] age: 1.2.1 -> 1.3.1, modernize
Date: Sat, 27 Dec 2025 23:40:04 +0000
Message-ID: <474666.c3694299094@nixpkgs.nixlore.dev>
In-Reply-To: <474666@nixpkgs.nixlore.dev>
References: <474666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474666#issuecomment-3694299094
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474666`
Commit: [`9b5cc841e269cc73e75cb836a5fb719b47e6622e`](https://github.com/NixOS/nixpkgs/commit/9b5cc841e269cc73e75cb836a5fb719b47e6622e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b5cc841e269cc73e75cb836a5fb719b47e6622e..pull/474666/head))
Merge: [`22fe1eea88ffc3e32d84cc8955310adaa797bbf6`](https://github.com/NixOS/nixpkgs/commit/22fe1eea88ffc3e32d84cc8955310adaa797bbf6)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20545763545

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474666-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qxl46k72j2bqdy9l0lrl083nj3rlps49-age-plugin-tpm-0.3.0 \
  /nix/store/5a3fjlq0cq9rln20pr15gd9dk27by728-age-1.3.0 \
  /nix/store/6mmd4r0ddp6wc509cvqmwqng7mlb24v8-passage-1.7.4a2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474666-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yska7p56qbplm1nl57yff8jid5qan9nc-age-1.3.0 \
  /nix/store/3539szk52wb68px1m602595ypyl91k4g-age-plugin-tpm-0.3.0 \
  /nix/store/5xp3q2qln28dnd82zbihs7dvcgrp05fk-passage-1.7.4a2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474666-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3d78w383a887j4bi89w2vwnww7yw9aqx-age-plugin-tpm-0.3.0 \
  /nix/store/zh2vn71cxkhihn5fs8awv69aisq6n8fw-age-1.3.0 \
  /nix/store/xgr7p1j8caqyygsxhwl5fawd8ijxhpkw-passage-1.7.4a2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474666-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/441sdcvqam5jn2k74lvzgdbs0hn5nsck-age-1.3.0 \
  /nix/store/34syghf3lgayj7jsy8z70zv5fjyf0k9n-age-plugin-tpm-0.3.0 \
  /nix/store/nn11hs9qnmz9ywic5804dsl5p6lnlqra-passage-1.7.4a2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage
