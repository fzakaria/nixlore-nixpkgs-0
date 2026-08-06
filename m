From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2026.2 -> 2026.3
Date: Thu, 06 Aug 2026 14:54:44 +0000
Message-ID: <549871.c5206424454@nixpkgs.nixlore.dev>
In-Reply-To: <549871@nixpkgs.nixlore.dev>
References: <549871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549871#issuecomment-5206424454
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549871`
Commit: [`5c75ff8458aec175c87e27eda61689da2f4aefd0`](https://github.com/NixOS/nixpkgs/commit/5c75ff8458aec175c87e27eda61689da2f4aefd0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c75ff8458aec175c87e27eda61689da2f4aefd0..pull/549871/head))
Merge: [`842d12fb9c34026f7a5765eace96ac07e0e18454`](https://github.com/NixOS/nixpkgs/commit/842d12fb9c34026f7a5765eace96ac07e0e18454)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31107370544/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/v85csiy8gfb6caw8r7jzjz8s6zhq5v3x-gromacs-2026.3-man \
  /nix/store/qhmyck8gd07yzy0xg3mdms5b1zkid6nc-gromacs-2026.3-man \
  /nix/store/cp68bygx907l8k0sss548xjzsls2pjnk-gromacs-2026.3-man \
  /nix/store/2b9fyl3pjw533n2mz2427idljysp4rry-gromacs-2026.3-man \
  /nix/store/h6nvqw1scn873fgyqc95cwk3vcb7kqx7-gromacs-2026.3-dev \
  /nix/store/d4ndl7g5gjafdig278chkx8b4ckwhksv-gromacs-2026.3 \
  /nix/store/pav05b7r8jd05qabr19fd7mpcnyz0cki-gromacs-2026.3-dev \
  /nix/store/hi8akrwd5s5d42rfd6fjc3v84cbcxvag-gromacs-2026.3 \
  /nix/store/fd09l4bnfhjfvj6x6abwfwqqg0c0kj7r-gromacs-2026.3-dev \
  /nix/store/s4dy1hylnals3x5xsan40vaqjp8q1xs4-gromacs-2026.3-dev \
  /nix/store/cg2y73n6h81bf53syminca3lygh53jg9-gromacs-2026.3-man \
  /nix/store/1jx3nfwmwv7s95zmwr61cral5rys679q-gromacs-2026.3 \
  /nix/store/i40rd1rj9qkllfj7jfg1fbx7vpl4aja2-gromacs-2026.3 \
  /nix/store/xamjvrfqfy94x30rgjf1q22zgvib1sll-gromacs-2026.3-dev \
  /nix/store/p7k59d872ghgk5zh29mmxqfhn2gfn097-gromacs-2026.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zsdzfjgvfr62h84jc5d57rp4g3mhggf2-gromacs-2026.3-dev \
  /nix/store/867r8niaix52zbiphw14zwcqbh9122ri-gromacs-2026.3 \
  /nix/store/j685bdr9hri20fpmxadnc1jnc588l60c-gromacs-2026.3-dev \
  /nix/store/pwqgiifng29frrdw7zi8f50m0hn7gr37-gromacs-2026.3-man \
  /nix/store/llcjdd6m40aakhxlf1jz99bfp0zdsrpg-gromacs-2026.3-man \
  /nix/store/mj174y8sbaam296bd14zvi1pcnapm7x7-gromacs-2026.3-dev \
  /nix/store/s4mswgyb9n7adi7hymx6hxaq808l3xbc-gromacs-2026.3-dev \
  /nix/store/kidy7zxb97f6v18yy6r2b9jgv249r9db-gromacs-2026.3-man \
  /nix/store/y0xa8jbd78hiwvm2vkky4rvlg03258p3-gromacs-2026.3-dev \
  /nix/store/yrvny2vm4vd9bwcfpfajbma29h4kj38v-gromacs-2026.3 \
  /nix/store/q296q1wj46vpncl27fwmx6vsvgwb7pzc-gromacs-2026.3 \
  /nix/store/81h0swp6qwcb07ww5lcacddx504riq95-gromacs-2026.3 \
  /nix/store/a7zyzh0q134hxdr1qqnqfzmjj9xfxrxl-gromacs-2026.3 \
  /nix/store/wdpj1mi08sp8i1vpf7mn11jg4kaf2iiz-gromacs-2026.3-man \
  /nix/store/kr7gja60npznjnjvmwwhs4l2p7nipl47-gromacs-2026.3-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wj1m52f0a1yradmj9mnya9iycphf7mig-gromacs-2026.3-dev \
  /nix/store/hd5yx0x6b231szxs59dd1hzigpxq4z91-gromacs-2026.3-man \
  /nix/store/h4lz53ayaxh70dals9mr2k4agdkiyk6f-gromacs-2026.3-dev \
  /nix/store/lpzq4ivrzd0f5rns1zdfzdd6dx48jbr6-gromacs-2026.3-dev \
  /nix/store/ivps424i3zimmjz6m1fldbdwjkl2vh35-gromacs-2026.3 \
  /nix/store/m0zg1fmgcqnzd44gj93lwpibhvlqcxd4-gromacs-2026.3-dev \
  /nix/store/yn7vqm68rv017qrrgv1a2042wxw8gkqx-gromacs-2026.3 \
  /nix/store/slvpb52r2kjik5r7b6xqg99a0r14lll7-gromacs-2026.3-man \
  /nix/store/sgsiws0bkpl1a6lvw33jjpcyxdh5vja3-gromacs-2026.3 \
  /nix/store/ai84mmfjfdbdisv54yywwgwrgy6nwsdg-gromacs-2026.3-man \
  /nix/store/ys7g2nvx432vrzpangxw6k2pn7r46n4l-gromacs-2026.3-man \
  /nix/store/rbd23hv45v04zx6pgcjchifap8rsxzhz-gromacs-2026.3
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- gromacs
- gromacsCudaMpi
- gromacsDouble
- gromacsDoubleMpi
- gromacsMpi

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- gromacs
- gromacsCudaMpi
- gromacsDouble
- gromacsDoubleMpi
- gromacsMpi

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- gromacs
- gromacsDouble
- gromacsDoubleMpi
- gromacsMpi
