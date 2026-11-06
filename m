From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaco-modbus: 1.1.0 -> 2.0.0
Date: Fri, 06 Nov 2026 01:25:41 +0000
Message-ID: <583136.c6674155318@nixpkgs.nixlore.dev>
In-Reply-To: <583136@nixpkgs.nixlore.dev>
References: <583136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583136#issuecomment-6674155318
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583136`
Commit: [`e6ff031e79d76375221a6c020da8740f7f53ca6a`](https://github.com/NixOS/nixpkgs/commit/e6ff031e79d76375221a6c020da8740f7f53ca6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6ff031e79d76375221a6c020da8740f7f53ca6a..pull/583136/head))
Merge: [`f410b9701f6573e36982ef17148328554a6f8018`](https://github.com/NixOS/nixpkgs/commit/f410b9701f6573e36982ef17148328554a6f8018)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42143483797/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zwcyflndy7qarabiq4frr2773xwlyqz-python3.14-kaco-modbus-2.0.0 \
  /nix/store/3ghswn3fk1bqqn4zb9c3yq5p8nmvw8df-python3.13-kaco-modbus-2.0.0 \
  /nix/store/gb00sg2g7n86b3hh8kiqvdjyx3vc6qlk-python3.13-kaco-modbus-2.0.0-dist \
  /nix/store/672pw07j2wz3pzf5fj4pplxb61gir8dq-python3.14-kaco-modbus-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ys5m44w099fax85n09aw1rsqzshpmnpn-python3.14-kaco-modbus-2.0.0-dist \
  /nix/store/xv45hqn4y8v15i420vdial00q9vswsng-python3.13-kaco-modbus-2.0.0 \
  /nix/store/qs9w33mkqxrdld0bn0n1bzyniiak2axs-python3.13-kaco-modbus-2.0.0-dist \
  /nix/store/p3rz99sp2aibbpzw8mqxs99jcssmahxy-python3.14-kaco-modbus-2.0.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.kaco_modbus

  :white_check_mark: 2 packages built:

- python313Packages.kaco-modbus
- python314Packages.kaco-modbus

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.kaco_modbus

  :white_check_mark: 2 packages built:

- python313Packages.kaco-modbus
- python314Packages.kaco-modbus
