From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.multimethod: 2.0.2 -> 2.1
Date: Fri, 23 Oct 2026 16:09:21 +0000
Message-ID: <547539.c6369284983@nixpkgs.nixlore.dev>
In-Reply-To: <547539@nixpkgs.nixlore.dev>
References: <547539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547539#issuecomment-6369284983
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547539`
Commit: [`82c534a1520d25ad1f6604af4f6e31af343dfcee`](https://github.com/NixOS/nixpkgs/commit/82c534a1520d25ad1f6604af4f6e31af343dfcee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82c534a1520d25ad1f6604af4f6e31af343dfcee..pull/547539/head))
Merge: [`f3c182d19002845da28d9ec60c2ea1600ea2e460`](https://github.com/NixOS/nixpkgs/commit/f3c182d19002845da28d9ec60c2ea1600ea2e460)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39972653455/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nq9cg3l0c7ikhlgprqvs7bpcrb8fzf5x-python3.14-woodblock-0.1.7-dist \
  /nix/store/686jpivgrqa3ks3xya1agii4y44pl6sb-python3.13-beetcamp-0.24.3-dist \
  /nix/store/9wmmqykq3nps4b2pk4qyl4v98f9ryya6-python3.14-beetcamp-0.24.3 \
  /nix/store/vl32cm8d8iys989hkpqr9wapx7qq9gwi-python3.14-visions-0.8.2 \
  /nix/store/zfxwnklivrv9640yvfc5ninv8088hwm5-python3.13-multimethod-2.1 \
  /nix/store/4ypsyd4zw4kk8wf3wbh77jhphbcx5b02-python3.13-multimethod-2.1-dist \
  /nix/store/jq3nq73zq9jjlq6l87m6rwdjz464sg6m-python3.13-woodblock-0.1.7 \
  /nix/store/pr3zxn6kflg5z66dca7wsmc2p5drm561-python3.14-woodblock-0.1.7 \
  /nix/store/q488360i0i8ib9c0lnjnr8sjpfshvv0f-python3.14-visions-0.8.2-dist \
  /nix/store/88wfakac4fkjlwfq1z1cyxrgpw35p4s7-python3.13-rich-tables-0.10.0-dist \
  /nix/store/5m2v94gn8ad77aw3s4ivphiwn7qdzhci-python3.14-rich-tables-0.10.0 \
  /nix/store/clhyd6xq03n44f35nyk00y4q99f3ld4f-python3.13-visions-0.8.2 \
  /nix/store/aiixbn30h87865znx48dr8z7xxm6fr30-python3.14-beetcamp-0.24.3-dist \
  /nix/store/bngj2wp28qs84z2lyivbdicn4jp5fba0-python3.14-multimethod-2.1 \
  /nix/store/bcr34qi87h667r8ak3sj6kgi7ks5ikk8-python3.14-rich-tables-0.10.0-dist \
  /nix/store/v1p58fw02vn61xlm67cjwm6dsvbbfcjm-python3.13-rich-tables-0.10.0 \
  /nix/store/36vnxsxgjs03dhysjg0jhid9wmzhwngz-python3.13-beetcamp-0.24.3 \
  /nix/store/sl2q766kb6kv841kx16p3549i62n2bl6-python3.14-multimethod-2.1-dist \
  /nix/store/983b4acqb0ingjcsjs1910zpsbd39xsc-python3.13-woodblock-0.1.7-dist \
  /nix/store/jgkz2apgwassw3mnny5cvk8bcfla7dk9-python3.13-visions-0.8.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9r4phyw7ys4ri9s1sjqz7ynmkx9lwd1k-python3.13-multimethod-2.1-dist \
  /nix/store/l5k68cdxwpz0bcj7iccs1nflha4agf48-python3.13-multimethod-2.1 \
  /nix/store/94wnkmksljn1hrg1jci054n01bmnd6ck-python3.14-woodblock-0.1.7 \
  /nix/store/q98g7dijjqhprkvpwnqx4r98c4l08dc5-python3.13-woodblock-0.1.7 \
  /nix/store/q7gz47x6d1c0vaxrxgj4qkx04506lhd1-python3.14-beetcamp-0.24.3 \
  /nix/store/nnrj033vsm3ipz4gl2wwh8amn6jkif81-python3.13-beetcamp-0.24.3 \
  /nix/store/da4w8ilslm8fvjypxzbx32aaxc8s0mg9-python3.14-multimethod-2.1 \
  /nix/store/pcwsvahlycvgxcxrqvh3w592lv39fpsp-python3.13-beetcamp-0.24.3-dist \
  /nix/store/xda5f6ss435ws54lyd9kdn0lbn8w8mj6-python3.13-rich-tables-0.10.0 \
  /nix/store/gqkcnil2c17l0ncxwmga2800xjc9lb7d-python3.14-multimethod-2.1-dist \
  /nix/store/mcgc8cwpvzhdm7h1dkf7v7xjys8629m2-python3.14-beetcamp-0.24.3-dist \
  /nix/store/5fnaqcs2ji1cf4fnzxfswwsz1n6vb62j-python3.13-visions-0.8.2 \
  /nix/store/kvidv8f7xjvnhk273i09cjq30a9v5324-python3.14-woodblock-0.1.7-dist \
  /nix/store/x6nnfsix4qvn35bqr31rcx3msyj6rjrm-python3.13-rich-tables-0.10.0-dist \
  /nix/store/bn9y86w8dns38mmxc0891chxdr94snh7-python3.14-visions-0.8.2 \
  /nix/store/x3hyc5n2w7a5wd1ha256imws7655j792-python3.13-woodblock-0.1.7-dist \
  /nix/store/95g8qz313vdnilqj3sfsblx8knl2dq6n-python3.13-visions-0.8.2-dist \
  /nix/store/36qylqs1rxsji48a7aw5pnspw88938c5-python3.14-rich-tables-0.10.0-dist \
  /nix/store/pvsjfdniwh6pdfwhrajjszdpnixdlsz5-python3.14-rich-tables-0.10.0 \
  /nix/store/dbdfs6nh4xl882yqkcpxvjk8x24hj5wc-python3.14-visions-0.8.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/37rkzm5srln859f9bbaw2hcn7fw593cf-python3.13-multimethod-2.1 \
  /nix/store/ilkq121vaycvhz7bpaafc7bvjkpviv0l-python3.14-multimethod-2.1-dist \
  /nix/store/n775idjd8bs1qd91hwsi8j4yzc3cik1q-python3.14-multimethod-2.1 \
  /nix/store/jxzv996z9pwhhh8m4fndfhfmhhf64hxb-python3.13-multimethod-2.1-dist \
  /nix/store/m3458amam8m6447gvxlpl2linva1kyfk-python3.14-beetcamp-0.24.3 \
  /nix/store/i415rbwpbhi04br3l7g0ilys0gg8sd9a-python3.14-beetcamp-0.24.3-dist \
  /nix/store/rgvfyp9f4k1prlyjjp6nbkszl5sjnlv1-python3.14-woodblock-0.1.7-dist \
  /nix/store/6lvpr2kaswwdxh2d1gc3vx38q95a8gpa-python3.13-beetcamp-0.24.3-dist \
  /nix/store/ha5n2rvcs6czpwkvliwsi88bxiskp3v8-python3.13-woodblock-0.1.7-dist \
  /nix/store/k26g3y5q8k59s291dxyhshjjz1ahavdg-python3.14-visions-0.8.2-dist \
  /nix/store/3slwiw9mva6hgqj8a4q66db3qn42pl0r-python3.13-rich-tables-0.10.0 \
  /nix/store/723a0f2jg1n9dkazbv76hg2jb4c38wgb-python3.13-woodblock-0.1.7 \
  /nix/store/dza6zmpbgkq4n4b8j9g17f19cq944dmg-python3.13-visions-0.8.2 \
  /nix/store/0zhshnl6mi6x7q73jnjfir4w4nvjyzir-python3.13-visions-0.8.2-dist \
  /nix/store/38h3c4yikwr19bczr7lfq458c33wpcac-python3.14-rich-tables-0.10.0-dist \
  /nix/store/k5gdls3vml3i6q0q41s22hcb7a1i4qb9-python3.13-beetcamp-0.24.3 \
  /nix/store/dx22wxma502ynbslzhsmx2vxpdlybqss-python3.13-rich-tables-0.10.0-dist \
  /nix/store/w9iry10wf70fvip31sc4gzpx43aiymmv-python3.14-visions-0.8.2 \
  /nix/store/k5wxp0ka6awmpq0j5rlscm30j0i1fsx1-python3.14-rich-tables-0.10.0 \
  /nix/store/84i0hldxamy7bgcmm38ybzcawfi9b49f-python3.14-woodblock-0.1.7
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.ydata-profiling

  :white_check_mark: 10 packages built:

- python313Packages.multimethod
- python313Packages.visions
- python313Packages.woodblock
- python313Packages.rich-tables
- python314Packages.multimethod
- python314Packages.rich-tables
- python314Packages.visions
- python314Packages.woodblock
- python313Packages.beetcamp
- python314Packages.beetcamp

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.ydata-profiling

  :white_check_mark: 10 packages built:

- python313Packages.multimethod
- python313Packages.visions
- python313Packages.woodblock
- python313Packages.rich-tables
- python314Packages.multimethod
- python314Packages.rich-tables
- python314Packages.visions
- python314Packages.woodblock
- python314Packages.beetcamp
- python313Packages.beetcamp

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.ydata-profiling

  :white_check_mark: 10 packages built:

- python313Packages.beetcamp
- python313Packages.multimethod
- python313Packages.rich-tables
- python313Packages.visions
- python313Packages.woodblock
- python314Packages.beetcamp
- python314Packages.multimethod
- python314Packages.rich-tables
- python314Packages.visions
- python314Packages.woodblock
