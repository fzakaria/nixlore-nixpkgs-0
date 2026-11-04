From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clusterctl: 1.13.4 -> 1.14.4
Date: Wed, 04 Nov 2026 08:53:44 +0000
Message-ID: <551603.c6626738384@nixpkgs.nixlore.dev>
In-Reply-To: <551603@nixpkgs.nixlore.dev>
References: <551603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551603#issuecomment-6626738384
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 551603`
Commit: [`945e03ef4aec013365657489a040d2f74da9ea02`](https://github.com/NixOS/nixpkgs/commit/945e03ef4aec013365657489a040d2f74da9ea02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/945e03ef4aec013365657489a040d2f74da9ea02..pull/551603/head))
Merge: [`c817888fed1dc9c2d02eaaacaac3cd88bb605d67`](https://github.com/NixOS/nixpkgs/commit/c817888fed1dc9c2d02eaaacaac3cd88bb605d67)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41801793965/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/clrzgskxdki3xcxr4wbixfkajqxiz93y-clusterctl-1.14.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gzkiiykz801kwhzkcyj05a5pfinfyfg4-clusterctl-1.14.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cpprjqmp5cbvcf309m0wnq32mj60b1rl-clusterctl-1.14.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clusterctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clusterctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clusterctl
