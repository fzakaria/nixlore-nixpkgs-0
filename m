From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlformat-mlx: 0.28.1.2 -> 0.29.0.2
Date: Fri, 23 Oct 2026 21:03:33 +0000
Message-ID: <539367.c6374691493@nixpkgs.nixlore.dev>
In-Reply-To: <539367@nixpkgs.nixlore.dev>
References: <539367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539367#issuecomment-6374691493
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539367`
Commit: [`56b6b78cbfaa24ece6eb5ff490481e4852863437`](https://github.com/NixOS/nixpkgs/commit/56b6b78cbfaa24ece6eb5ff490481e4852863437) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56b6b78cbfaa24ece6eb5ff490481e4852863437..pull/539367/head))
Merge: [`44a50fba30a7d5185a2102e5cb9f5843b606fbaf`](https://github.com/NixOS/nixpkgs/commit/44a50fba30a7d5185a2102e5cb9f5843b606fbaf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40019635524/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41vj3bh9h8xgzqyzahmam7dki6pm12dl-ocaml5.5.1-ocamlformat-mlx-0.29.0.1 \
  /nix/store/hp80m1ymba10x564m54ghlajb8qyflyh-ocaml5.5.1-ocamlformat-mlx-lib-0.29.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w6g56gvzv167f3m6yfsly8gq9s26dsw9-ocaml5.5.1-ocamlformat-mlx-0.29.0.1 \
  /nix/store/cdkx4ilxayblmzqs6vxanfhg63azfb9d-ocaml5.5.1-ocamlformat-mlx-lib-0.29.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybq561zhjbcj85hrc7y8pnvl0di6m9yk-ocaml5.5.1-ocamlformat-mlx-lib-0.29.0.1 \
  /nix/store/hfzgzryi0wgn0iav1mbvkyqwd242h7rn-ocaml5.5.1-ocamlformat-mlx-0.29.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)
- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)
- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)
- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)
