From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: 3.8.3 -> 3.9.6
Date: Mon, 24 Aug 2026 11:17:50 +0000
Message-ID: <555896.c5394455152@nixpkgs.nixlore.dev>
In-Reply-To: <555896@nixpkgs.nixlore.dev>
References: <555896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555896#issuecomment-5394455152
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 555896`
Commit: [`59357f6554eb591f8605129f3d2671265eb143a8`](https://github.com/NixOS/nixpkgs/commit/59357f6554eb591f8605129f3d2671265eb143a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59357f6554eb591f8605129f3d2671265eb143a8..pull/555896/head))
Merge: [`1a0b3ecb731e02c8ac49434aa9057ba95e6403d3`](https://github.com/NixOS/nixpkgs/commit/1a0b3ecb731e02c8ac49434aa9057ba95e6403d3)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/32720527032/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/jypklgdsimy9p90wycsbhzcjwnrgmkyr-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/03vf4s0xz593rv4zfwzmijsmwasg4zix-jxscout-0.9.5 \
  /nix/store/2ii5k4799v6zxkfddpg44ifay99wzv0p-prettier-3.9.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/5w0zcd74k4495pvhbwd318w5nzfjch51-jxscout-0.9.5 \
  /nix/store/nqqkpgz9rmbmrryw3mbw2x094sh2d208-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/my5alr3fa7lvy5yyigvzrm4f1s67ynq7-prettier-3.9.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/izqspdjrrzz8dnm561rp76sjpk23za0r-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/nchrbsmk87hx55z6czs6nmd1hci16rqz-jxscout-0.9.5 \
  /nix/store/sr6w5m59s9q2j4f9ajvyi82cmamh1bk0-prettier-3.9.6
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- bat-extras.prettybat
- jxscout
- prettier

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- bat-extras.prettybat
- jxscout
- prettier

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- bat-extras.prettybat
- jxscout
- prettier
