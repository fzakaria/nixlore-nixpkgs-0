From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.superqt: 0.8.3 -> 0.9.2
Date: Fri, 06 Nov 2026 06:15:02 +0000
Message-ID: <578534.c6678476229@nixpkgs.nixlore.dev>
In-Reply-To: <578534@nixpkgs.nixlore.dev>
References: <578534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578534#issuecomment-6678476229
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 578534`
Commit: [`a92cbc8d851ea86a4cc3de99433e56bea97baedd`](https://github.com/NixOS/nixpkgs/commit/a92cbc8d851ea86a4cc3de99433e56bea97baedd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a92cbc8d851ea86a4cc3de99433e56bea97baedd..pull/578534/head))
Merge: [`8c21829cc0f86e7df874ba371de6c400c976b4cf`](https://github.com/NixOS/nixpkgs/commit/8c21829cc0f86e7df874ba371de6c400c976b4cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42164923058/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mgc4z9xnl0x08pk7diabn1qcvlbpwwki-python3.13-magicgui-0.10.2 \
  /nix/store/d51mqn2mjr3nl3b1vm5rixj77gvcgx43-python3.13-npe2-0.10.0 \
  /nix/store/ygzqsbz5g8s882fgkvksbqlm0mgj4rla-python3.14-npe2-0.10.0 \
  /nix/store/a7l7fc3knzl3pir1a9pwpyf2ywriik6b-python3.14-superqt-0.9.1-dist \
  /nix/store/13q0na5j2qv4q7k7bf0iqizcxzp2cm2g-python3.14-spyder-6.1.6 \
  /nix/store/kf6mzdg3k9i40dd6dkk4k1piiwqlibxd-python3.13-napari-0.7.1-dist \
  /nix/store/fy9flj5j6znxz591yf584ck4wvc5byd1-python3.14-spyder-6.1.6-dist \
  /nix/store/w3myj1hhz7574q87wygx2dx0j2czcfyl-python3.14-spyder-6.1.6 \
  /nix/store/pbcq0ahh2b50kmv1hpmw1kdig66l78p3-python3.14-magicgui-0.10.2 \
  /nix/store/v7hh84sby3is2nzlf87b3syj61k4rcsc-python3.13-superqt-0.9.1-dist \
  /nix/store/m2sqwklnfa4sb7pcxk09i7p7k2yvagdl-sasview-6.1.1 \
  /nix/store/5j6ksw8fgwlqd7j9gbjwycwq9vs762ri-python3.14-spyder-6.1.6-dist \
  /nix/store/4rib8qj3a6z7f6dxyj9dcsqlp8w73zr0-python3.14-napari-0.7.1-dist \
  /nix/store/bf8x9d136s2xg47li9by8vc5f1ibqsrs-python3.13-spyder-6.1.6-dist \
  /nix/store/rdx0h2w63z2r3xd9pz958w1vll9g5fkr-python3.14-napari-0.7.1 \
  /nix/store/davnnlqnbwfljbv8yvgc7v77lcbyxg9g-python3.14-magicgui-0.10.2-dist \
  /nix/store/xzkxb3zyl9skczac1x0kpfy84685mcb0-sasview-6.1.1-dist \
  /nix/store/sx1gy5610av1z2qjbia9w8hffz2396ki-python3.13-superqt-0.9.1 \
  /nix/store/by2vqic9szlj3w8ggk4jhj3hmpm493n8-python3.14-superqt-0.9.1 \
  /nix/store/6i9a88n4m2ga1n5wpa5y2jnf151q5m26-python3.14-npe2-0.10.0-dist \
  /nix/store/zni2x24ii16drz7q3gxdpw132pvhw1nd-python3.13-napari-0.7.1 \
  /nix/store/vz77v0zp526yhgqv1flw0zqfyxl7fz57-python3.14-napari-0.7.1-dist \
  /nix/store/g3bvb8rp7iqngd3ix7h8ld0b8h6w5lc3-typstwriter-0.3-dist \
  /nix/store/zrlwv74nnaw2mc2sr4ivb285n3a1p5p9-python3.14-napari-0.7.1 \
  /nix/store/6csibjb3xlmca0hvbv5ws9w2mixb0y0p-python3.13-spyder-6.1.6 \
  /nix/store/0n2g2vp8ipp43v6vg1zjkngnmi4hv37z-python3.13-magicgui-0.10.2-dist \
  /nix/store/8szs4bj172sn6w8y7q7cpmrfblmkikc2-python3.13-npe2-0.10.0-dist \
  /nix/store/zgzc4l8qipdkz3l37hfd1jp6dlffqhxp-typstwriter-0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iml4lnfcaxmcqs05d5cg5wfxhc466hsm-python3.13-magicgui-0.10.2 \
  /nix/store/5p7lrm3r795nf0m9zqhl69pc72k3kl43-python3.14-magicgui-0.10.2-dist \
  /nix/store/vrkywrb69w0ilv434dmvmdkkjpp53ppn-python3.14-superqt-0.9.1-dist \
  /nix/store/azj63hqdkpv657mssfqy31fsgdnc5a4q-python3.13-npe2-0.10.0 \
  /nix/store/p7hk3px8953lzhg4i9qzvbwjcxy3pcw2-python3.14-npe2-0.10.0 \
  /nix/store/a8g6xwmj6f3lp1aljj594x69aksmgc5k-python3.14-spyder-6.1.6 \
  /nix/store/mys9gam7348acwalln47dlw3g64mzx2q-python3.14-magicgui-0.10.2 \
  /nix/store/zyqr77qmh2il1c85fpv03yrid00d7c6b-python3.13-magicgui-0.10.2-dist \
  /nix/store/41whik0i70zfpgz02nl52ybrwphn0drq-typstwriter-0.3 \
  /nix/store/lwf5vplrdrvy5p45hnpvdc4pd6jw2zk6-python3.14-npe2-0.10.0-dist \
  /nix/store/b7z42ldz1v5f23c3879gyvxbrslancv6-python3.13-napari-0.7.1-dist \
  /nix/store/bvq4ac3icd429d829mcrnwf49pwamsdz-python3.14-napari-0.7.1 \
  /nix/store/1dssq23pfjq24yii3m95mqcvpfxdkzbg-python3.13-npe2-0.10.0-dist \
  /nix/store/k5di8sl3g8pnlyaka0ihc74i256nk83v-python3.14-superqt-0.9.1 \
  /nix/store/jfbc9m8hq5b6z30i6kxfjx9n3cyymg4w-python3.13-superqt-0.9.1-dist \
  /nix/store/ky1j33j2l8wqjai1gr5zkpfaf8gzq5nf-typstwriter-0.3-dist \
  /nix/store/fj2gyiizcgakxqnh32485mb96kyihyx0-python3.13-napari-0.7.1 \
  /nix/store/kklvpxnsjqhql3gs7f3pj9v549pq48sv-sasview-6.1.1-dist \
  /nix/store/ygvlxcgrjpn6l1h39dqwfs1c109nqxxj-python3.13-spyder-6.1.6-dist \
  /nix/store/4mf4926fii2dlhr9nk3wmh1sbw65ibgx-python3.13-superqt-0.9.1 \
  /nix/store/8rvdblmi6c0wpl83yiskjcb8ixjlg5fi-python3.14-spyder-6.1.6-dist \
  /nix/store/77i99nkyqa2n5k09brrr371i7384krvc-python3.14-napari-0.7.1-dist \
  /nix/store/xi90gz0fsk7ba5z7g6rn9h88fk4zg6sn-python3.13-spyder-6.1.6 \
  /nix/store/7473szr9gngzhz2knx9zcfaafj0wzwyf-python3.14-napari-0.7.1 \
  /nix/store/fibpk53myrz952z5yzc3q6pqxcdkzg0b-sasview-6.1.1 \
  /nix/store/l5ypnad8wwfkibl8y7q1lh93jan0qfh2-python3.14-spyder-6.1.6-dist \
  /nix/store/clgvdxp6fmid4alrprimk6zvvh63nkg3-python3.14-spyder-6.1.6 \
  /nix/store/pkvx2q73gqxsxs6fgaigwg20lmmikwdm-python3.14-napari-0.7.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3sxfz5n87kyb6cz6fqr82r2zp9flrj5w-python3.14-npe2-0.10.0-dist \
  /nix/store/0k9dpx5slbwda0bl9mnlx0409m4a9hh0-python3.13-magicgui-0.10.2 \
  /nix/store/hxjp38z8vg8h4n7yljiba7adjqlcpjkl-python3.14-npe2-0.10.0 \
  /nix/store/pbncbaiz5i2a9bh5305jhy1qx9rdqn7s-python3.13-magicgui-0.10.2-dist \
  /nix/store/3rgp1sxnjldc08c50hbry7yvsqvb18q3-python3.14-magicgui-0.10.2-dist \
  /nix/store/rarvycf2nw0jyzij3hkw8viflj6wy6xl-python3.14-superqt-0.9.1-dist \
  /nix/store/c94gyzmrraiypi8blnwwf9b5jklxxds5-python3.14-superqt-0.9.1 \
  /nix/store/sx8xy7dnrci4p8ib9iffqx18vaskyaga-typstwriter-0.3-dist \
  /nix/store/7ppdp4ixj2q63hn42w3xcgy4wb6rzsj0-typstwriter-0.3 \
  /nix/store/5y4ifz2hsvhqwmbprg7hzyfcnhmb1wxs-python3.13-npe2-0.10.0-dist \
  /nix/store/dhif7abwa1k5y9jqr2kzp8rhq9ydkmnf-python3.13-superqt-0.9.1 \
  /nix/store/gxxzi5qmga273ylzv6894k4jgnjd29dm-python3.14-magicgui-0.10.2 \
  /nix/store/1hi9vd58pszfr2bjgfrjwd8mzi3r472a-python3.13-npe2-0.10.0 \
  /nix/store/xbq1prc21v6fj365yjxr76a4acph1gfk-python3.13-superqt-0.9.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.magicgui
- python313Packages.npe2
- python313Packages.spyder
- python313Packages.superqt
- python314Packages.magicgui
- python313Packages.napari
- python314Packages.npe2
- python314Packages.napari
- python314Packages.superqt
- napari
- sasview
- typstwriter
- spyder
- python314Packages.spyder

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.magicgui
- python313Packages.npe2
- python313Packages.spyder
- python313Packages.superqt
- python314Packages.magicgui
- python313Packages.napari
- python314Packages.npe2
- python314Packages.napari
- python314Packages.superqt
- napari
- spyder
- typstwriter
- python314Packages.spyder
- sasview

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- python313Packages.magicgui
- python313Packages.npe2
- python313Packages.superqt
- python314Packages.magicgui
- python314Packages.npe2
- python314Packages.superqt
- typstwriter
