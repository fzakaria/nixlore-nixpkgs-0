From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-polaris: 10.1.7 -> 10.2.5
Date: Mon, 22 Jun 2026 22:00:15 +0000
Message-ID: <534396.c4773456462@nixpkgs.nixlore.dev>
In-Reply-To: <534396@nixpkgs.nixlore.dev>
References: <534396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534396#issuecomment-4773456462
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534396`
Commit: [`1c79df227717ba207d2bd6a18e3037ea4d3bdd16`](https://github.com/NixOS/nixpkgs/commit/1c79df227717ba207d2bd6a18e3037ea4d3bdd16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c79df227717ba207d2bd6a18e3037ea4d3bdd16..pull/534396/head))
Merge: [`c936e011370d3efc2c41f65d3695c731ee96ecab`](https://github.com/NixOS/nixpkgs/commit/c936e011370d3efc2c41f65d3695c731ee96ecab)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27986223732/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/95mg9b7dslq3j8ysb26vgfrxccf7jrfr-kubernetes-polaris-10.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/j1c6k94g1camqp69qngfn21d7kiys4bn-kubernetes-polaris-10.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubernetes-polaris

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubernetes-polaris

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kubernetes-polaris

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kubernetes-polaris
