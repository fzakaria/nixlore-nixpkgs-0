From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.timezonefinder: 8.0.0 -> 8.1.0
Date: Sat, 22 Nov 2025 23:07:34 +0000
Message-ID: <464127.c3567127476@nixpkgs.nixlore.dev>
In-Reply-To: <464127@nixpkgs.nixlore.dev>
References: <464127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464127#issuecomment-3567127476
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464127`
Commit: [`f01dae49648200d652e0b9373a468b73cb7dbb73`](https://github.com/NixOS/nixpkgs/commit/f01dae49648200d652e0b9373a468b73cb7dbb73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f01dae49648200d652e0b9373a468b73cb7dbb73..pull/464127/head))
Merge: [`a1b40bfd0e91d660fdc3a4632bed0c632c949172`](https://github.com/NixOS/nixpkgs/commit/a1b40bfd0e91d660fdc3a4632bed0c632c949172)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19602364538

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464127-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ag1cazkilszp9sq0c5fych08xyzj5sh2-python3.12-timezonefinder-8.1.0 \
  /nix/store/wyzrm9zkwz1vhn2k7rs3k37zsspw6nw5-python3.12-timezonefinder-8.1.0-dist \
  /nix/store/p2gk6w63g26qls73x2ns51qczdsvr7h6-python3.13-timezonefinder-8.1.0 \
  /nix/store/r11a3k329136k53vnh19lz8iq31inp1x-python3.13-timezonefinder-8.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464127-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wapnbvri1ydcmdikq4cy69i0lwsdv8ic-python3.12-timezonefinder-8.1.0 \
  /nix/store/g1x3jn38bxwyfymaxxl99hd4jka7hczj-python3.12-timezonefinder-8.1.0-dist \
  /nix/store/1r76vsk4cwz5pl2qvylk03j6plrz8i8j-python3.13-timezonefinder-8.1.0 \
  /nix/store/20lnk0i97dsy6cx43vzzsf7n7lgr06nv-python3.13-timezonefinder-8.1.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464127-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3qn01mzs28kwya7hk3panvyc3j7acfzj-python3.12-timezonefinder-8.1.0 \
  /nix/store/3n19l87js478dz10w3p9mvcwj8ryl9px-python3.12-timezonefinder-8.1.0-dist \
  /nix/store/pgk20ixw2s493g6r5qfsp11pn6zirm61-python3.13-timezonefinder-8.1.0 \
  /nix/store/m3a9vjsfcf4fibbiwdkn0ls82jzpy3cp-python3.13-timezonefinder-8.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464127-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/widyqj4c25gmz94lwhcakxaaply9i1xd-python3.12-timezonefinder-8.1.0 \
  /nix/store/xwda98xxwl74b1p45x2jag15fjqngrh5-python3.12-timezonefinder-8.1.0-dist \
  /nix/store/kw0jy6b7y5zykdj4w2lip0z2zrshhm79-python3.13-timezonefinder-8.1.0 \
  /nix/store/kig95x84hn5hri92v607v7y00ls9540j-python3.13-timezonefinder-8.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist
