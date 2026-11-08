From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Sun, 08 Nov 2026 15:30:44 +0000
Message-ID: <548520.c6723381681@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#issuecomment-6723381681
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 548520`
Commit: [`1acbd57769c1cd85e0a861c6708a10a9f7d18492`](https://github.com/NixOS/nixpkgs/commit/1acbd57769c1cd85e0a861c6708a10a9f7d18492) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1acbd57769c1cd85e0a861c6708a10a9f7d18492..pull/548520/head))
Merge: [`1c866d1273dbce83e4f186eaf0078c792ef63f03`](https://github.com/NixOS/nixpkgs/commit/1c866d1273dbce83e4f186eaf0078c792ef63f03)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/42488516489/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/7gaq7rkfnh3v4v6hc1jfvk8s7x5k12q0-nixpkgs-manual-26.11 \
  /nix/store/3sncbq2riqfhs3plzpnvk9r5mvayyml8-xtool-1.24.0 \
  /nix/store/c379xc9zfhamqyx0rfxswc0zk9y0d5an-open-apple-macros-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/v640rrwwqwiq5ck9dgl27z9rvqy3ag1l-xtool-1.24.0 \
  /nix/store/bh376v0kbfc54zg82isnz21n3zn86jy1-open-apple-macros-1.4.1 \
  /nix/store/6l3h9ixxkhq8l7xi0r8kcpyyvbrrr340-nixpkgs-manual-26.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/z6zh7wwvh41cigj7m7d65mgnjlgmfdf5-nixpkgs-manual-26.11 \
  /nix/store/4m9d91pcrmyw5ibvb4x3y58rjjsx4bwd-swipeaerospace-0.3.3 \
  /nix/store/qnx78lm6xklmqzjki37azpdxwk6720lr-handy-0.9.8 \
  /nix/store/s28pypm2v3m70rp0099v5w1v3y2wfkf1-xtool-1.24.0 \
  /nix/store/lzqr5hs66js4aar94x6ilydfzrrf6z9l-open-apple-macros-1.4.1 \
  /nix/store/3sldq1nf1a31y4lcnffyffhhygj1yw1k-rectangle-2.0.4
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- xtool
- open-apple-macros
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- open-apple-macros
- xtool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- handy
- nixpkgs-manual
- open-apple-macros
- rectangle
- swipeaerospace
- xtool
