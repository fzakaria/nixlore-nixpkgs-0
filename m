From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-unseal: 1.0.1 -> 1.0.3
Date: Sat, 14 Nov 2026 23:18:10 +0000
Message-ID: <588309.c6885776763@nixpkgs.nixlore.dev>
In-Reply-To: <588309@nixpkgs.nixlore.dev>
References: <588309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588309#issuecomment-6885776763
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588309`
Commit: [`0a262a54a4b74b93187293e7f9d5f889d0770c6c`](https://github.com/NixOS/nixpkgs/commit/0a262a54a4b74b93187293e7f9d5f889d0770c6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a262a54a4b74b93187293e7f9d5f889d0770c6c..pull/588309/head))
Merge: [`eea92fa832de8c5aed9bfc529887b7238be11183`](https://github.com/NixOS/nixpkgs/commit/eea92fa832de8c5aed9bfc529887b7238be11183)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43648328436/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7w4n9l2ssf1mxyw1gbq9lhwqzacgf8gb-vault-unseal-1.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c3d125vsjsbsdaabjkghnyw8s0z5zls0-vault-unseal-1.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l09as7vzi5183iim42494amgxyj4qnvm-vault-unseal-1.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vault-unseal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vault-unseal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vault-unseal
