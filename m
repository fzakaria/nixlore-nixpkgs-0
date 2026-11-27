From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psptool: 3.7 -> 3.8
Date: Fri, 27 Nov 2026 05:25:48 +0000
Message-ID: <593531.c7210627322@nixpkgs.nixlore.dev>
In-Reply-To: <593531@nixpkgs.nixlore.dev>
References: <593531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593531#issuecomment-7210627322
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593531`
Commit: [`7ae78f92d3875d30a5e37441b1a1410a2c4bddc2`](https://github.com/NixOS/nixpkgs/commit/7ae78f92d3875d30a5e37441b1a1410a2c4bddc2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ae78f92d3875d30a5e37441b1a1410a2c4bddc2..pull/593531/head))
Merge: [`1368f1c6084045e192557ca1dbc2f6bf6fef6688`](https://github.com/NixOS/nixpkgs/commit/1368f1c6084045e192557ca1dbc2f6bf6fef6688)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45945291726/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4q06ggfaz9yvwz1yf3ypyigy6r7ghihv-python3.13-psptool-3.8 \
  /nix/store/pi22qgif39ry1k6ap1fcw5h7hxh0w4zf-python3.14-psptool-3.8 \
  /nix/store/bvbfi88q4a0s9bjvpkwcrzabc0ilxmlj-python3.13-psptool-3.8-dist \
  /nix/store/ypmlg3g245v17dfj0gvsgflcbsnbdl02-python3.14-psptool-3.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jncvslb3h66imwki3gfsxpsfiz0b4n2h-python3.13-psptool-3.8 \
  /nix/store/yd6a14kp062v1c88k99k79n0q4v4837m-python3.14-psptool-3.8 \
  /nix/store/yzy89cg243l054wckjhhk4czgg1xc13y-python3.13-psptool-3.8-dist \
  /nix/store/9842fw8dy41idm9sfkg9sfk33s47dz9i-python3.14-psptool-3.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m2f0wzx3r2x3f7fanln0rwqld32m0n2f-python3.13-psptool-3.8-dist \
  /nix/store/j7vs14s46kwklb7n38ifjcax3bhj36d3-python3.14-psptool-3.8-dist \
  /nix/store/5l5zwww8sp1y1kwhqz7f7mms7q0r4xy3-python3.13-psptool-3.8 \
  /nix/store/1ysfkrfy90yc9cjk1xz8g3kqw6zh3zw5-python3.14-psptool-3.8
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.psptool
- python313Packages.psptool

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.psptool
- python314Packages.psptool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.psptool
- python314Packages.psptool
