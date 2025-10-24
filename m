From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: 0.13.1 -> 0.14.0
Date: Fri, 24 Oct 2025 18:21:29 +0000
Message-ID: <450677.c3444361783@nixpkgs.nixlore.dev>
In-Reply-To: <450677@nixpkgs.nixlore.dev>
References: <450677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450677#issuecomment-3444361783
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450677`
Commit: [`3b63975e4cfdec14118a1b7e2527614269ccfd93`](https://github.com/NixOS/nixpkgs/commit/3b63975e4cfdec14118a1b7e2527614269ccfd93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b63975e4cfdec14118a1b7e2527614269ccfd93..pull/450677/head))
Merge: [`553f28162bdf6c902b70ab953934866ae8c18e66`](https://github.com/NixOS/nixpkgs/commit/553f28162bdf6c902b70ab953934866ae8c18e66)

Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/18785721858

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450677-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/iq7mrj8z2cpdjs5p30v3ji6ba9s3f320-python3.12-mpl-typst-0.2.1 \
  /nix/store/s8mn0z9qkv34a1zdd7i8pk08v6h13lli-python3.12-mpl-typst-0.2.1-dist \
  /nix/store/4cyjw3xmsdcd3wx5yjyhdvnzcidjrafn-python3.13-mpl-typst-0.2.1 \
  /nix/store/3bzjkd9q96z1655xwj4ns75lw3icingc-python3.13-mpl-typst-0.2.1-dist \
  /nix/store/vnyws5q75158yxfwjplsigf46y6axkq4-quarto-1.7.34 \
  /nix/store/lv150dzwyd7d75qqcis9gg5khimyfcvq-quarto-1.7.34 \
  /nix/store/6dn0k4jkc2fmby51dcxwc8pna0dvws7w-RStudio-2025.09.1+401 \
  /nix/store/bzdgqa2fa69fsf34kky7cvivlliw6kd4-RStudio-2025.09.1+401 \
  /nix/store/pyr3cpxfyhsb3fy86jn99vjvv3bqdbj7-RStudio-2025.09.1+401-wrapper \
  /nix/store/fcmpdhri71ayw89b3m1szsp86dv74j1f-RStudio-2025.09.1+401-wrapper \
  /nix/store/r2h2mk3sw1wnsksf8f6np70r552q03gh-typst-live-0.8.0 \
  /nix/store/z3i1kcdl9p2jhqpx3a41sm00dh80addx-typst-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450677-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/q95amix98bi2gf1v0g5dv2y27p02zn1w-python3.12-mpl-typst-0.2.1 \
  /nix/store/py94jds3zljg1mxy400mnynby4sf3l9n-python3.12-mpl-typst-0.2.1-dist \
  /nix/store/dwslh8y0mg6wzsxxrq86v08n5lgzgxgf-python3.13-mpl-typst-0.2.1 \
  /nix/store/kghpqq5bsrsacxz4i2i08220bh4bsqrs-python3.13-mpl-typst-0.2.1-dist \
  /nix/store/gn5h49aznksm7sxbx40ai9qw2zxq823n-quarto-1.7.34 \
  /nix/store/7h8mg4zkwp32kggw4jnlcfksavqvn54q-quarto-1.7.34 \
  /nix/store/j9nvjm4liz57bnrrx4gmc9x28zja9f4a-RStudio-2025.09.1+401 \
  /nix/store/z12d1idc2gg9154016p0hsmfd5yf95fa-RStudio-2025.09.1+401 \
  /nix/store/nn87dg7zi0k8rmpidq6zng6lafsyw7v7-RStudio-2025.09.1+401-wrapper \
  /nix/store/3fdmpla4z092aq75azdjsa882wg16d4v-RStudio-2025.09.1+401-wrapper \
  /nix/store/j7yr8zs135yxjk9f5sa8vpm9bmp267gv-typst-0.14.0 \
  /nix/store/4g7p5fgqw2yy8bgcgq5yilgzm3axfidp-typst-live-0.8.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-450677-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/hjvmaqfq3lsjbr7f14d9r0j9ymlgjdfr-python3.12-mpl-typst-0.2.1 \
  /nix/store/4w56400c9dhvy9ilaswij49w1wwnlg33-python3.12-mpl-typst-0.2.1-dist \
  /nix/store/9pp0bmkn4dghn3ydp6g7lwn4y5is33q5-python3.13-mpl-typst-0.2.1 \
  /nix/store/nhfk475h9s5ddbnbbw2aprp7glb110p5-python3.13-mpl-typst-0.2.1-dist \
  /nix/store/gdhv4k100ck47rmzsnnd27klqyqdsm8s-quarto-1.7.34 \
  /nix/store/0qjrs0d71lf0y3zz3q9hn3pd2zzfm3nc-quarto-1.7.34 \
  /nix/store/z7zwwdck8r12cpph19xfvakrkn10q3am-RStudio-2025.09.1+401 \
  /nix/store/8a08lp6rh0ddlm8q8zbqvyf7m0lcl4da-RStudio-2025.09.1+401-wrapper \
  /nix/store/c249r465yivldvblgzcs7aa4lv3s2br4-typst-live-0.8.0 \
  /nix/store/csb7rvndy5z6yij8mxpfc8pf8m97n196-typst-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-450677-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/6fsw4jhla6wkmnv2m85s4grclsz3mwa0-python3.12-mpl-typst-0.2.1 \
  /nix/store/kxjx595viwnlcdrphshzgcvcc9r8b2yd-python3.12-mpl-typst-0.2.1-dist \
  /nix/store/9zsragy2l85vxamc780a01xl7a7l4h5s-python3.13-mpl-typst-0.2.1 \
  /nix/store/y410j2xgsz1ijvl5l1hkg0ihsx4vsfz7-python3.13-mpl-typst-0.2.1-dist \
  /nix/store/xp2q6jfamm4cr2ky0fy28m5a9n8w547h-quarto-1.7.34 \
  /nix/store/2rfjryhl2y9130a99kn5hm3pslmymyag-quarto-1.7.34 \
  /nix/store/c3069v0jx0cknljh1sdq5h417njlh43h-RStudio-2025.09.1+401 \
  /nix/store/afzyk2gb0zf94mwzyrr4632mp1b0g3wq-RStudio-2025.09.1+401-wrapper \
  /nix/store/57ifigq82g1pd2rsyy4i4kknxb0z3haf-typst-0.14.0 \
  /nix/store/lpd9q0cw1zbpjh20phzw5cxkmab654y7-typst-live-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- typst
- typst-live

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- typst
- typst-live

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- typst
- typst-live

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- typst
- typst-live
