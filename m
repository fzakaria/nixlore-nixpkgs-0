From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syft: 1.55.0 -> 1.56.0
Date: Fri, 06 Nov 2026 01:42:20 +0000
Message-ID: <583722.c6674562451@nixpkgs.nixlore.dev>
In-Reply-To: <583722@nixpkgs.nixlore.dev>
References: <583722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583722#issuecomment-6674562451
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583722`
Commit: [`dbd32aaa2864c7ae099c1e55b17d052f7eb60b03`](https://github.com/NixOS/nixpkgs/commit/dbd32aaa2864c7ae099c1e55b17d052f7eb60b03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbd32aaa2864c7ae099c1e55b17d052f7eb60b03..pull/583722/head))
Merge: [`08e76359788c7cd2a91923ab2818663dad99ae1c`](https://github.com/NixOS/nixpkgs/commit/08e76359788c7cd2a91923ab2818663dad99ae1c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42143760203/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5cagfjh7m79vqq235m0rks0flsdhklik-syft-1.56.0 \
  /nix/store/q7llrldif7f406d77xrc4q0d70fqjrw9-bomly-0.24.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ps5x5w2sz68rcvhhv95svvd5m1l43pl0-syft-1.56.0 \
  /nix/store/bzmnh0bwyk7kk2c65dxb2mkm81270siy-bomly-0.24.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rk3r2nk3pzqz7w9lkb88cic55mccrh8f-syft-1.56.0 \
  /nix/store/axlxkkrxfjmxwv9qwmsb62hj6np8a37v-bomly-0.24.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- syft
- bomly

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- syft
- bomly

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bomly
- syft
