From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orocos-kdl: 1.5.3 -> 1.5.4
Date: Fri, 23 Oct 2026 03:32:03 +0000
Message-ID: <558716.c6356713884@nixpkgs.nixlore.dev>
In-Reply-To: <558716@nixpkgs.nixlore.dev>
References: <558716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558716#issuecomment-6356713884
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558716`
Commit: [`6ea44380fddf37020dd66b707e62a7fb4796244a`](https://github.com/NixOS/nixpkgs/commit/6ea44380fddf37020dd66b707e62a7fb4796244a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ea44380fddf37020dd66b707e62a7fb4796244a..pull/558716/head))
Merge: [`9aab90bccf52a94e2146fdde17ba6be002de96ea`](https://github.com/NixOS/nixpkgs/commit/9aab90bccf52a94e2146fdde17ba6be002de96ea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39894828624/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/20sksvxbsr4y7gfh6500fsczwhap8zhx-orocos-kdl-1.5.4 \
  /nix/store/6p4hg9cmki299r2pxv9ag9015siaqvdk-pykdl-1.5.4 \
  /nix/store/zibgk8gnv80c1cy6b34j8hzbfj6z0sc9-pykdl-1.5.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q01m58xk4d0wwjh17lpinswd5a433apb-pykdl-1.5.4 \
  /nix/store/9vpwhwqizznmn0jxk5f0j7q0fl9x1lhv-orocos-kdl-1.5.4 \
  /nix/store/dv475diafqawklfcnxgzbf4c7ddfpsmh-pykdl-1.5.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vw7rz4j4787n9ljl8d7zh5rjmyz461k1-pykdl-1.5.4 \
  /nix/store/hkkgiqlmzyavm9ls7ic2ca04w8l3kf9a-orocos-kdl-1.5.4 \
  /nix/store/2aalvl54zgglvcvxgyy5rhr31zbchvbk-pykdl-1.5.4
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- orocos-kdl
- python314Packages.pykdl
- python313Packages.pykdl

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- orocos-kdl
- python314Packages.pykdl
- python313Packages.pykdl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- orocos-kdl
- python313Packages.pykdl
- python314Packages.pykdl
