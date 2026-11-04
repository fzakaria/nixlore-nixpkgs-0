From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.execnb: 0.3.2 -> 0.3.4
Date: Wed, 04 Nov 2026 09:01:00 +0000
Message-ID: <508957.c6626872978@nixpkgs.nixlore.dev>
In-Reply-To: <508957@nixpkgs.nixlore.dev>
References: <508957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508957#issuecomment-6626872978
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 508957`
Commit: [`2a757031d2bb7949b1c0e55e7531894437510fc3`](https://github.com/NixOS/nixpkgs/commit/2a757031d2bb7949b1c0e55e7531894437510fc3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a757031d2bb7949b1c0e55e7531894437510fc3..pull/508957/head))
Merge: [`ad695cfd0117a3e4f4712695fa70f1e54dc44076`](https://github.com/NixOS/nixpkgs/commit/ad695cfd0117a3e4f4712695fa70f1e54dc44076)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41803317846/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sk27q4cvrvj66jf7ga2bbnf2wc6x44q6-python3.13-nbdev-3.3.12 \
  /nix/store/bjrniga9iziwzdqnsf34a4w1gbj570hi-python3.13-execnb-0.3.4 \
  /nix/store/77r0iqwh5ywk9rd8s4a6hwv4b2rv78qh-python3.13-nbdev-3.3.12-dist \
  /nix/store/jyn4p3svdqc0f4icvd6xxvlmcg6ways1-python3.14-execnb-0.3.4-dist \
  /nix/store/mgzpl4583ga5z067n8fldsyr6mpvgnvm-python3.14-nbdev-3.3.12-dist \
  /nix/store/qax773w5nrrzwaiw1743312qb0jfl7qy-python3.14-nbdev-3.3.12 \
  /nix/store/imbwiyjhkhal44drffx37wflgh5amy7c-python3.13-execnb-0.3.4-dist \
  /nix/store/i1irl39fihlq36xiirvlafvbl3akill5-python3.14-execnb-0.3.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lj3frk7qm9rcwrb4c8dsfwp80ydlqwyd-python3.14-execnb-0.3.4 \
  /nix/store/igd5gr6h38r77j4d1iwxsnwy62nzpgaz-python3.14-nbdev-3.3.12-dist \
  /nix/store/mj6jmrkgnb1dnrvjyy4dyi16ndgwgps3-python3.14-nbdev-3.3.12 \
  /nix/store/lw6831bq6lrj73f49liwrq3b93bshl9c-python3.13-nbdev-3.3.12-dist \
  /nix/store/jr4v4gmd9y5nb3np63jkyrk8bnhk8vrz-python3.13-execnb-0.3.4-dist \
  /nix/store/1qhcj9kqsj5mg750q9zwjsna1938jxh5-python3.13-execnb-0.3.4 \
  /nix/store/h06mjkr81cfxh25hdh85zkvzhwz2md50-python3.14-execnb-0.3.4-dist \
  /nix/store/vvq73a49v82f8452ak5a3x1lqpa81s0a-python3.13-nbdev-3.3.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8bzbwgjwfyknx2v3r9lmbzmkxvvdwrij-python3.13-execnb-0.3.4-dist \
  /nix/store/hihnn7y90hbif7kxrvgriawg5rhhc6bw-python3.14-nbdev-3.3.12-dist \
  /nix/store/xwfncyi95342ai8jfq3j19dsiqp594hf-python3.14-nbdev-3.3.12 \
  /nix/store/xk1i913h370ikcda1r62qmk7dsjbplyw-python3.14-execnb-0.3.4-dist \
  /nix/store/p2v79sv0dh2ranacajw3xw8lbxi7vg8h-python3.13-nbdev-3.3.12-dist \
  /nix/store/v4fp26mzy8ph4vx2qxv70cyjilnygg71-python3.14-execnb-0.3.4 \
  /nix/store/5g8ypq4brp01fpdcgkcxh01v3wxmpca1-python3.13-nbdev-3.3.12 \
  /nix/store/5wsmnlc9xysaf9fnwgr03550h3n4xqjx-python3.13-execnb-0.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.execnb
- python313Packages.execnb
- python313Packages.nbdev
- python314Packages.nbdev

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.execnb
- python314Packages.execnb
- python314Packages.nbdev
- python313Packages.nbdev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.execnb
- python313Packages.nbdev
- python314Packages.execnb
- python314Packages.nbdev
