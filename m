From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: pin yarn-berry_4 to 4.9.2
Date: Sun, 26 Apr 2026 16:02:31 +0000
Message-ID: <513717.c4322429604@nixpkgs.nixlore.dev>
In-Reply-To: <513717@nixpkgs.nixlore.dev>
References: <513717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513717#issuecomment-4322429604
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513717`
Commit: [`587a19314ef38f5004b8ce1359e012aa43ef12f9`](https://github.com/NixOS/nixpkgs/commit/587a19314ef38f5004b8ce1359e012aa43ef12f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/587a19314ef38f5004b8ce1359e012aa43ef12f9..pull/513717/head))
Merge: [`20e74d5071b3125bceaea1606c389a82f20e4127`](https://github.com/NixOS/nixpkgs/commit/20e74d5071b3125bceaea1606c389a82f20e4127)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/24960078384

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513717-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/1azps9y6bf3z3wn9phlgf5gsqh2chg8w-pgadmin-9.14 \
  /nix/store/wi6r0hbp202visx6qk5i7nd9piikvzki-pgadmin-9.14-dist \
  /nix/store/8ilviwys532bppkcrychlisi11javlm3-pgadmin-9.14 \
  /nix/store/sn1jx0lawlszmar7wd93dfywx1fj6p16-pgadmin-9.14-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513717-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/353djkjvlmmqixvxsyfbz2y6dsgcrs67-pgadmin-9.14 \
  /nix/store/ai4szghyp3akz7470xzfqb62mqsa2627-pgadmin-9.14 \
  /nix/store/fhzgj45gwhc4wsxhbapjv94mihldigvd-pgadmin-9.14-dist \
  /nix/store/9rnds39vga2i2a01ccga19r7rjbqrb0w-pgadmin-9.14-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513717-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/2x21i6j6w9hql4ccsyzlni1mb4mvak0a-pgadmin-9.14 \
  /nix/store/77s73941sbvy84s7mai6xwqnvhq9jwdb-pgadmin-9.14-dist \
  /nix/store/rj04pgw2mi0iqh0bs1jw5cwplfnna4yk-pgadmin-9.14 \
  /nix/store/q6ahwdmr4i1qi1x0k12wk100h8cagqnc-pgadmin-9.14-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513717-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/v4lr5jhxr41da48i5zba5s6z5fw0w0p5-pgadmin-9.14 \
  /nix/store/d3jrbkb6v6d1kg604679hb0gxspxhqpx-pgadmin-9.14 \
  /nix/store/idy5pj3iz2bgcbmr1r56akanfwbn64ag-pgadmin-9.14-dist \
  /nix/store/b7xl5w7jrmqppcaczyksxvig4kkmq75g-pgadmin-9.14-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
