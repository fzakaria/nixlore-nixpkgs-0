From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.51.0 -> 2.51.1
Date: Thu, 04 Sep 2025 18:29:34 +0000
Message-ID: <440212.c3255027890@nixpkgs.nixlore.dev>
In-Reply-To: <440212@nixpkgs.nixlore.dev>
References: <440212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440212#issuecomment-3255027890
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440212`
Commit: [`7b42d7449104da54dfd7ee048176ceee450b2f01`](https://github.com/NixOS/nixpkgs/commit/7b42d7449104da54dfd7ee048176ceee450b2f01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b42d7449104da54dfd7ee048176ceee450b2f01..pull/440212/head))
Merge: [`bf4cefc0d27eb9d4563ac3f8aa1928193dfbfdd5`](https://github.com/NixOS/nixpkgs/commit/bf4cefc0d27eb9d4563ac3f8aa1928193dfbfdd5)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17472906789

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440212-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mqs6v9dajr66ba8854bpax45kid7iqwb-fastfetch-2.51.1 \
  /nix/store/q4rwq4sgsjym3i05j6a9pnfnjmsa9an1-fastfetch-2.51.1-man \
  /nix/store/pmlanniccilms0d20ljclif4853biv3v-fastfetch-2.51.1 \
  /nix/store/5rvgficyqir4d00q2dgpzkmby2shb6r6-fastfetch-2.51.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440212-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hi126yl274zzpzvmy13p3kpcy7g53zja-fastfetch-2.51.1 \
  /nix/store/kx1sji23c3xgmnpw633cv551w818csk0-fastfetch-2.51.1-man \
  /nix/store/cjc4i39nran3afx8xf72nx331v8bkgrg-fastfetch-2.51.1 \
  /nix/store/gam20p83c4drfshna6g245waw2c3dffw-fastfetch-2.51.1-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-440212-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sgklk3dhck6xwpm1wwr0q59y7c859q7n-fastfetch-2.51.1 \
  /nix/store/a8pcfaa6r8w6bs7m1g58i43bp6gb9lwd-fastfetch-2.51.1-man \
  /nix/store/sr9dlpz2bkxnzlag94axjqzirwhn9znp-fastfetch-2.51.1 \
  /nix/store/2x3xzng6jxydcxbv5v0q2yk6ai3n2bf1-fastfetch-2.51.1-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-440212-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nwzn6h9z3xd457lxyvdd2w0krn8sw2pk-fastfetch-2.51.1 \
  /nix/store/83s1l09kvq54i85340vv84khh0dwpr1i-fastfetch-2.51.1-man \
  /nix/store/nlk2fa3w92rlmzl13z1m74mjfcwckfnl-fastfetch-2.51.1 \
  /nix/store/gq5y96d0ia9lyzk7y9gx50r05cnbfyvq-fastfetch-2.51.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
