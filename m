From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dockerfile: 8.4.4 -> 8.4.6
Date: Mon, 19 Oct 2026 10:37:36 +0000
Message-ID: <575799.c6265277325@nixpkgs.nixlore.dev>
In-Reply-To: <575799@nixpkgs.nixlore.dev>
References: <575799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575799#issuecomment-6265277325
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575799`
Commit: [`f9d8f62f2b413f73f0434b5adf8126e73621dcb9`](https://github.com/NixOS/nixpkgs/commit/f9d8f62f2b413f73f0434b5adf8126e73621dcb9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9d8f62f2b413f73f0434b5adf8126e73621dcb9..pull/575799/head))
Merge: [`5c845f263d7c4a59e985db2caa1048471baf03d8`](https://github.com/NixOS/nixpkgs/commit/5c845f263d7c4a59e985db2caa1048471baf03d8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39237996050/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6mncnaw0mfydg1kgms910q4v2p0kqihc-ocaml5.5.1-dockerfile-8.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9vb860r465ycz9gsfy0hkvji7qq3pvd2-ocaml5.5.1-dockerfile-8.4.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4flynl37m380mzz1415k2446ck8ff972-ocaml5.5.1-dockerfile-8.4.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)
