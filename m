From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotools: 0.44.0 -> 0.52.0
Date: Fri, 30 Oct 2026 05:26:49 +0000
Message-ID: <580759.c6515707949@nixpkgs.nixlore.dev>
In-Reply-To: <580759@nixpkgs.nixlore.dev>
References: <580759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580759#issuecomment-6515707949
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580759`
Commit: [`394f4563c2eb10550efa5737987386d68456d0d9`](https://github.com/NixOS/nixpkgs/commit/394f4563c2eb10550efa5737987386d68456d0d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/394f4563c2eb10550efa5737987386d68456d0d9..pull/580759/head))
Merge: [`2f7b7b4ccc24c3adf7f7523d5ea9242c5f3fe226`](https://github.com/NixOS/nixpkgs/commit/2f7b7b4ccc24c3adf7f7523d5ea9242c5f3fe226)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006750673/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0g1gws9cqb8l06n4jkxcw10xm6v1xq4s-mgmt-1.1.0 \
  /nix/store/mha716nmdw5qp6pbqxyaic7v6p855raa-jobber-1.4.4 \
  /nix/store/hhdqv7wwlg86gajv4gb1sy2bl9azk1qv-mtail-3.4.18 \
  /nix/store/6xggs86x4y6xf0qdg455iqqxfkvsl6wg-gotools-0.52.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fbjx61vph428sgy7a49sxb0h574d60ar-mgmt-1.1.0 \
  /nix/store/n1qywi9gpr9i3gj3q3x3c1l3w6lgvlh3-jobber-1.4.4 \
  /nix/store/jvkdwb5n9np7l4p5939b6andbninn8dg-gotools-0.52.0 \
  /nix/store/4hj64zbx5kzzlcd9z4r3zj5i4lx9z233-mtail-3.4.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ascdap1xa8781vfy8gpljj667vnswlx4-mtail-3.4.18 \
  /nix/store/n3ixps5bwwf2y5ak70m6dvz4lbbvb4yj-jobber-1.4.4 \
  /nix/store/gdgi4bxn7pcbmzclw8vsa42nn8xvqmkp-gotools-0.52.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- gotools
- mtail
- jobber
- mgmt

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- gotools
- mtail
- jobber
- mgmt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- gotools
- jobber
- mtail
