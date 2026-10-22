From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-ocaml: 0.25.0 -> 0.26.0
Date: Thu, 22 Oct 2026 18:16:22 +0000
Message-ID: <562982.c6347963365@nixpkgs.nixlore.dev>
In-Reply-To: <562982@nixpkgs.nixlore.dev>
References: <562982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562982#issuecomment-6347963365
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562982`
Commit: [`fa34d98bfb772856e0d2d3c851aa60cfd0dc0033`](https://github.com/NixOS/nixpkgs/commit/fa34d98bfb772856e0d2d3c851aa60cfd0dc0033) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa34d98bfb772856e0d2d3c851aa60cfd0dc0033..pull/562982/head))
Merge: [`3443cbd60edd7e687bf767885d2bb1619b817423`](https://github.com/NixOS/nixpkgs/commit/3443cbd60edd7e687bf767885d2bb1619b817423)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39826692498/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6szp7svjyf6kjkalcgi61fm3dbr3qzdl-evil-helix-20250915 \
  /nix/store/jynd357afa3zzvihb79x2bvp6qgkcyym-helix-25.07.1 \
  /nix/store/zx485vb0hydkgz04qdqzax866f9rcw4f-python3.14-tree-sitter-ocaml-0.26.0-dist \
  /nix/store/45f57fs3nqrcaqmq9536x8k6m94i87zf-python3.13-tree-sitter-ocaml-0.26.0 \
  /nix/store/4prz71z5qn0s6p7xivl2x91yzynshqfl-tree-sitter-ocaml-0.26.0 \
  /nix/store/n90mnigngvn4nk74jgzrpx8jclij8mjk-steelix-0-unstable-2026-10-18 \
  /nix/store/k4p3ql6ax3y97bbv300qy6a6lf3skzbf-tree-sitter-ocaml_interface-0.24.2 \
  /nix/store/lzbaxkdlaa3p6lgv7mcfraw5khz8dzrk-python3.14-tree-sitter-ocaml-0.26.0 \
  /nix/store/9zffrr9s03ylh12ypfshfdczprk1j67q-python3.13-tree-sitter-ocaml-interface-0.24.2 \
  /nix/store/fav47ijqqmafq7v6yahfkq2j3lq3klk5-python3.13-tree-sitter-ocaml-interface-0.24.2-dist \
  /nix/store/1hh6b7ycv95s26jr48x2wcwj0qmll6rl-python3.14-tree-sitter-ocaml-interface-0.24.2-dist \
  /nix/store/84hrdmvbak18af5wrma864nfq12bjv6a-diffsitter-0.8.4 \
  /nix/store/vnppnypkwfdwdhjww78s57w8l6l8jrw6-python3.14-tree-sitter-ocaml-interface-0.24.2 \
  /nix/store/w79rk4iffdph04rrwpdyn47gc4b1pmsf-python3.13-tree-sitter-ocaml-0.26.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x6cp2lw8xpvcz1hbqqb6i3hy6r7q9pwn-python3.13-tree-sitter-ocaml-interface-0.24.2-dist \
  /nix/store/z36makczvpscj4jmf57zy71h830sn3l0-python3.13-tree-sitter-ocaml-0.26.0 \
  /nix/store/dfl63rlw4rrnv13dh3nsf7g528qxcgcf-steelix-0-unstable-2026-10-18 \
  /nix/store/31mmgmjw1bnwcjcklvv067rxhf33s0mv-python3.14-tree-sitter-ocaml-0.26.0 \
  /nix/store/z5jr89l2sr80a61sx46ch17xg07gpc6b-python3.14-tree-sitter-ocaml-0.26.0-dist \
  /nix/store/6sbf5xj0wsyq8l70hp946m4m0npgbycy-diffsitter-0.8.4 \
  /nix/store/4dxqvq7k077qmq9mwcsaabkyncvldiig-evil-helix-20250915 \
  /nix/store/dly73bqrpgjmjfvgjjnwriq6s7dyxvpg-tree-sitter-ocaml-0.26.0 \
  /nix/store/ckby723abb3jf05a0sx38i5yd9ad2j1l-python3.14-tree-sitter-ocaml-interface-0.24.2-dist \
  /nix/store/5x1pmhdp8by1c9cs634r0k2jx2ly49kh-helix-25.07.1 \
  /nix/store/4fdzljx167lxphiym6wsd8y3qiv1gzvy-python3.13-tree-sitter-ocaml-interface-0.24.2 \
  /nix/store/isaqia7kxm7x8qdh302p4grdpkrzr98v-python3.13-tree-sitter-ocaml-0.26.0-dist \
  /nix/store/8wqxpnvkvb2wd9mm2ks5asq8ralv58sk-python3.14-tree-sitter-ocaml-interface-0.24.2 \
  /nix/store/c3y0klkq37jd7h547341vy65x73kb5pn-tree-sitter-ocaml_interface-0.24.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wjn54wxclyg69hjavdnis0f7qrcb8zqn-python3.14-tree-sitter-ocaml-0.26.0-dist \
  /nix/store/p2qlpdj2ynnqqj5kg2m0z73vxph36xg5-helix-25.07.1 \
  /nix/store/bn1a92hq8lgrx3vyxqd6bf5w5ks3xvsb-steelix-0-unstable-2026-10-18 \
  /nix/store/2m6yjmdd9kixqnicydfsf9f9hs9fhmbn-evil-helix-20250915 \
  /nix/store/prcsi17cm5dlhbwxxdkch9f2z25vfr1i-python3.13-tree-sitter-ocaml-interface-0.24.2 \
  /nix/store/k28m8zdgcsq68dw50y8v9nf9p62fifal-diffsitter-0.8.4 \
  /nix/store/p815kcfdlpa9ywdrqi7c9aggrszw85sx-python3.14-tree-sitter-ocaml-0.26.0 \
  /nix/store/gpdq2grzikaydk35f55rpin0iiy02hz2-python3.14-tree-sitter-ocaml-interface-0.24.2-dist \
  /nix/store/w39c14zyqi0sjhnj5m8q9kfkn1m9hghm-python3.13-tree-sitter-ocaml-0.26.0 \
  /nix/store/rj1y70kk86saa8p1qgjrcjxfrzmi93av-python3.13-tree-sitter-ocaml-interface-0.24.2-dist \
  /nix/store/0m8kgryqlvixyhyx7ff5zbag5acn0g05-tree-sitter-ocaml-0.26.0 \
  /nix/store/9qsq3fqz7l3vax86hfwx1036v8nml37n-python3.13-tree-sitter-ocaml-0.26.0-dist \
  /nix/store/s1i0yk5p11rysn8jal0209p6vwfgdbj9-python3.14-tree-sitter-ocaml-interface-0.24.2 \
  /nix/store/d76ay6z487dxm6j5p35rc1gfplyv35vq-tree-sitter-ocaml_interface-0.24.2
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- helix
- evil-helix
- diffsitter
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- tree-sitter-grammars.tree-sitter-ocaml
- tree-sitter-grammars.tree-sitter-ocaml-interface
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml
- steelix

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- helix
- evil-helix
- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- tree-sitter-grammars.tree-sitter-ocaml
- tree-sitter-grammars.tree-sitter-ocaml-interface
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- steelix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- steelix
- tree-sitter-grammars.tree-sitter-ocaml
- tree-sitter-grammars.tree-sitter-ocaml-interface
