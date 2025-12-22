From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bilibili-api-python: 17.4.0 -> 17.4.1
Date: Mon, 22 Dec 2025 19:45:26 +0000
Message-ID: <473254.c3683915093@nixpkgs.nixlore.dev>
In-Reply-To: <473254@nixpkgs.nixlore.dev>
References: <473254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473254#issuecomment-3683915093
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473254`
Commit: [`a57580bc2a6e66c3971dfa7f1b8851c6537e1050`](https://github.com/NixOS/nixpkgs/commit/a57580bc2a6e66c3971dfa7f1b8851c6537e1050) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a57580bc2a6e66c3971dfa7f1b8851c6537e1050..pull/473254/head))
Merge: [`8872384f7e4b352715ee0ef81de15138f7b37d01`](https://github.com/NixOS/nixpkgs/commit/8872384f7e4b352715ee0ef81de15138f7b37d01)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20442133064

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473254-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/js6wi384f5qk5ykdlyprgjj5hmqinxa9-python3.12-bilibili-api-python-17.4.1 \
  /nix/store/l0znng4x1zbqmk0xbpxpjvmr71aprrv9-python3.12-bilibili-api-python-17.4.1-dist \
  /nix/store/x81sy4yrn2wvsdwdk6wx9r94x4wfn75c-python3.13-bilibili-api-python-17.4.1 \
  /nix/store/s57ghlm4y8vryqh254lxn7b7bmsnvryg-python3.13-bilibili-api-python-17.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473254-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ird9rhjrl5rscmm1ch674d8m4ab9jgg7-python3.12-bilibili-api-python-17.4.1 \
  /nix/store/f5kk6ay46iziffcjjhvrysnjh5v4qw3n-python3.12-bilibili-api-python-17.4.1-dist \
  /nix/store/nkf76ai8qml00sj72lvm71b94ii2rk8q-python3.13-bilibili-api-python-17.4.1 \
  /nix/store/9blnb9alhvmaz0dy0f83kjgsrm8kkgdr-python3.13-bilibili-api-python-17.4.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473254-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vw0n732xdgcllnmp1065ykf1ryv70cdb-python3.12-bilibili-api-python-17.4.1 \
  /nix/store/phgz96h7pkbavxn13ykm22z1jj0f2w1m-python3.12-bilibili-api-python-17.4.1-dist \
  /nix/store/linrg0ca02df7if5g09nx4nbymq0ql26-python3.13-bilibili-api-python-17.4.1 \
  /nix/store/57ndcg6xb0y6avh436yzb59ry2scnb9z-python3.13-bilibili-api-python-17.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473254-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7a9zwn4ny94ksdb1qfvfjb3c80kzw6h4-python3.12-bilibili-api-python-17.4.1 \
  /nix/store/6vlbjzwi8zc1liw5as1gbda5jgm4500f-python3.12-bilibili-api-python-17.4.1-dist \
  /nix/store/xanaaf8q6naynvgwcyyc3h5sk8xb32i2-python3.13-bilibili-api-python-17.4.1 \
  /nix/store/gmc3fqfr2q4h8kgsvzf6g610ms9fq05l-python3.13-bilibili-api-python-17.4.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.bilibili-api-python
- python312Packages.bilibili-api-python.dist
- python313Packages.bilibili-api-python
- python313Packages.bilibili-api-python.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.bilibili-api-python
- python312Packages.bilibili-api-python.dist
- python313Packages.bilibili-api-python
- python313Packages.bilibili-api-python.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.bilibili-api-python
- python312Packages.bilibili-api-python.dist
- python313Packages.bilibili-api-python
- python313Packages.bilibili-api-python.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.bilibili-api-python
- python312Packages.bilibili-api-python.dist
- python313Packages.bilibili-api-python
- python313Packages.bilibili-api-python.dist
