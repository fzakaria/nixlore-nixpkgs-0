From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.array-api-compat: 1.15 -> 1.16
Date: Fri, 30 Oct 2026 11:33:57 +0000
Message-ID: <579660.c6521641763@nixpkgs.nixlore.dev>
In-Reply-To: <579660@nixpkgs.nixlore.dev>
References: <579660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579660#issuecomment-6521641763
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579660`
Commit: [`941a964d78aff69146d5b7acdc3d232d4bb2a75f`](https://github.com/NixOS/nixpkgs/commit/941a964d78aff69146d5b7acdc3d232d4bb2a75f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/941a964d78aff69146d5b7acdc3d232d4bb2a75f..pull/579660/head))
Merge: [`20988d5f5ac9dd56cb20802d6ee5bb8c8dc5ff8d`](https://github.com/NixOS/nixpkgs/commit/20988d5f5ac9dd56cb20802d6ee5bb8c8dc5ff8d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41027359033/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9mlczgdhwnpacx3avxbqxvjvkxy3bdb6-python3.13-array-api-compat-1.16 \
  /nix/store/amjgjkq7sm173yfj44j4f02z3640bmzi-python3.13-lerobot-0.6.1-dist \
  /nix/store/x6yn5q1znrgm580bbk0fz4nhf82xrvba-python3.13-shimmy-2.0.1-dist \
  /nix/store/7adk7r9w01sc3xsf1cjhcxljf3nb55jg-python3.14-gymnasium-1.4.0 \
  /nix/store/bnf8p85pmp09cb18a9xpx3jyb7czqnvx-python3.14-lerobot-0.6.1 \
  /nix/store/v9lqzpg4kx49vrvihn5c8sbvilhz3xll-python3.13-shimmy-2.0.1 \
  /nix/store/spvr7kn81y378n39spfwss7qmfyg5dvk-python3.14-pettingzoo-1.27.0 \
  /nix/store/p5m045bm5h7xp0bl9a4zz173yizsjzzw-python3.14-vmas-1.5.2-dist \
  /nix/store/l2441a1pdb736j24v1vh9nz7shm254s8-python3.13-scanpy-1.12.4 \
  /nix/store/5p1ppavkrazrgxc6w6yfm4bh5jxabwd4-python3.14-skrl-2.1.0 \
  /nix/store/fmgsf7kzqh80jxjfcdnizmg6jpnfn956-python3.13-minari-0.5.4-dist \
  /nix/store/c5pdn0l4lnczx205prcdimmn2qz5gawh-python3.13-skrl-2.1.0-dist \
  /nix/store/ma46yjlgij07phj7qmfkkldxqjcqa6y9-python3.14-gymnasium-1.4.0-dist \
  /nix/store/lyf21glzdc79mk5kqz7l7dslbv9sh5b0-python3.14-vmas-1.5.2 \
  /nix/store/7n72vw87m4bn7x4sb15vm31xssdnx3q7-python3.14-skrl-2.1.0-dist \
  /nix/store/xhcrgr68jbkw4pyr1sf792dw9mfxdh2r-python3.13-anndata-0.13.3.post0-dist \
  /nix/store/6yjdrfxnr1543b6dwdwr4hgivk7kfbp4-python3.14-pettingzoo-1.27.0-dist \
  /nix/store/jlfrcrgjl79rhddwh1gcj5ijsvghb223-python3.14-minari-0.5.4 \
  /nix/store/7iwlnz486hanjqjxhmpanwxwfmpfqdxw-python3.13-pettingzoo-1.27.0 \
  /nix/store/j4wsx7y3jr5pqkp12cy28crykw45grs9-python3.13-gymnasium-1.4.0 \
  /nix/store/2lwc62a5v62vr4wkrhpqzcp75hwgznrj-python3.14-scanpy-1.12.4 \
  /nix/store/5aaxvv9fxy32d6s9b0h4i5jblp5rq720-python3.14-array-api-compat-1.16-dist \
  /nix/store/xxw9wa72smfs9qsb7iz04xb519sq9fmi-python3.14-shimmy-2.0.1 \
  /nix/store/64lwxjy02i8wxcsx4c3cad29027382cy-python3.14-scanpy-1.12.4-dist \
  /nix/store/6k0vb7683z10c38gigsqfl2p95v73xvm-python3.14-minari-0.5.4-dist \
  /nix/store/nbal7hzzbbc7nccl91zih1fivcpaj6hx-python3.13-array-api-compat-1.16-dist \
  /nix/store/gvkjmwbq84waii98yllsfdms4qp8nbgq-python3.13-ale-py-0.12.1 \
  /nix/store/j926kyljljq0iwmbcvzkn3mhbgs5qks2-python3.13-stable-baselines3-2.9.2 \
  /nix/store/arsligxgssbm8fpjzjj087gpmfp7vs4p-python3.14-anndata-0.13.3.post0 \
  /nix/store/nl1k52fbj3q5nzd7x7n19x2blh19wxzn-python3.14-ale-py-0.12.1-dist \
  /nix/store/0ryn3qi17jmvx8r26pnn2kbc56n82j02-python3.13-lerobot-0.6.1 \
  /nix/store/gad2dfcghyrbw3xsailpm5zx0hhyw5nb-python3.13-scikit-bio-0.7.3-dist \
  /nix/store/f4ld8ppdnqqsgd8c96cqmy9cklb16zlw-python3.13-scikit-bio-0.7.3 \
  /nix/store/ddix0ngsqs4l6p4spbyqk8b89y8y1rgb-python3.14-stable-baselines3-2.9.2 \
  /nix/store/d1zzklmxfyb7w8iwf6zksf5xr4gz76kr-python3.14-minari-0.5.4 \
  /nix/store/c8ihkqkbazs5whnwbs6zibc6cs0n45q2-python3.14-array-api-compat-1.16 \
  /nix/store/sb02gr6rq1v4zjsh2j3cjx4k4ga1fdd5-python3.13-gymnasium-1.4.0-dist \
  /nix/store/669cgcg2nywpp2qs2ll210vyhd13lxgp-python3.13-vmas-1.5.2 \
  /nix/store/am2mhmcp1di9b9i702sq11imywhwjrwg-python3.13-pettingzoo-1.27.0-dist \
  /nix/store/wkgza6fp4ps8c76s1wqmgajxq0434snv-python3.14-minari-0.5.4-dist \
  /nix/store/ngi44dzfvziigcva1s8y4mgvpza2yv3b-python3.13-skrl-2.1.0 \
  /nix/store/mgfixrmil728p5xmywh4b6wxxr630aid-python3.13-tianshou-2.0.0 \
  /nix/store/liq56d1ia5k1jn6mm68z527030pyhjbp-python3.14-scikit-bio-0.7.3 \
  /nix/store/dkbvzp19ahqhh0y6m9f6kx67srzhag11-python3.14-anndata-0.13.3.post0-dist \
  /nix/store/q8ngi14w1zzxfmqh94bs8yl62h8yq1cg-python3.14-ale-py-0.12.1 \
  /nix/store/jwrqy8xwlrqvkmjmwn3ym4f58pjyfwn5-python3.14-stable-baselines3-2.9.2-dist \
  /nix/store/6fwjv8950y2mp2pdab60nvdkzij07dis-python3.13-scanpy-1.12.4-dist \
  /nix/store/fgqg3rxf6jda2xypbxg63wz4l3ha3gcv-python3.13-anndata-0.13.3.post0 \
  /nix/store/7mfbddbix07v8ym0qnnydm065kn9wkg0-python3.14-shimmy-2.0.1-dist \
  /nix/store/vq7s8scjr0kqv9s86d7p0xb500na92zv-python3.13-minari-0.5.4 \
  /nix/store/3q56wx3ysc89mi3wc5jb8ik9kgfkz00f-python3.13-ale-py-0.12.1-dist \
  /nix/store/zhxw0wfi0zk6yyn0cpggxjgxzgizfnai-python3.13-stable-baselines3-2.9.2-dist \
  /nix/store/l05xv1yapzqi7wp47jllww14wccaaxwc-python3.13-vmas-1.5.2-dist \
  /nix/store/rz0v7j15dbgziml0jnf71iqq3zpi1bz4-python3.14-scikit-bio-0.7.3-dist \
  /nix/store/w7ys5g8f40av6inlgi42lv6vh945hckq-python3.13-tianshou-2.0.0-dist \
  /nix/store/2xq56xd06y2hxcvihism5rp2qlvl82nf-python3.14-lerobot-0.6.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ia9m8d5aqyxkca3swbrkbgxkws04q6ws-python3.13-lerobot-0.6.1 \
  /nix/store/2qp4xjw98kqkg1kgljv4bp5xiqy1rj2d-python3.14-pettingzoo-1.27.0 \
  /nix/store/si843hqm0psfchsvx8md0pr297rd2nqv-python3.13-pettingzoo-1.27.0 \
  /nix/store/w6ah5mcg8569c3n126b9wb54sij9nz21-python3.14-gymnasium-1.4.0-dist \
  /nix/store/n8wmkh0dq4a1nfy9h8rsmgzm3yp7qqlw-python3.14-minari-0.5.4-dist \
  /nix/store/1s3504n62bmv1cgrzy7kp3b9az29crcv-python3.14-array-api-compat-1.16-dist \
  /nix/store/1917jmalscq2yhv94mkms91smfqrjnbc-python3.14-minari-0.5.4 \
  /nix/store/y380nnfcrwz66pcsdkhsz3z4rvpym41c-python3.13-gymnasium-1.4.0 \
  /nix/store/6nj7p5z943wdqqmdm8ma18pbvw0vp365-python3.13-minari-0.5.4-dist \
  /nix/store/kqi058knmx4n4wzmrg5v2l40gv1c3cv5-python3.13-skrl-2.1.0 \
  /nix/store/h241r2263p7gp8by22qqrkjc4nsz3wy6-python3.14-stable-baselines3-2.9.2-dist \
  /nix/store/6vx27kpr47i3nrdhllff8p3wnq8l114g-python3.14-gymnasium-1.4.0 \
  /nix/store/dcmrp7w9nckndn6kc16ds0zihrxdnan5-python3.14-lerobot-0.6.1-dist \
  /nix/store/bij69pk1hzkadylw3vm83dih0ki83yk6-python3.14-skrl-2.1.0 \
  /nix/store/fkn4ysz99k29mpv1ffy470ngdg92cc5d-python3.13-pettingzoo-1.27.0-dist \
  /nix/store/2h6ccg8yap8bwahril9zhwqp9q0pq2lc-python3.14-ale-py-0.12.1-dist \
  /nix/store/yww0angdj6vyhv5whd4kgsj1papm299d-python3.13-vmas-1.5.2 \
  /nix/store/l37j8als6554zz2j9ck2knd60wpysz1i-python3.13-anndata-0.13.3.post0-dist \
  /nix/store/l3b1bdfyp8ms77ahrhvm1r0ahzg508ai-python3.14-vmas-1.5.2-dist \
  /nix/store/3s6njq27vdy3wpd5gcbvsqmhl5xa1hmm-python3.13-array-api-compat-1.16-dist \
  /nix/store/cwinky7a4w73hj0gsq2a88wy7a8k213m-python3.14-scikit-bio-0.7.3-dist \
  /nix/store/lr6q6k93m8167vc9nd14dnykjghplcsv-python3.13-shimmy-2.0.1 \
  /nix/store/s8npfzz9831sd9fxgcb9asplabjydmzz-python3.13-stable-baselines3-2.9.2-dist \
  /nix/store/wk4f72hc3rqbccc6bw4l59gi98cylgif-python3.13-ale-py-0.12.1-dist \
  /nix/store/vkd9jskz98ds14hgnf4yk3q9s5hjlz6w-python3.14-minari-0.5.4-dist \
  /nix/store/ma0wd6q206nk3wfw79y9pr6hl6da6f4z-python3.13-minari-0.5.4 \
  /nix/store/r3qknn8xx44a2gqb1in03kpri4mcfmj0-python3.14-lerobot-0.6.1 \
  /nix/store/w9j9hbmqcs560qzndgr8h43q1bqyaw2q-python3.13-shimmy-2.0.1-dist \
  /nix/store/ail6rc2kmw42zcwn0y1wizqg9qcs8icj-python3.13-vmas-1.5.2-dist \
  /nix/store/57w0lk8czxbv07vjshj85vb838qw5bfb-python3.13-scikit-bio-0.7.3 \
  /nix/store/adgb8ybnq844ff7q65r3iaxf0pmzjhr4-python3.13-skrl-2.1.0-dist \
  /nix/store/6my8hwknl3zlvpc2xqi5l7kbqkddpmbb-python3.13-array-api-compat-1.16 \
  /nix/store/jdbipmxnzl100ylwvd2izs3nd99k8cb3-python3.14-tianshou-2.0.0-dist \
  /nix/store/2q17ah7ryrsvahhxnd413jnykfxwy9wg-python3.13-lerobot-0.6.1-dist \
  /nix/store/cw92v7ki6kz0isxwvvvvixlci0q9114l-python3.13-gymnasium-1.4.0-dist \
  /nix/store/lj881lfhawcdls05lbp34jxfmrv1qcr5-python3.14-stable-baselines3-2.9.2 \
  /nix/store/ydyaz3vgk1163r7k916hczlnbfwwdv77-python3.14-array-api-compat-1.16 \
  /nix/store/8maa01b20857yiwp03c1ff1vfsa1c3ly-python3.14-scikit-bio-0.7.3 \
  /nix/store/znfapy40mdymz9wayih22sj0kc5vy471-python3.13-scikit-bio-0.7.3-dist \
  /nix/store/7ijmji1a6ndwrb65hnxj978k4wzc33gh-python3.13-stable-baselines3-2.9.2 \
  /nix/store/5g1h1lzj56h3r13g30wm5bkil5hb2mha-python3.14-shimmy-2.0.1 \
  /nix/store/8n0jyd2lsyp8pxx6g6w069wzib0vbyj1-python3.14-vmas-1.5.2 \
  /nix/store/h0ddafj25x2cwjxrpijbs7p1l324mdqa-python3.14-ale-py-0.12.1 \
  /nix/store/9dmn8bnjxzmxdss3s8l4v1i5100d4kcg-python3.14-skrl-2.1.0-dist \
  /nix/store/vd5xiagarm86m02lpppd74sy78g36afg-python3.13-ale-py-0.12.1 \
  /nix/store/fya8nyana16gm5cf5hr5pgcym7s0n2rc-python3.14-anndata-0.13.3.post0-dist \
  /nix/store/w6gn5y4gw4gf1xav6qwww7shnxgvd7vw-python3.14-shimmy-2.0.1-dist \
  /nix/store/glfqri2ish5jj6smdh8zny6gg911s5sd-python3.14-pettingzoo-1.27.0-dist \
  /nix/store/clp69cbr8m9ldc2jzkm6mj29ywckqy9n-python3.13-anndata-0.13.3.post0 \
  /nix/store/bpp6hfbd9hd25gv7i5hd2cqfh9c4adkp-python3.14-minari-0.5.4 \
  /nix/store/g3v9jwydqn9j88wri7nvvrnycvplbr7w-python3.14-anndata-0.13.3.post0 \
  /nix/store/l5lp38y37spw3gb1f78076migzn0wb4i-python3.14-tianshou-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6fqa2q01m1hmvmy8zjxrzz70mpfcsfcl-python3.13-scikit-bio-0.7.3 \
  /nix/store/sz9gv7ivljc5kmjk1gmdff052vvrhvhg-python3.14-scikit-bio-0.7.3-dist \
  /nix/store/j92d6r8xc3qc1wp84ymciwfwb094rf9v-python3.14-array-api-compat-1.16 \
  /nix/store/f7ysc4al93yvscldx403bsb68sm61al5-python3.14-anndata-0.13.3.post0-dist \
  /nix/store/qxygibn011hdj3gic1zvj32r2ffcl5dw-python3.13-array-api-compat-1.16 \
  /nix/store/apjf8i3qm257gdv8w8glydgm0vb2pah5-python3.13-array-api-compat-1.16-dist \
  /nix/store/c6chyrmc2vnvbzj9rf56h062drlkgwa3-python3.14-scikit-bio-0.7.3 \
  /nix/store/yjk3c0pfxwackyz585x7l6w9xza9myjk-python3.13-anndata-0.13.3.post0 \
  /nix/store/1x8dlxkkhfxk6d5qdp6gyg3kzjj055qg-python3.14-array-api-compat-1.16-dist \
  /nix/store/78gaypiawrrm3x1hpv9xgs7fj63x5qrk-python3.13-scikit-bio-0.7.3-dist \
  /nix/store/jql7vya00c31rm94zrkppihxfr4x9jb1-python3.14-anndata-0.13.3.post0 \
  /nix/store/hch3zdj90xjxfjhz6y17a84pdb5z57qr-python3.13-anndata-0.13.3.post0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.tianshou
- python313Packages.torchrl

  :white_check_mark: 28 packages built:

- python313Packages.anndata
- python313Packages.array-api-compat
- minari
- python313Packages.gymnasium
- python313Packages.ale-py
- python313Packages.minari
- python313Packages.scanpy
- python313Packages.scikit-bio
- python313Packages.pettingzoo
- python313Packages.shimmy
- python313Packages.stable-baselines3
- python313Packages.tianshou
- python313Packages.lerobot
- python313Packages.skrl
- python313Packages.vmas
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.gymnasium
- python314Packages.lerobot
- python314Packages.minari
- python314Packages.pettingzoo
- python314Packages.scanpy
- python314Packages.scikit-bio
- python314Packages.ale-py
- python314Packages.skrl
- python314Packages.stable-baselines3
- python314Packages.shimmy
- python314Packages.vmas

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.tianshou

  :white_check_mark: 26 packages built:

- python313Packages.anndata
- python313Packages.array-api-compat
- minari
- python313Packages.gymnasium
- python313Packages.ale-py
- python313Packages.pettingzoo
- python313Packages.scikit-bio
- python313Packages.minari
- python313Packages.shimmy
- python313Packages.stable-baselines3
- python313Packages.skrl
- python313Packages.lerobot
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.gymnasium
- python314Packages.lerobot
- python314Packages.minari
- python314Packages.pettingzoo
- python314Packages.scikit-bio
- python314Packages.ale-py
- python314Packages.skrl
- python314Packages.stable-baselines3
- python314Packages.tianshou
- python313Packages.vmas
- python314Packages.shimmy
- python314Packages.vmas

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.scikit-bio
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.scikit-bio
