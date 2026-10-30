From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrun: 1.19.5 -> 1.19.7
Date: Fri, 30 Oct 2026 07:00:37 +0000
Message-ID: <571240.c6516958225@nixpkgs.nixlore.dev>
In-Reply-To: <571240@nixpkgs.nixlore.dev>
References: <571240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571240#issuecomment-6516958225
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 571240`
Commit: [`458d88bacd5d4a539b952a945e796deada2de109`](https://github.com/NixOS/nixpkgs/commit/458d88bacd5d4a539b952a945e796deada2de109) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/458d88bacd5d4a539b952a945e796deada2de109..pull/571240/head))
Merge: [`f3a2a46b8d5157c9bb1167a9ec40bf76c8661f6e`](https://github.com/NixOS/nixpkgs/commit/f3a2a46b8d5157c9bb1167a9ec40bf76c8661f6e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41014810258/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vcmxvfnsk2kr2n70nm7sqpi41zi29iij-snouty-0.8.0 \
  /nix/store/69aihniy81p4fwgfr1lb55scgf2mb88j-python3.14-ansible-builder-3.1.1 \
  /nix/store/5ciid74193kfkm9d91rcfdsm7s5fw2l1-libkrun-sev-1.19.6-dev \
  /nix/store/9a4gllvxzjwcwj9hn4v87kg53q0dk7j7-libkrun-1.19.6 \
  /nix/store/f0mdhxzdmgyj9j36i6i0kkywn7ls9ih3-apx-gui-1.1.0 \
  /nix/store/j796f8x55519h7sbnikilp2z95h93hsj-apx-2.4.5 \
  /nix/store/gihhfwa2f9rmifs9dd3gg9n22xw4al9x-python3.14-ansible-builder-3.1.1 \
  /nix/store/863rsg652s0aqn2bxn9h3yqlv2pj17mk-muvm-0.6.0 \
  /nix/store/p70jv6favp1y2gk43yqgx50zhb3f9nwy-python3.13-ansible-builder-3.1.1-dist \
  /nix/store/ga9x05mw2qxa9fwmh545kh56535k3cis-libkrun-tdx-1.19.6 \
  /nix/store/3i4c731gxgiwalhf2yznxpvj0cylrz1g-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/52q1a3m94x2aww83hmjv8m1m5jjrq6sa-podman-desktop-1.29.3 \
  /nix/store/mjirn3bhjiaw8avhby9nj7xlwgring78-out-of-tree-2.1.1 \
  /nix/store/iapfs4h4l0x1nh998w94mwgyi61cdxwj-buildah-wrapper-1.46.0 \
  /nix/store/9byljia4qzgfmp1dhs7f2mxn36q6ngdq-ansible-navigator-26.10.0 \
  /nix/store/hhg3zl81nfjzgzpxg406pma525h2cidv-libkrun-tdx-1.19.6-dev \
  /nix/store/i7mr35chj7pi49hwh5xpj9fjws37w6ad-podman-6.1.4 \
  /nix/store/yl5a82i4k3gcpgz2iqs039kzvhljvmq9-libkrun-sev-1.19.6 \
  /nix/store/sg7f71ggrlnmf33jzya1zr3kypx7vj49-cri-o-1.37.2-man \
  /nix/store/20zb7ckmskvini8innylaxx1wgz54gpd-hercules-ci-cli-0.3.10 \
  /nix/store/bllwsazg62q7rxjnl4dn04lrx2vp7ial-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/v05w4s5g4pdqmkqns11ghfx8jj1r6zkw-krunvm-0.2.6 \
  /nix/store/c88x524dzpvd8pa7i2ibhycr6a3gk4b5-ramalama-0.25.0-dist \
  /nix/store/jrjbi5f8zfgfj4hcn10fxi88x87hpxch-python3.13-ansible-builder-3.1.1 \
  /nix/store/q8jbybd86xjkbi7kxcr6mjclfw46dd91-podman-6.1.4-man \
  /nix/store/l0yvwqsbvavwf9ydvprzvlpkw2gsdadl-hercules-ci-agent-0.10.10 \
  /nix/store/chkw8dmcs4iz9b0cmwapgwkjv6cy8kpr-libkrun-1.19.6-dev \
  /nix/store/pzgx3v01l50f2wmfzh3pi4di0xibxx6v-ramalama-0.25.0 \
  /nix/store/76h2a91psdmmm07m28kqjdixx2g7sdff-buildah-1.46.0-man \
  /nix/store/y7dpfm80fabvs6yj1fi3v7i76y7fjhiv-crun-1.30.1 \
  /nix/store/d101c0whvwy7i4467q16flxb0bnzgcnh-ansible-navigator-26.10.0-dist \
  /nix/store/i35ldifswfwpgdjkir4i2r7bi0pm5p9k-cri-o-wrapper-1.37.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xh3vv8la788ncra6sdd7ma8g5r60b5b1-podman-desktop-1.29.3 \
  /nix/store/as6pny79mvv2ig4gdz52f28i36rhbl9z-crun-1.30.1 \
  /nix/store/b5pzhhjyk0q4wjrkrcql1drjpd16hvmc-hercules-ci-agent-0.10.10 \
  /nix/store/bh27ghjkik53z3mwzsp9nn8jfxslc9xf-buildah-1.46.0-man \
  /nix/store/2f0ksz7j6mgsc5b1gni3cyc4dwzfkc0j-out-of-tree-2.1.1 \
  /nix/store/g059rkn9vlh9xhb3ga9l42a6933h6ynz-python3.14-ansible-builder-3.1.1 \
  /nix/store/icmib06c9rm8x5vbbqra86a7xs3khs6q-podman-6.1.4-man \
  /nix/store/fmwvh4mvih3kjfih8ari6g8pj33n9py0-ramalama-0.25.0 \
  /nix/store/8gjbdnp9d44nh7vdkylbdxcibfkpn9hh-python3.13-ansible-builder-3.1.1 \
  /nix/store/f32qb89n3wbq794z00z3nhg283qkr187-snouty-0.8.0 \
  /nix/store/39s2w8s7rcsp2jgss9bp3jrh9psrkmy8-krunvm-0.2.6 \
  /nix/store/wanfchar5yn0bpz0dnxvikbjf4q9lp8v-libkrun-1.19.6-dev \
  /nix/store/99f5xm9pbxjmmypjpk0rlhpznr468xdk-ansible-navigator-26.10.0-dist \
  /nix/store/xc5j06qpyyai7qkq2y5j8p2qimnbk0jw-python3.13-ansible-builder-3.1.1-dist \
  /nix/store/wv7x8capl418c53knd1zg273fn5mk01w-hercules-ci-cli-0.3.10 \
  /nix/store/ll9l0myhjnr1yv9k3ykim6f7p436v88v-podman-6.1.4 \
  /nix/store/6wh1in4gr01k6qkd9wbshyl5ixdm8dnc-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/3lbaxlbzn4f43cwc1yk4y0kv35ar90wf-python3.14-ansible-builder-3.1.1 \
  /nix/store/yxr6qnwb5f4142w8sgzl72cyhy601b6n-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/12x5n4wrad7yjm4n9k82j5x0yj0mh7m8-ansible-navigator-26.10.0 \
  /nix/store/0b505la39g31ya42mb3gbqnzj28z9clm-cri-o-1.37.2-man \
  /nix/store/qbvn0j2d1chh80xxm8v52bv7p1bldga8-buildah-wrapper-1.46.0 \
  /nix/store/5pg33p42vj0qpriaf71jv4mq9qkkdv5b-apx-gui-1.1.0 \
  /nix/store/krl38p1v019f7bvhxadyk5zwknmry3c4-cri-o-wrapper-1.37.2 \
  /nix/store/4x2fa22kzj1nwsl996ps081xv0dgnhlp-apx-2.4.5 \
  /nix/store/rhd23bhy9v827n8f71kfgsj586kbsi3z-muvm-0.6.0 \
  /nix/store/wmla3acibiwig9sbi38q8jnv08bnbbym-libkrun-1.19.6 \
  /nix/store/kbyqvl80513s62zidbwaz27pqphvlbiw-ramalama-0.25.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- glances
- sh4d0wup

  :white_check_mark: 21 packages built:

- apx
- ansible-builder
- buildah
- cri-o
- crun
- ansible-navigator
- apx-gui
- krunvm
- libkrun
- libkrun-sev
- libkrun-tdx
- hci
- hercules-ci-agent
- podman
- muvm
- out-of-tree
- python314Packages.ansible-builder
- python313Packages.ansible-builder
- snouty
- ramalama
- podman-desktop

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- glances
- sh4d0wup

  :white_check_mark: 19 packages built:

- apx
- ansible-builder
- buildah
- cri-o
- crun
- ansible-navigator
- hci
- hercules-ci-agent
- krunvm
- libkrun
- out-of-tree
- podman
- apx-gui
- python313Packages.ansible-builder
- python314Packages.ansible-builder
- ramalama
- snouty
- muvm
- podman-desktop
