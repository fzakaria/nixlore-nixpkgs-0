From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oath-toolkit: 2.6.14 -> 2.6.15
Date: Fri, 30 Oct 2026 14:53:34 +0000
Message-ID: <578693.c6525733449@nixpkgs.nixlore.dev>
In-Reply-To: <578693@nixpkgs.nixlore.dev>
References: <578693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578693#issuecomment-6525733449
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578693`
Commit: [`0c91618981360bcd2b5da263965b600b057bd87b`](https://github.com/NixOS/nixpkgs/commit/0c91618981360bcd2b5da263965b600b057bd87b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c91618981360bcd2b5da263965b600b057bd87b..pull/578693/head))
Merge: [`3015503f28a08d4c07c7ab35503404fc35720ef8`](https://github.com/NixOS/nixpkgs/commit/3015503f28a08d4c07c7ab35503404fc35720ef8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41054599413/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rb588jgjgx21q2cgpiyg39lbpxxpwrh-plasma-pass-1.3.1-dev \
  /nix/store/gxg1kkqdcpr1sp30nw82q3d3ysaid53f-ocserv-1.4.1 \
  /nix/store/diywcbz0ayl637mjk2yzzjim55xkz6zg-plasma-pass-1.3.1-devtools \
  /nix/store/cyk94lw4y66f3nk95f86zajx0j8ryc0a-plasma-pass-1.3.1 \
  /nix/store/b0qcrs7cihngxphhh535y068wnp3vpf1-sogo-5.12.12 \
  /nix/store/0naiz0m7hvx9abf9qnrvaarh7d36p40b-plasma-pass-1.3.1-debug \
  /nix/store/51m2wvz0vkh0kn5ij32651zs2yiz7qb6-oath-toolkit-2.6.15 \
  /nix/store/5i59nnfvdd3d2fswnl849vm3yv85ys7x-pass-otp-unstable-2026-05-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3z72mf414qdzd60kz1ksdyii9szp9i79-qemu-11.1.2-ga \
  /nix/store/0dkwn78g4i6vjqnn64dnh3lrq477g09z-ceph-csi-3.18.1 \
  /nix/store/a75gl8qnjb2b8x7fx41cbg51lbzniczp-ceph-20.2.4-dev \
  /nix/store/4zjyz8qkrhqb3f3l880qjhvskgnywihx-ceph-20.2.4-man \
  /nix/store/r5vcn4aryx3nr4msvjafq2m4m1l02l0i-ceph-20.2.4 \
  /nix/store/cp8fzzbi16vzrff48bmrlsp53p2ijzml-ceph-20.2.4-client \
  /nix/store/8hb6jbbdgsi90gz7z8drppvqqcz5gfk0-ceph-20.2.4-lib \
  /nix/store/sy0lpbwr3mnw95cap5vxmw317jpw3wdy-pass-otp-unstable-2026-05-12 \
  /nix/store/mssr9rp331vhi7mzxr74f40if86s7p5a-plasma-pass-1.3.1-devtools \
  /nix/store/b9n82y4sj4bcblqvnbidjsyw5ffjkygc-qemu-11.1.2-doc \
  /nix/store/4sdvycd8jl9qzpwy6a5qx2yz0pwy69lr-sogo-5.12.12 \
  /nix/store/pi959l8jg2sf92ym9f1xxwq3m3vzpbsj-ocserv-1.4.1 \
  /nix/store/z0pvsizf42prhmf6pmvv8s97fzmrppzx-plasma-pass-1.3.1-dev \
  /nix/store/2cp669jc4jhfpavcqh1cwfrjknndi5f0-qemu-11.1.2 \
  /nix/store/5cg93fchbg7wg1hfx6p5zk5qmqahdq3z-ceph-20.2.4-doc \
  /nix/store/84n440mq7r8c2r40fmgic50izd7shhcd-plasma-pass-1.3.1 \
  /nix/store/g5sxipady30g373200js64qb09chbnmb-oath-toolkit-2.6.15 \
  /nix/store/jmw3dy9w02iszw6kkhb1lih1js8j6lyj-qemu-11.1.2-debug \
  /nix/store/qys2kb08y0rbxjc5pvwa3rabdfllcw6f-plasma-pass-1.3.1-debug
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70fnlywk6yarq5zivnc44ggav8l56ygj-oath-toolkit-2.6.15 \
  /nix/store/gpika1mdcarilvr3x4bwcpjmcxwiqgwi-pass-otp-unstable-2026-05-12
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- sambaFull (samba4Full)
- qemu_full

  :white_check_mark: 5 packages built:

- oath-toolkit
- ocserv
- passExtensions.pass-otp
- sogo
- kdePackages.plasma-pass

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- ceph (ceph-client, ceph-dev, libceph)
- oath-toolkit
- ceph-csi
- passExtensions.pass-otp
- ocserv
- sogo
- qemu_full
- kdePackages.plasma-pass

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- oath-toolkit
- passExtensions.pass-otp
