From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-import-export: 4.4.3 -> 4.4.4
Date: Fri, 06 Nov 2026 02:40:23 +0000
Message-ID: <583531.c6675386442@nixpkgs.nixlore.dev>
In-Reply-To: <583531@nixpkgs.nixlore.dev>
References: <583531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583531#issuecomment-6675386442
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583531`
Commit: [`0d3ccfdc2c69441658014b339b740ec51c2369f0`](https://github.com/NixOS/nixpkgs/commit/0d3ccfdc2c69441658014b339b740ec51c2369f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d3ccfdc2c69441658014b339b740ec51c2369f0..pull/583531/head))
Merge: [`4fede89aac27bbf921908eca4662ff946957c34a`](https://github.com/NixOS/nixpkgs/commit/4fede89aac27bbf921908eca4662ff946957c34a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42147140603/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8rxmsfglhz1z5ry5v8q5v6zx5q2p7w2b-python3.14-django-import-export-4.4.4-dist \
  /nix/store/vj5xpbj2m8d55ri7l6k1fzs97ajc0cgj-python3.14-django-import-export-4.4.4 \
  /nix/store/4f7ihb3k5yzj2kix6h7zbppfdfy5nsxb-glitchtip-6.2.6 \
  /nix/store/lx1v46adm2bn29q0il2mkv475v5gw4pi-python3.13-django-import-export-4.4.4 \
  /nix/store/8v08fny5wi36wl59xf7iv355sbwjl65m-python3.13-django-import-export-4.4.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8x6pmzmpqs3zw8w6v1jl3havdqk4ywkl-glitchtip-6.2.6 \
  /nix/store/awsjysd5br6sscr1b3q0i1kqln3gj2g1-python3.13-django-import-export-4.4.4 \
  /nix/store/ck6f5xfp4rbxy8mdnc1v5gr8b0hynyv0-python3.13-django-import-export-4.4.4-dist \
  /nix/store/6rma7qvcdjkcvm0j2hs0hmnn3l6b9d4b-python3.14-django-import-export-4.4.4 \
  /nix/store/rsxa4dnxyvhhq40z66sbb6kx48b9d751-python3.14-django-import-export-4.4.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s0fgz3snan7b71iqgc9s1y5931dr9xlh-python3.13-django-import-export-4.4.4-dist \
  /nix/store/yydhci3vcmf5zrp71nbzgw6887yxxnqv-python3.14-django-import-export-4.4.4 \
  /nix/store/ry370xxhwgsav8qpapay7ngvhsbmb80d-python3.13-django-import-export-4.4.4 \
  /nix/store/liqnf25h40v6xyv7dbnfi1ry3rr7m5fh-python3.14-django-import-export-4.4.4-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- inventree

  :white_check_mark: 3 packages built:

- python313Packages.django-import-export
- python314Packages.django-import-export
- glitchtip

---
### `aarch64-linux`

  :x: 1 package failed to build:

- inventree

  :white_check_mark: 3 packages built:

- python313Packages.django-import-export
- python314Packages.django-import-export
- glitchtip

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-import-export
- python314Packages.django-import-export
