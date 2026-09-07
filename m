From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynitrokey: 0.12.3 -> 0.13.0
Date: Mon, 07 Sep 2026 14:50:22 +0000
Message-ID: <559312.c5572370510@nixpkgs.nixlore.dev>
In-Reply-To: <559312@nixpkgs.nixlore.dev>
References: <559312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559312#issuecomment-5572370510
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 559312`
Commit: [`35510e764f0eca947c9974eeb63222dc7192bbb4`](https://github.com/NixOS/nixpkgs/commit/35510e764f0eca947c9974eeb63222dc7192bbb4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35510e764f0eca947c9974eeb63222dc7192bbb4..pull/559312/head))
Merge: [`663f87aaf15032ea3d48aa1d0be5e32238abe981`](https://github.com/NixOS/nixpkgs/commit/663f87aaf15032ea3d48aa1d0be5e32238abe981)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/34134699253/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/yd1q02fryd4yipagncmv855gd8py54bv-python3.14-pynitrokey-0.13.0-dist \
  /nix/store/k70zzi7vsc84r23cqk7ynqx65cnnp0n3-python3.13-pynitrokey-0.13.0 \
  /nix/store/d4kqs9jsg7p9jhyskjs11v1rhghkvn65-python3.13-pynitrokey-0.13.0-dist \
  /nix/store/9ml0y40rq6kv59qp0qwz6l58g8lwsj6g-python3.14-pynitrokey-0.13.0 \
  /nix/store/h82kghfync9y3f5d87cxd9l4mmnxgdrl-python3.14-pynitrokey-0.13.0 \
  /nix/store/5g05pzibnjwzqkqm7jshjmh1d49q52aj-python3.14-pynitrokey-0.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/argv84k6rfjsc7lg8f4sgnsywzj8pb3v-python3.13-pynitrokey-0.13.0-dist \
  /nix/store/nfr833nkfzp6qqaz6agna7k8mqx63mah-python3.14-pynitrokey-0.13.0 \
  /nix/store/pavylzxm21is9a8rrda8a39q7gj5ziq6-python3.14-pynitrokey-0.13.0 \
  /nix/store/jc34bprad0r0f19jamv14sp6xr0kqjgg-python3.14-pynitrokey-0.13.0-dist \
  /nix/store/lhwv7zyn62l3fmmi13if2g9yd1k19xsd-python3.13-pynitrokey-0.13.0 \
  /nix/store/is1vkfqpywv1wyii83a08797l1x2w2h2-python3.14-pynitrokey-0.13.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/y5vm9zxl743393g6ng9g6sygr6v0z7wq-python3.14-pynitrokey-0.13.0-dist \
  /nix/store/5alnqnlahgyn5hhbn9qq73gf7j2qjrhx-python3.13-pynitrokey-0.13.0 \
  /nix/store/8in3l3b0a2zh5x3j4kmdc9ml5f5lk18p-python3.13-pynitrokey-0.13.0-dist \
  /nix/store/2mn9v8acrvpzym5qdi3hm9pf8iicjhxh-python3.14-pynitrokey-0.13.0 \
  /nix/store/z6g9ks92kly882xlf457gj50dpjqvfh3-python3.14-pynitrokey-0.13.0-dist \
  /nix/store/qb9rmbslyh7mavhfka5grfgr6dlqsvvg-python3.14-pynitrokey-0.13.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- pynitrokey
- python313Packages.pynitrokey
- python314Packages.pynitrokey

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- pynitrokey
- python313Packages.pynitrokey
- python314Packages.pynitrokey

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- pynitrokey
- python313Packages.pynitrokey
- python314Packages.pynitrokey
