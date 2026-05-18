From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.23.5 -> 0.23.7
Date: Mon, 18 May 2026 17:10:17 +0000
Message-ID: <521232.c4480027258@nixpkgs.nixlore.dev>
In-Reply-To: <521232@nixpkgs.nixlore.dev>
References: <521232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521232#issuecomment-4480027258
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521232`
Commit: [`19e795235972df6e071e34b61c4bef4f5035dcfc`](https://github.com/NixOS/nixpkgs/commit/19e795235972df6e071e34b61c4bef4f5035dcfc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19e795235972df6e071e34b61c4bef4f5035dcfc..pull/521232/head))
Merge: [`2b52c19edff736faa8993e125641c761f009c7f9`](https://github.com/NixOS/nixpkgs/commit/2b52c19edff736faa8993e125641c761f009c7f9)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26047851305

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521232-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0p578vfn3iz8wywiy2r635axsdws5b5f-python3.13-xonsh-0.23.6 \
  /nix/store/mgxiywf2scyq2hdm61igfr83zymxdd0q-python3.13-xonsh-0.23.6-dist \
  /nix/store/sghx8jfrg2ql4vssgzl4djbprhm3scp6-python3.14-xonsh-0.23.6 \
  /nix/store/k2zjxqvc84iy49rjn2pyzrmfsl2rhblz-python3.14-xonsh-0.23.6-dist \
  /nix/store/hy367c1japcidxy4pcy7v5di0blqg2dd-xonsh-0.23.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521232-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/npsncgd2i57xsbqamjhsjqbnnqrzpc7n-python3.13-xonsh-0.23.6 \
  /nix/store/085dh5nclz70zqq83wvh4anzl8qkwgvy-python3.13-xonsh-0.23.6-dist \
  /nix/store/amjm941y81dsg032i0y9yhpwrbjhyqh7-python3.14-xonsh-0.23.6 \
  /nix/store/qq0rrc13jgk14lif3qbs81dd5a32sk38-python3.14-xonsh-0.23.6-dist \
  /nix/store/vi29nwp4wq2dlh6bi7il66vj6zjqxrzq-xonsh-0.23.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521232-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bbn1nwia18l01iq9f0g2pyv29fd2mhi0-python3.13-xonsh-0.23.6 \
  /nix/store/26n11890dgp8gz82q20bbirb4qs5ciwm-python3.13-xonsh-0.23.6-dist \
  /nix/store/zw1gsyvkcbsqqwjai8l8z34d4jjpv5ym-python3.14-xonsh-0.23.6 \
  /nix/store/larz2jbdf3g37b9ivcliniaa08jwq1g6-python3.14-xonsh-0.23.6-dist \
  /nix/store/71jgn4krwffwp12lsy6zp0bd17dpwjq2-xonsh-0.23.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521232-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/flp81l03cck815gzcfacnxmb204z6iif-python3.13-xonsh-0.23.6 \
  /nix/store/r4s639bf9xrz4sxjj684qd9g2v9mcs2i-python3.13-xonsh-0.23.6-dist \
  /nix/store/a48452mk45p59mrmlh7nkid4x2qhrhag-python3.14-xonsh-0.23.6 \
  /nix/store/ffyk5jj4ipc3i9sjbza18hpkxyaa4fbx-python3.14-xonsh-0.23.6-dist \
  /nix/store/b8pg1xcw674z5vkshhmchi7vq8h76hvg-xonsh-0.23.6
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh
