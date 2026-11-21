From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lazrs: 0.8.2 -> 0.9.0
Date: Sat, 21 Nov 2026 23:07:15 +0000
Message-ID: <591191.c7070657591@nixpkgs.nixlore.dev>
In-Reply-To: <591191@nixpkgs.nixlore.dev>
References: <591191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591191#issuecomment-7070657591
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591191`
Commit: [`4bbf0bf05245022d6974831180dfb7dea5b7bc3f`](https://github.com/NixOS/nixpkgs/commit/4bbf0bf05245022d6974831180dfb7dea5b7bc3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4bbf0bf05245022d6974831180dfb7dea5b7bc3f..pull/591191/head))
Merge: [`4945fca638159936da83d2d58efb8a92540856fe`](https://github.com/NixOS/nixpkgs/commit/4945fca638159936da83d2d58efb8a92540856fe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44957762601/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nyjzfav1c01iiqvi3ca03ai5q894mqhj-python3.14-laspy-2.7.0 \
  /nix/store/ylam4fjgjlv7j2bm9qw6x83fx4qfz7im-python3.13-laspy-2.7.0 \
  /nix/store/s4lpjjcmpbws716z6rdwbjgqx3chhz8v-python3.14-py3dtiles-12.1.1 \
  /nix/store/byk7mni4354bmgwnbykyj8mghx148win-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/zkkkihyvrfzaxwsm66vpysx5a8gl6cdd-python3.14-lazrs-0.9.0 \
  /nix/store/81vlz6sbv50l6rcl23cr11pfn7ys4y3z-python3.13-py3dtiles-12.1.1 \
  /nix/store/i3g825ifv7dbsgijhdv3ngpg9bdplpdk-python3.14-ouster-sdk-1.0.1-dist \
  /nix/store/pjpdc7cvkvx1gwi40a4wygs9cxr5nrkp-python3.14-laspy-2.7.0-dist \
  /nix/store/2n6syic05js07aa0jpp90dp91l7rw1gd-python3.14-ouster-sdk-1.0.1-dist \
  /nix/store/xhclil7l63lcq60b6lvg30q9i7ah5yhf-python3.14-ouster-sdk-1.0.1 \
  /nix/store/j5m510h10mfdpp9bs80x8szjbll707d7-python3.13-py3dtiles-12.1.1-dist \
  /nix/store/3i6pp95s2d7lvc4529vvsqap2ldka8ni-python3.13-lazrs-0.9.0 \
  /nix/store/08wvhjf1qz9fpapcwpw8sngh09cfs9vx-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/77i15g2g3k9pqaakib1bgygvk50isjv7-python3.13-ouster-sdk-1.0.1 \
  /nix/store/s9kkgd2w18acpxk4l4f0sr210hdvpa27-python3.14-ouster-sdk-1.0.1 \
  /nix/store/fr1scymfy3g0x04m2ykxlmg3sbk0sjb7-python3.13-laspy-2.7.0-dist \
  /nix/store/p35mjln4pvaha81vc812csabzrws1b67-python3.13-ouster-sdk-1.0.1-dist \
  /nix/store/chlsy3knyp3ialf7wjiqz3396i8l8scm-python3.14-lazrs-0.9.0-dist \
  /nix/store/nqx3v2g6zdwyizfyilrws2bj5sgb2hd6-python3.13-lazrs-0.9.0-dist \
  /nix/store/i4jhf4kxnl1n6a5rzspkmpx67k1p8mv6-python3.14-py3dtiles-12.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7fygamnvwsyihxj1pvh21c8lmi6fffq4-python3.14-py3dtiles-12.1.1 \
  /nix/store/56nmdl5hgzy0zlhwyygfi5x64jpd684v-python3.14-py3dtiles-12.1.1 \
  /nix/store/j3yai9217527g8rzlxpgp7gaq9f7cfq2-python3.13-laspy-2.7.0 \
  /nix/store/n841sgx269gsqmc4jj2m70d8j0yz45wp-python3.13-py3dtiles-12.1.1 \
  /nix/store/5srnz3xblnx2gkpn7h68msxm7c62jbgg-python3.14-ouster-sdk-1.0.1-dist \
  /nix/store/cp8ynpnbp6pry3zabl68i29skq5c8ivh-python3.13-ouster-sdk-1.0.1-dist \
  /nix/store/kz3zrv2919gysw3fq19w6wanqi498p14-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/0f0436na06x9kf5sg8lyh8530kq3x6ws-python3.14-ouster-sdk-1.0.1 \
  /nix/store/qnfi16bvvb3a2bf64q63hi01ga7w6fd0-python3.14-lazrs-0.9.0 \
  /nix/store/jb4wrighs2bykk06z4rkicp4czn4x9yy-python3.14-ouster-sdk-1.0.1 \
  /nix/store/dc20qhncbb64qbbxk4x00sgw91xma79n-python3.14-laspy-2.7.0-dist \
  /nix/store/lwh3fz2j9s4lz17lnapl187sgphmdc61-python3.13-laspy-2.7.0-dist \
  /nix/store/pl7nz6469lp8w26cvjqizv605vrbbibk-python3.13-lazrs-0.9.0-dist \
  /nix/store/30m7cnzcj706jcn4lzyyaxb80bhlnvzv-python3.14-lazrs-0.9.0-dist \
  /nix/store/dynsn9vnwqs56jlhpxrl95xfxaz37l4d-python3.14-ouster-sdk-1.0.1-dist \
  /nix/store/b6jgnkghacl82d0vb1ijxnwyzbanrk6m-python3.13-lazrs-0.9.0 \
  /nix/store/i2zsp19hwwc5g8whpyhhq0hsj8r6hbc9-python3.14-laspy-2.7.0 \
  /nix/store/fs2jxg8whph9g2jwmf70da0m87h40n72-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/nkr9pff2aasm8mjrirxi0g0wzak8z1kw-python3.13-ouster-sdk-1.0.1 \
  /nix/store/0qxdpvlz4nxibrlbpsan8jxnzishysms-python3.13-py3dtiles-12.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0m1wzjr1pic20d3r3ywhw0s6k3y6y3di-python3.13-laspy-2.7.0-dist \
  /nix/store/630vikw7p1kx79hzwssk1wdracjiw22b-python3.14-laspy-2.7.0 \
  /nix/store/44dgnvlz5bx6j0s02l15lzqcnmrd7042-python3.14-lazrs-0.9.0 \
  /nix/store/q5wgfsj9pb0avnd17hhxxddyv6m2s83y-python3.13-lazrs-0.9.0-dist \
  /nix/store/ln5fnrq5mgsbfijqwrl740zm5p77kfk5-python3.13-laspy-2.7.0 \
  /nix/store/sgz261c3rmadskn8qwyrm9y19pbijfr6-python3.13-lazrs-0.9.0 \
  /nix/store/0l7y6as48h2y3rh26lq7rf56b5hi4hvr-python3.14-laspy-2.7.0-dist \
  /nix/store/3z0011yhyr0z73kyfinvmhdsfsyf2gwl-python3.14-lazrs-0.9.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- python313Packages.laspy
- python313Packages.lazrs
- ouster-cli
- python313Packages.ouster-sdk
- python314Packages.laspy
- python314Packages.lazrs
- python314Packages.ouster-sdk
- python313Packages.py3dtiles
- python314Packages.py3dtiles
- py3dtiles

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- python313Packages.laspy
- python313Packages.lazrs
- python313Packages.ouster-sdk
- ouster-cli
- python314Packages.laspy
- python314Packages.lazrs
- python314Packages.ouster-sdk
- python313Packages.py3dtiles
- python314Packages.py3dtiles
- py3dtiles

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- ouster-cli
- python313Packages.ouster-sdk
- python314Packages.ouster-sdk

  :white_check_mark: 4 packages built:

- python313Packages.laspy
- python313Packages.lazrs
- python314Packages.laspy
- python314Packages.lazrs
