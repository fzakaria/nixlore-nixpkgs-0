From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.5.3 -> 1.6.0
Date: Sat, 28 Nov 2026 08:31:51 +0000
Message-ID: <594424.c7236642254@nixpkgs.nixlore.dev>
In-Reply-To: <594424@nixpkgs.nixlore.dev>
References: <594424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594424#issuecomment-7236642254
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594424`
Commit: [`4d2127d0915aa661bfeab2e35fee9e2a9c3de4fb`](https://github.com/NixOS/nixpkgs/commit/4d2127d0915aa661bfeab2e35fee9e2a9c3de4fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d2127d0915aa661bfeab2e35fee9e2a9c3de4fb..pull/594424/head))
Merge: [`df9288cd1dd8f312c22de2a69202a784933201b1`](https://github.com/NixOS/nixpkgs/commit/df9288cd1dd8f312c22de2a69202a784933201b1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46120595378/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nkagpxlzw92qy8jl7z70gv73zp66ad98-apx-2.4.5 \
  /nix/store/8g68cxbkdlgqq07li80x3vp8p2jg9xhh-ansible-navigator-26.11.1 \
  /nix/store/f9j2i33rr193c4kcfzx65y46200k14g1-runc-1.6.0 \
  /nix/store/26g1xhv3yfcxyhcgyp03ncphy1xzwj67-k3s-1.35.10+k3s1 \
  /nix/store/38a31dqyhfdjnvry8qpgvy9g40biih9r-ansible-navigator-26.11.1-dist \
  /nix/store/m3c33c6ibgp2rbx025z7bnm9cvv9vjk9-podman-desktop-1.30.7 \
  /nix/store/2l9xcbsvk5qxjviywpvp170nfb9m1983-podman-6.1.4 \
  /nix/store/9xm07fz25phspsxvwl8ksdji4zxy99l8-out-of-tree-2.1.1 \
  /nix/store/7rqpfj2gynmf59znr96gdg1vss5d08zq-snouty-0.11.0 \
  /nix/store/rgykqsiswsvmqjwabv6lfyg747n445ys-cri-o-1.37.4-man \
  /nix/store/lw37ync1q0f0mpx7gvh34ih0k075a6zn-python3.14-ansible-builder-3.2.0 \
  /nix/store/86wcaxr0fxrazc8ydia7w09sawlq4z5f-sh4d0wup-0.11.1 \
  /nix/store/sd4kpd0czzbqwvfggzzdm7q8h1h24hqk-runc-1.6.0-man \
  /nix/store/mxvrvb0vbnjmhy99rawsn5yn78krgab4-buildah-wrapper-1.46.1 \
  /nix/store/ff8g4hxs114fqxbkssk8a2349zr3blrr-k3s-1.34.13+k3s1 \
  /nix/store/l6ssgxlhxxzbv9ly854rajmd7m32n0ai-k3s-1.37.2+k3s1 \
  /nix/store/19axq025krs37x3wdhhkadynr53savfv-k3s-1.36.6+k3s1 \
  /nix/store/bnjhrnlvq4sh0h25f1846jya204yyjpl-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/rnvz69dk5qriv75rpwgxxzad1r8vbcwy-cri-o-wrapper-1.37.4 \
  /nix/store/2ffybykqc5br2y553bl4azy665x87bps-buildah-1.46.1-man \
  /nix/store/s7ncs01f1fn1prw4ws6y7cgvcld0zkwg-python3.13-ansible-builder-3.2.0 \
  /nix/store/iarfmna9bha6f44z10m1784shzaclay7-img-0.5.11 \
  /nix/store/vqa67ymj5qrgj1ll0mbf1qf5x7zn85xg-flintlock-0.15.2 \
  /nix/store/x6v31s8lbf5rfsv7qxlwzamvm53lqdg2-podman-6.1.4-man \
  /nix/store/yyhrncrrh74yb8fbqyn5xnls05g6hl87-apx-gui-1.1.0 \
  /nix/store/xaxzb7b4dgr945yh61yhg1dq4py2a9a3-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/0bpy3k0rslbad290mys42fppdk67wqvz-python3.13-ansible-builder-3.2.0-dist \
  /nix/store/piikjrdj2g0hjcm314k6q76a3h22iihj-ramalama-0.26.0-dist \
  /nix/store/3rxcg8mqd81c093j563b7dxv7cjkg7yn-python3.14-ansible-builder-3.2.0 \
  /nix/store/83pbd2yv3faz9gl0vv8b5lbbg20fwcfy-ramalama-0.26.0 \
  /nix/store/b2rk27lpdac6h5h5xjcr70s68v8v72qw-krunvm-0.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6qja88h9vakcl9h4lwjcv8sh870s1zkm-sh4d0wup-0.11.1 \
  /nix/store/w7d25nq945siv8jg83bszf4vlzii9jrq-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/5hvbwy3i1mz5fmpa87aqz8w8dwbw4y7d-ansible-navigator-26.11.1-dist \
  /nix/store/l46s8sybircnykv9h96cc24zw6bzwx2q-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/mx6cal6szlcvvrznacdgy514d1x7n1jc-podman-6.1.4-man \
  /nix/store/m4g4xiy14q5hmmw7yl9fw3qrj4vpwkyb-k3s-1.37.2+k3s1 \
  /nix/store/lphaafli1bc7mp601dlvb2ki6q0cckjx-out-of-tree-2.1.1 \
  /nix/store/rarnndb1rgmfprby7bnz8kwqfnb0gh6g-python3.14-ansible-builder-3.2.0 \
  /nix/store/bm9rv5zqg8km1iq067wm35afkmghcypn-cri-o-wrapper-1.37.4 \
  /nix/store/90i2zbdvlldqd3mfdhaan6knwh76d5m5-snouty-0.11.0 \
  /nix/store/cmj195nq4jcwv2y1dla8yxc08vzf1jvd-k3s-1.34.13+k3s1 \
  /nix/store/2j4jxxjfc5a0d27pmjm9y3k1yijf0ljv-ansible-navigator-26.11.1 \
  /nix/store/zc52kicg4bg9v4qxrhdxr23n5801qvbx-python3.14-ansible-builder-3.2.0 \
  /nix/store/f7bdnncrg20ipwxskq8d1wlzkhnbj8nf-cri-o-1.37.4-man \
  /nix/store/izl7vvmw1fhki5laif5smbkp8baydvkl-ramalama-0.26.0 \
  /nix/store/n1m8rnsblnq9p3kxp4qnh48pda71zs8s-img-0.5.11 \
  /nix/store/g29m102vw944nzbz4xy73bxm5s5dfaf9-python3.13-ansible-builder-3.2.0 \
  /nix/store/fm23py0nk7v6f394a4fnx4y64pfx2il1-buildah-wrapper-1.46.1 \
  /nix/store/jra5r3nam5mfj9xnxrxhlw2yq3rpbzrm-runc-1.6.0-man \
  /nix/store/srx6p1sgiajcrl964s6gfy4dcik28ic2-k3s-1.36.6+k3s1 \
  /nix/store/11sgsyj3jgkp2gjjk8vv1qvjk5qx83nd-k3s-1.35.10+k3s1 \
  /nix/store/qa5vn04pwrc4c5mqdhb9s3ayy94qraaw-krunvm-0.2.7 \
  /nix/store/4ajjykm4xcra45z3qg8phcmwi9cb6rrh-podman-desktop-1.30.7 \
  /nix/store/r083sf0f1gqfp9m10ibc7z7jj40psrzd-podman-6.1.4 \
  /nix/store/r3ipf4bwl00sgx29a72s2rax1xjmyc3f-apx-2.4.5 \
  /nix/store/hf4jwvj7ij2b9n3ahdc518092vjvxfz0-flintlock-0.15.2 \
  /nix/store/yas1dp9nznq1mwjz4chmdj3zqlf1pglc-buildah-1.46.1-man \
  /nix/store/ishnrs2rka6a9qj2xycvah5q56q7wbfc-python3.13-ansible-builder-3.2.0-dist \
  /nix/store/k44m0mcxygzmyzrm88vxy8ngcnx65rp3-apx-gui-1.1.0 \
  /nix/store/s9hzc75li6fv7h2svld1w001mc1g0m45-ramalama-0.26.0-dist \
  /nix/store/libp847bbj6gnmg39kivyrm9696pypr5-runc-1.6.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- glances

  :white_check_mark: 22 packages built:

- apx
- ansible-builder
- buildah
- cri-o
- flintlock
- apx-gui
- img
- ansible-navigator
- k3s (k3s_1_36)
- k3s_1_37
- k3s_1_35
- krunvm
- podman
- k3s_1_34
- out-of-tree
- python314Packages.ansible-builder
- podman-desktop
- runc
- sh4d0wup
- ramalama
- snouty
- python313Packages.ansible-builder

---
### `aarch64-linux`

  :x: 1 package failed to build:

- glances

  :white_check_mark: 22 packages built:

- apx
- ansible-builder
- buildah
- cri-o
- flintlock
- ansible-navigator
- img
- apx-gui
- k3s (k3s_1_36)
- k3s_1_37
- k3s_1_34
- k3s_1_35
- podman
- out-of-tree
- krunvm
- python314Packages.ansible-builder
- python313Packages.ansible-builder
- runc
- sh4d0wup
- snouty
- ramalama
- podman-desktop
