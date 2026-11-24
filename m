From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 5.7.1 -> 5.8.0
Date: Tue, 24 Nov 2026 22:22:20 +0000
Message-ID: <592442.c7146147567@nixpkgs.nixlore.dev>
In-Reply-To: <592442@nixpkgs.nixlore.dev>
References: <592442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592442#issuecomment-7146147567
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592442`
Commit: [`54d1a0458829c24349b1689aa1d6a32d7c00cff2`](https://github.com/NixOS/nixpkgs/commit/54d1a0458829c24349b1689aa1d6a32d7c00cff2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54d1a0458829c24349b1689aa1d6a32d7c00cff2..pull/592442/head))
Merge: [`f82070d2c5ffe78b30761d6fdfcd84de377f1874`](https://github.com/NixOS/nixpkgs/commit/f82070d2c5ffe78b30761d6fdfcd84de377f1874)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45495399487/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2xx65a2f64rdxc1znp96hgdnysj9xxbm-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/akqqp61mm5z3sj0w8d45a7y8c6w4xamb-docker-29.9.3 \
  /nix/store/drnh1bc6z330vcnqx1gry2yx51n34qyq-docker-language-server-0.20.1 \
  /nix/store/dr5ppx8mhd7qy0hy2p3jd80a3lpf5mcl-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/lr85b7z62w66rz5afcq8m425fk8wyfgq-fn-0.6.70 \
  /nix/store/d2jnbgqf1w31h541svamcf1zqbmh69wj-docker-29.9.3 \
  /nix/store/wm5m7f78kkailaqxns2wz58qb7amabnn-clickable-8.10.0 \
  /nix/store/4w5kiancl2xw3k1q2ycjvl4b44c6kj87-clickable-8.10.0-dist \
  /nix/store/q2vi04js5xvpbb5ng6xa5b9jjdkiixmq-snouty-0.11.0 \
  /nix/store/077zj846xg7i4kcxnzl4mcvbiz7yacrv-python3.14-langgraph-cli-0.4.43-dist \
  /nix/store/qdmf1kmnrz324mjix7nwsqsa1g4p2n4n-charliecloud-0.38 \
  /nix/store/lladrgvvxp3mh1yid4ynp9wlm28zq4b7-copacetic-0.14.2 \
  /nix/store/77f1wvszmlnp3d06fv2g9crr40s0bjhq-python3.13-langgraph-cli-0.4.43 \
  /nix/store/ml64rzzxyqccbdawmww3sp2lb02nmd64-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/ifn37781rxqi5i5k45mghcjpxdx03fks-python3.14-langgraph-cli-0.4.43 \
  /nix/store/kvfrrpnmk93p2n6q9pvjn06d9paf8kxq-winboat-0.9.2 \
  /nix/store/ha71mmksqvka37hmw4xnh5i8fsd89idm-docker-29.9.3-man \
  /nix/store/3zx18lylmal5gh8j3wsyvsxlnakashv5-gefyra-2.5.7 \
  /nix/store/indv2p3i6ikrlcabnrscdycj4r968yd8-docker-compose-5.8.0 \
  /nix/store/53rvad2f0688nr7gvra91s1si3ddb7rd-pipework-2017-08-22 \
  /nix/store/x4lmj6l16n8y2bwjr49yvdf2pq1aai73-devcontainer-0.90.0 \
  /nix/store/xnwda6imhag3xb3lvwazz9pnny88iyzz-arion-0.2.2.0-data \
  /nix/store/57iv60xabm7aws86qw56pzyfgshg4lbp-airlift-0.4.0-dist \
  /nix/store/3admkqmvb3k3py6jl9vyi9y4y0hl9hig-docker-sbom-0.7.0 \
  /nix/store/783991zbsj2ma4i0xzyrzrzxhaz0vzqa-colima-0.10.3 \
  /nix/store/b65bzq17kh79x4aldbvsc3wnmcsas26y-python3.14-langgraph-cli-0.4.43-dist \
  /nix/store/0kwpb13i5vr4s4qinppbx7gy1dqjzwmk-python3.14-langgraph-cli-0.4.43 \
  /nix/store/qbghp4qd7qmbi0g6jm8rp7czagd12xdi-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/n4ipxz2yfwl1xi799zpd3qxsj44rpcc1-airlift-0.4.0 \
  /nix/store/kzf358sn1gj56v7a12impgwy81bdz9ld-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/njk2c4pdb39s2qbdl2yjkc85j6944ag9-python3.13-langgraph-cli-0.4.43-dist \
  /nix/store/bszz2fyc3jwvw70zfw0202l697fbmhvd-wrkflw-0.8.0 \
  /nix/store/67rhzaxc2x8gbkx1crwilfzr1whvznyq-docker-29.9.3-man \
  /nix/store/4ixy7hjgl702wgc6z7z95rc508x7iqfp-docker-25.0.16 \
  /nix/store/8riiz3skb9pxqb8p76fp9aymdhpr2ik1-arion-0.2.2.0 \
  /nix/store/dvyfgjbqqi4304j6l2rwd0328xspwvp1-python3.14-jupyter-repo2docker-2025.12.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7fhwf822yxnw002kl9a6hn30193zcsik-docker-compose-5.8.0 \
  /nix/store/8v7p0z5izbyrsg8r7dki0hs3zadc779z-gefyra-2.5.7 \
  /nix/store/8l6dxflxwwp0qfngm01yznxc8i83c97b-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/8xf5w5b4712glif1sx9zb6wgrccjh696-copacetic-0.14.2 \
  /nix/store/70ki8kzqr64yq6c3c4x0vhbiw3nnfipp-clickable-8.10.0 \
  /nix/store/0nr2axicjs996738jxyckzlbxzl3bpkk-clickable-8.10.0-dist \
  /nix/store/pnrcx1jmkrl2nd6nam1wjbykvdxzaz4i-docker-29.9.3-man \
  /nix/store/kaxpq6419w1jn5rv67p712bg9vllyb51-snouty-0.11.0 \
  /nix/store/gf2w48cwqx3g5r3kwikz8sgnx7avwr97-python3.13-langgraph-cli-0.4.43 \
  /nix/store/3q2b71kl07rr4da10ci0q1ixnx6drpn9-python3.14-langgraph-cli-0.4.43-dist \
  /nix/store/h2xdff4lz5vxwisrfsgi5pc51j3w7qh2-docker-29.9.3-man \
  /nix/store/wqmj95vyjwmp295hh87nnw5h1q5n9zah-airlift-0.4.0-dist \
  /nix/store/qk458gqk52f0rjx1g58dxfccs42fhwca-charliecloud-0.38 \
  /nix/store/jwgyjchr1nwgxvvrdg28a7ws88mfcdng-docker-sbom-0.7.0 \
  /nix/store/8z6j8m872r2s5b39dsdhxkbwmaaqgy16-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/375ci5vxakf3z2r1m315nbl5y3za43mj-arion-0.2.2.0-data \
  /nix/store/fa6sa0c805x0swxfhf7rvva51l62bs7k-airlift-0.4.0 \
  /nix/store/d1lwq37il661h952vnjzq1z1qhcx0s74-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/y1hrm158phqs3hm1y92myxr7lx0a4qkb-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/a26bf4f4f6vrbm42ngi6lih53jsv1dyx-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/0893p22hrz2rcjp1xaa60a8bdcz0mgls-devcontainer-0.90.0 \
  /nix/store/9vmawvjabm8x784wbjyh60dxfadisyqv-python3.13-langgraph-cli-0.4.43-dist \
  /nix/store/hcjr1jrfrv4w030075zcfxh6fywzbh5b-pipework-2017-08-22 \
  /nix/store/v6r93809vc84dvqgw6r9paqb92ckk9y7-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/40ccyazf9f9mh8p8xysifn0n4rswd3yk-docker-language-server-0.20.1 \
  /nix/store/hlm2ld79ggw4p6vl3wam2g54d0askmjl-python3.14-langgraph-cli-0.4.43 \
  /nix/store/9lcq02dpd8jld5qzmp4185gqrg6hbyv2-colima-0.10.3 \
  /nix/store/bsdvazs0w3h9w4s17yb52300far64524-docker-29.9.3 \
  /nix/store/jxmn05v83qx492dr09a1x6h1z3hc70b7-wrkflw-0.8.0 \
  /nix/store/lxv96bbldql6lp709smkgx7b1776zrnq-python3.14-langgraph-cli-0.4.43 \
  /nix/store/nnjdlfc9l9ifv9qnd7jhkrvadlkma3pi-arion-0.2.2.0 \
  /nix/store/r6xwh5jhjpw6bxpxapli9vmqzj49zrwa-fn-0.6.70 \
  /nix/store/digh9sai26p82hdfaaq22s59xgan5iyf-docker-29.9.3 \
  /nix/store/ik9ygndmimsrnsymp88p0yhsca78xs82-python3.14-langgraph-cli-0.4.43-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zvi0ydn3wai21j7s0lf8nrc7g79gzrk7-docker-29.9.3 \
  /nix/store/y4h9f51i9lr6xld504qc0gwh51lw4n21-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/mx3c73s7j28mvnyk9jbg9bg9c6h3qnry-docker-language-server-0.20.1 \
  /nix/store/v9j8lamymxbnywilp9kj15yaaa8w1bkj-docker-29.9.3-man \
  /nix/store/x79rcqa03zqqqbagjwd22fza0jwac0qk-airlift-0.4.0-dist \
  /nix/store/lbdhg6j6c0m3hdqhdyv0lbn7m9jzkmdj-python3.14-langgraph-cli-0.4.43 \
  /nix/store/kaj5gs949hbjymi9j2iqwaj6hi6yzh53-python3.13-langgraph-cli-0.4.43 \
  /nix/store/zm3j6fp0k64rygr2b0bvf5zpny7fbvjp-python3.14-langgraph-cli-0.4.43 \
  /nix/store/zyrvy1sy9xbj7r9iakw1iy9w4ijgmld2-python3.14-langgraph-cli-0.4.43-dist \
  /nix/store/gx17n0r263vfwjwnr1wj7axgcq9zqa0d-airlift-0.4.0 \
  /nix/store/3sy4jwqa3ga9kyc2jslm6cdppw6k68cw-python3.13-langgraph-cli-0.4.43-dist \
  /nix/store/58sprwd619zi978k3zv87xzkvmgx734y-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/g4qzcazvn198kqhgnzvjnwsq2bizv8ln-arion-0.2.2.0-data \
  /nix/store/qqx9xjjwm75hgar779h53lfcswgfhsd0-python3.14-langgraph-cli-0.4.43-dist \
  /nix/store/qjf23md57k04r4y1xxrqs3h19rkmgp69-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/i9jsg6f9h9hqdlzk6ic2w8v7i1an6jr0-docker-sbom-0.7.0 \
  /nix/store/jzcf8prznmj98pii92w4xrsylmvndm2m-docker-compose-5.8.0 \
  /nix/store/asfdwjdhw7b7a6d7n94hb1hsmax44p03-copacetic-0.14.2 \
  /nix/store/nm0xl5spz52ifm1r7mnydlq13krmgx21-clickable-8.10.0-dist \
  /nix/store/d09q7f3bbpqik5fy70w9mira1gpwihql-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/hcbq9jf5q1l6687bikpc33khaqg1indd-clickable-8.10.0 \
  /nix/store/d9wz9smr23w73d798m169xxizdw9n4rv-devcontainer-0.90.0 \
  /nix/store/ay2yj6wgivy0c6p0r96mxgcv0a6rpdfi-docker-25.0.16 \
  /nix/store/2fgr6k3r5d0q4na4m5nmr2f12hh6091d-arion-0.2.2.0 \
  /nix/store/7wd5y83bm7nf5grhf0sjsbd51sbss5bb-colima-0.10.3 \
  /nix/store/fza6z6l5f7xshlgdgg3g1iyr044k9fgh-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/cjnphcdkcv6lhskc77famcm2113q451p-python3.13-jupyter-repo2docker-2025.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- arion
- charliecloud
- airlift
- copacetic
- clickable
- docker (docker_29)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- devcontainer
- pipework
- python313Packages.jupyter-repo2docker
- colima
- python314Packages.jupyter-repo2docker
- langgraph-cli
- python313Packages.langgraph-cli
- python314Packages.langgraph-cli
- wrkflw
- snouty
- winboat

---
### `aarch64-linux`

  :x: 1 package failed to build:

- docker_25

  :white_check_mark: 24 packages built:

- arion
- airlift
- charliecloud
- copacetic
- clickable
- docker (docker_29)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- gefyra
- devcontainer
- pipework
- python313Packages.jupyter-repo2docker
- colima
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- python313Packages.langgraph-cli
- wrkflw
- langgraph-cli
- snouty

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- fn-cli
- snouty
- wrkflw

  :white_check_mark: 18 packages built:

- airlift
- arion
- clickable
- colima
- copacetic
- devcontainer
- docker (docker-client, docker_29)
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- langgraph-cli
- python313Packages.jupyter-repo2docker
- python313Packages.langgraph-cli
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
