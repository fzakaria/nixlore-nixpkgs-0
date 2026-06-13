From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.py-tes: 1.1.2 -> 1.1.4
Date: Sat, 13 Jun 2026 15:17:16 +0000
Message-ID: <531332.c4698921346@nixpkgs.nixlore.dev>
In-Reply-To: <531332@nixpkgs.nixlore.dev>
References: <531332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531332#issuecomment-4698921346
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531332`
Commit: [`32cb541cb12aefc7df80599079d7b51d38f0bea3`](https://github.com/NixOS/nixpkgs/commit/32cb541cb12aefc7df80599079d7b51d38f0bea3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32cb541cb12aefc7df80599079d7b51d38f0bea3..pull/531332/head))
Merge: [`3f8e67740f469230355beda3f1a33fd725c61a3b`](https://github.com/NixOS/nixpkgs/commit/3f8e67740f469230355beda3f1a33fd725c61a3b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27470536014/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1zws0hamq84grhfqbg7cf009q8p0b0k8-python3.14-py-tes-1.1.4-dist \
  /nix/store/pf62wav6cj0cb7i6vzply2b28jx3lav2-python3.13-py-tes-1.1.4 \
  /nix/store/3p98f8a8cwd5bc3jnbq2g6x2w8kgimkk-python3.13-py-tes-1.1.4-dist \
  /nix/store/m3mfwmhhs5gjswcrbl3m8m1y5xa246bp-python3.14-py-tes-1.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/67pd2232phvk004q6ag09fy8ww6p9jrd-python3.13-py-tes-1.1.4 \
  /nix/store/yiwjmiaf98yd0jhdmcpbxzg2gkhikhaf-python3.14-py-tes-1.1.4 \
  /nix/store/iflkfxcwc606lvphmyxgclz7l1blk93f-python3.14-py-tes-1.1.4-dist \
  /nix/store/jxhs9zscxibvvak81cvmsj3ikj40qdqa-python3.13-py-tes-1.1.4-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i2iysx3xwgvxpf36viadh1fz4fxz1b1l-python3.13-py-tes-1.1.4 \
  /nix/store/ywyasg9bm9rzilkpn6a57gld7gyl480c-python3.13-py-tes-1.1.4-dist \
  /nix/store/ihfr917y6iw9lpzabfwszfs8gxid7wif-python3.14-py-tes-1.1.4 \
  /nix/store/drpp0fhi1l3jwzhwy439rcfjsq19xpfr-python3.14-py-tes-1.1.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yzg5z22zpc4kr4d2nzz6b6hscqsv3k03-python3.14-py-tes-1.1.4-dist \
  /nix/store/7736x87fqi1jc1y542adz6m5nfv76fwb-python3.13-py-tes-1.1.4-dist \
  /nix/store/95sb7hvhcf8rapkrjwnc1ymvwcjr8qsq-python3.13-py-tes-1.1.4 \
  /nix/store/liyg2nims4ndchv52azhq3y2i9fx43ci-python3.14-py-tes-1.1.4
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.py-tes
- python314Packages.py-tes

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.py-tes
- python314Packages.py-tes

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.py-tes
- python314Packages.py-tes

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.py-tes
- python314Packages.py-tes
