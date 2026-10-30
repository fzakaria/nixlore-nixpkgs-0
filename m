From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyhdfe: 0.2.0 -> 0.2.1
Date: Fri, 30 Oct 2026 13:25:49 +0000
Message-ID: <578765.c6523927041@nixpkgs.nixlore.dev>
In-Reply-To: <578765@nixpkgs.nixlore.dev>
References: <578765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578765#issuecomment-6523927041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578765`
Commit: [`971f493064214e298072f035dcbaf3783570f875`](https://github.com/NixOS/nixpkgs/commit/971f493064214e298072f035dcbaf3783570f875) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/971f493064214e298072f035dcbaf3783570f875..pull/578765/head))
Merge: [`1be66594f9d44036905e982ce027883fe79790d5`](https://github.com/NixOS/nixpkgs/commit/1be66594f9d44036905e982ce027883fe79790d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41053621188/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j2c84a570yxspd9mag0kb6sfaqks8dr5-python3.14-pyhdfe-0.2.1 \
  /nix/store/6qyxgz8rjhi8yns9p3r0cwmbn4mm94mz-python3.14-pyhdfe-0.2.1-dist \
  /nix/store/6rs5lj4qk0jqz24zlq44alzpizafzgzp-python3.13-pyhdfe-0.2.1-dist \
  /nix/store/wdbm9x7asj9k73z6scc5njpw7ghsbff1-python3.13-pyhdfe-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2ia5pdabhr1j78jid23cy7c0yd33050d-python3.13-pyhdfe-0.2.1-dist \
  /nix/store/jzaz1p1z7bdgyzqgjam13fb4qvap19jz-python3.13-pyhdfe-0.2.1 \
  /nix/store/b87y699asf18k9lnmy7bp7c9lzlcsj81-python3.14-pyhdfe-0.2.1-dist \
  /nix/store/q7b6axxhlk0m86c9kcrfd3xdm0w3bsb2-python3.14-pyhdfe-0.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/63ijza5ayl7c3zv450s566kkd35gjlk0-python3.14-pyhdfe-0.2.1 \
  /nix/store/1vflwvl63l60an7nbg9yxwg9zafxb6hb-python3.13-pyhdfe-0.2.1 \
  /nix/store/13b703qkmkizbyf0cgz1sjf0shjf2dbc-python3.13-pyhdfe-0.2.1-dist \
  /nix/store/2xk0bn82ngb8i69x9n8ba5yj6q5shhxg-python3.14-pyhdfe-0.2.1-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.linearmodels
- python313Packages.linearmodels

  :white_check_mark: 2 packages built:

- python313Packages.pyhdfe
- python314Packages.pyhdfe

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.linearmodels
- python313Packages.linearmodels

  :white_check_mark: 2 packages built:

- python313Packages.pyhdfe
- python314Packages.pyhdfe

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.linearmodels
- python314Packages.linearmodels

  :white_check_mark: 2 packages built:

- python313Packages.pyhdfe
- python314Packages.pyhdfe
