From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-recoveryservices: 4.1.0 -> 4.2.0
Date: Fri, 23 Oct 2026 10:29:27 +0000
Message-ID: <554230.c6362854449@nixpkgs.nixlore.dev>
In-Reply-To: <554230@nixpkgs.nixlore.dev>
References: <554230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554230#issuecomment-6362854449
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554230`
Commit: [`2ebc1c3cbb706e61a0b680e652408559b58ade9f`](https://github.com/NixOS/nixpkgs/commit/2ebc1c3cbb706e61a0b680e652408559b58ade9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ebc1c3cbb706e61a0b680e652408559b58ade9f..pull/554230/head))
Merge: [`50932e4f07346e2142b95a2ddd12caa5a8eeb02f`](https://github.com/NixOS/nixpkgs/commit/50932e4f07346e2142b95a2ddd12caa5a8eeb02f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39932730361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iq1zr2kdgj6b1qqzmahcad9hmxb0mh7w-python3.13-azure-mgmt-recoveryservices-4.2.0-dist \
  /nix/store/2hvcsvsf6hxngplha5yy1w7qkw812djv-python3.13-azure-mgmt-recoveryservices-4.2.0 \
  /nix/store/3x4d7dw725qdnvbb05230aqahd31gk50-prowler-5.45.0 \
  /nix/store/v9rwhpc5m9nx55h0447sic93q5xqqbq4-prowler-5.45.0-dist \
  /nix/store/y1m9jcx6w1w0gbpigpvr0bzxjkz2d7az-python3.14-azure-mgmt-recoveryservices-4.2.0-dist \
  /nix/store/rwi5wh773knn02fkw2dzgqhvg094jfcx-python3.14-azure-mgmt-recoveryservices-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/93cyvv0z9qn5gqr095n1wllmpdiakwcl-python3.14-azure-mgmt-recoveryservices-4.2.0 \
  /nix/store/37bbipyzdn5yv3szn4d8f5p6whw4fk71-python3.14-azure-mgmt-recoveryservices-4.2.0-dist \
  /nix/store/hydbmwl88cg3hmiagrg0sdmyvcavxkk5-python3.13-azure-mgmt-recoveryservices-4.2.0 \
  /nix/store/z6lrdzl737apqvvwd8aryns5rcsryyp0-prowler-5.45.0-dist \
  /nix/store/iaw19fcaw3lz4fjd52xlwwzdpzkimmvl-python3.13-azure-mgmt-recoveryservices-4.2.0-dist \
  /nix/store/b98kgvfp60s809mnlijm56z5xvdh7nwm-prowler-5.45.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/glwvqyql4dybzy62lrg0dbcbk1ql7w8n-python3.14-azure-mgmt-recoveryservices-4.2.0 \
  /nix/store/36ql5hc9pzl4bx59hglkxdr0y4n1n4ks-python3.13-azure-mgmt-recoveryservices-4.2.0-dist \
  /nix/store/7kip06v4zx5dv8i67kgfcvpx7pvkh3fj-prowler-5.45.0-dist \
  /nix/store/8p2jyka9g1ffsj5cmgshqnvxxq8jwd26-prowler-5.45.0 \
  /nix/store/mhb4gg1vjb2ym3blsmb8hk66wsdc5kjk-python3.13-azure-mgmt-recoveryservices-4.2.0 \
  /nix/store/jfddv2iyl0dc65xik7dlxjj064lzmf29-python3.14-azure-mgmt-recoveryservices-4.2.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- azure-mcp
- aks-mcp-server
- azure-cli
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 3 packages built:

- python314Packages.azure-mgmt-recoveryservices
- python313Packages.azure-mgmt-recoveryservices
- prowler

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- azure-mcp
- azure-cli
- aks-mcp-server

  :white_check_mark: 3 packages built:

- python314Packages.azure-mgmt-recoveryservices
- python313Packages.azure-mgmt-recoveryservices
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 3 packages built:

- prowler
- python313Packages.azure-mgmt-recoveryservices
- python314Packages.azure-mgmt-recoveryservices
