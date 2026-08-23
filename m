From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: 3.8.3 -> 3.9.6
Date: Sun, 23 Aug 2026 23:39:27 +0000
Message-ID: <555896.c5389123642@nixpkgs.nixlore.dev>
In-Reply-To: <555896@nixpkgs.nixlore.dev>
References: <555896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555896#issuecomment-5389123642
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 555896`
Commit: [`796b24a06a5af1107f42ec254e4fb92ed66d091a`](https://github.com/NixOS/nixpkgs/commit/796b24a06a5af1107f42ec254e4fb92ed66d091a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/796b24a06a5af1107f42ec254e4fb92ed66d091a..pull/555896/head))
Merge: [`1d380b2e9be62487581cfe712a00ab59b7186779`](https://github.com/NixOS/nixpkgs/commit/1d380b2e9be62487581cfe712a00ab59b7186779)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/32673839927/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/zrprf9rwa1gdwfw7n21pmsh2m23j893q-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/w5dysg23rxylwxz5k94pvw7g1anfzq5n-jxscout-0.9.5 \
  /nix/store/brcadc3dzys9rdmikpgsbr4qffcrlz27-prettier-3.9.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/bfdhils446c5wsrlql0h4wkqxvs809w3-jxscout-0.9.5 \
  /nix/store/g80bns8wh1wpnndj189ddz8s9n10ylzh-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/grhx8bpp6kdv8fqfw4717b78g81gfbny-prettier-3.9.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/7g4sia4y3mh0mqqf8s074s6wmlgv3x76-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/h1zb2d86cp6ia3069ns2vc3s4dmjl4dv-jxscout-0.9.5 \
  /nix/store/m7pc6gfgl88l27av4b631nyc9wl13wx7-prettier-3.9.6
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
