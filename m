From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wapiti-swagger: 0.1.9 -> 0.2.0
Date: Fri, 27 Nov 2026 05:29:57 +0000
Message-ID: <593495.c7210684825@nixpkgs.nixlore.dev>
In-Reply-To: <593495@nixpkgs.nixlore.dev>
References: <593495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593495#issuecomment-7210684825
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593495`
Commit: [`3c62e887822c81ea19d918695fb0edfc73c11266`](https://github.com/NixOS/nixpkgs/commit/3c62e887822c81ea19d918695fb0edfc73c11266) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c62e887822c81ea19d918695fb0edfc73c11266..pull/593495/head))
Merge: [`09eed13cb8c2023abf1cc542ff2905c1e15e99cb`](https://github.com/NixOS/nixpkgs/commit/09eed13cb8c2023abf1cc542ff2905c1e15e99cb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45945811485/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rq1vvcb4nw6jah46c0zijf23xcn4gkpl-python3.14-wapiti-swagger-0.2.0 \
  /nix/store/7wa1frcj3i40ii7q9kvg0n3dbdgpspl3-python3.14-wapiti-swagger-0.2.0-dist \
  /nix/store/w7cw2m2wvhd8amjrsxdaa9d1zsv5025v-python3.13-wapiti-swagger-0.2.0 \
  /nix/store/23gy4fz7d50kj37s23hzicrsbggpynhi-python3.13-wapiti-swagger-0.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qn76ryp2da7ji1wx6nci63n56azxqcry-python3.13-wapiti-swagger-0.2.0 \
  /nix/store/7alk1121iy5kkfl4n62hszpsh2990bp5-python3.14-wapiti-swagger-0.2.0-dist \
  /nix/store/aig322l3jklifswf448nirf3la3g2p6r-python3.13-wapiti-swagger-0.2.0-dist \
  /nix/store/d8x0r6mjfxw4abjpxsvk1rck686l12y9-python3.14-wapiti-swagger-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5mf5zlhyjckr5b5lay5d71frnv1rq9sb-python3.13-wapiti-swagger-0.2.0 \
  /nix/store/kcr9h23hb96pzv2syaqrkxziis72y0jj-python3.14-wapiti-swagger-0.2.0 \
  /nix/store/m7sxhywr3rvhnz2p3bbb9mzwfqs42g13-python3.13-wapiti-swagger-0.2.0-dist \
  /nix/store/9bgpnb8kji65qjwwdbmvh4kamwff6za0-python3.14-wapiti-swagger-0.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.wapiti-swagger
- python314Packages.wapiti-swagger

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.wapiti-swagger
- python314Packages.wapiti-swagger

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.wapiti-swagger
- python314Packages.wapiti-swagger
