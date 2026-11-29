From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openrazer: 3.12.4 -> 3.12.5
Date: Sun, 29 Nov 2026 23:59:15 +0000
Message-ID: <595101.c7264875844@nixpkgs.nixlore.dev>
In-Reply-To: <595101@nixpkgs.nixlore.dev>
References: <595101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595101#issuecomment-7264875844
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595101`
Commit: [`75497790be769f8c0408211e1ad3f0138a85a1d8`](https://github.com/NixOS/nixpkgs/commit/75497790be769f8c0408211e1ad3f0138a85a1d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75497790be769f8c0408211e1ad3f0138a85a1d8..pull/595101/head))
Merge: [`4a7f48c0908f3d195cc601f0a37be7ee6fdd4857`](https://github.com/NixOS/nixpkgs/commit/4a7f48c0908f3d195cc601f0a37be7ee6fdd4857)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325927657/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1zhsw2m18idmh1vxbjx1acdb3h3p8gd4-openrazer-3.12.5-6.18.65 \
  /nix/store/sxdk6rajqgdxz08rf2cxrryz9qdd635k-python3.14-openrazer-daemon-3.12.5-dist \
  /nix/store/7cans89hxrc9hnh7h1wkkhipimik85l7-razer-cli-2.3.2 \
  /nix/store/krxkvp5053j9d8kqvb60461f77gp752w-python3.13-openrazer-daemon-3.12.5 \
  /nix/store/n9ab3104mc00bzlj55sz3zpkmlpwiylg-python3.13-openrazer-daemon-3.12.5-dist \
  /nix/store/djmaijj2z97wyjdpya5ax98sh5ysm5jc-python3.13-openrazer-3.12.5 \
  /nix/store/5fgpnvs2ss865l5liqwl7h4sd72brjai-python3.14-openrazer-daemon-3.12.5 \
  /nix/store/r9f1ym0yb2gqw06739nwhsbk5c5g0m0z-razer-cli-2.3.2-dist \
  /nix/store/zdz6kad2r6y490j8shhnrg29psgx7ldi-python3.14-openrazer-daemon-3.12.5 \
  /nix/store/1fqc1gipvb9339jawy6mpacbzzgpfp3k-openrazer-3.12.5-6.12.119 \
  /nix/store/jrrp3yy79zijrl14wc0yvyza2n26vhma-openrazer-3.12.5-6.18.65 \
  /nix/store/f6cx5v4799xls7ghd7islsspmx16322l-python3.14-openrazer-3.12.5-dist \
  /nix/store/a2pf2j4f3a7ny67fg1ir3azbi3g4ffy1-python3.13-openrazer-daemon-3.12.5-man \
  /nix/store/ljvv1pbfxallb82rvh65s42zpmvd3158-polychromatic-0.9.8 \
  /nix/store/57zl0kicllbk6w8l7cbxzll4j81g0ghh-python3.14-openrazer-3.12.5 \
  /nix/store/rfhfn5lzdnzh5y09srqs14yb7d3vxp4g-openrazer-3.12.5-7.3.6 \
  /nix/store/jzsqr993vmyv2h09w2pmmfdz3bvfmbm3-python3.14-openrazer-daemon-3.12.5-man \
  /nix/store/x9f26mnjri69ridk4xdv3b9v1xdq3c1l-python3.14-openrazer-daemon-3.12.5-man \
  /nix/store/7fq0xcvdnnxzw9wbszbxf76c91xyxcp2-openrazer-3.12.5-7.3.6 \
  /nix/store/cv29x3b0yhz6hxgzb87bdplwf0gvm4vq-openrazer-3.12.5-7.3.6 \
  /nix/store/pwpfjqxlywnaks5yz1wn9grrx7rfbwnx-python3.13-openrazer-3.12.5-dist \
  /nix/store/y7adj45xhbm70kph9hjhzsw2al7p3i0w-openrazer-3.12.5-6.6.163 \
  /nix/store/qff4i82db4ym1if108gv3dnjfmrl67dw-python3.14-openrazer-daemon-3.12.5-dist \
  /nix/store/dhd4hcny1dm1598s9raj0gzcxxz57v4j-openrazer-3.12.5-6.1.193
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s9qk3as1hw51d419pwjlzf5gr560aasx-python3.13-openrazer-3.12.5-dist \
  /nix/store/5v666bw7a9mh42a0ymvx38zzj02p4jkn-openrazer-3.12.5-6.18.65 \
  /nix/store/1gm2mq0glq4yp8v0i75rf684ijffncn5-razer-cli-2.3.2-dist \
  /nix/store/ks2dbgc9m8bf0hm71lxwjfkdwzs9dsgn-python3.13-openrazer-daemon-3.12.5-man \
  /nix/store/xbvknfspr2krdkyglakc5882d19xyczi-openrazer-3.12.5-6.6.163 \
  /nix/store/jyhh36dh3w5cwxragd219n61fsg40jmr-razer-cli-2.3.2 \
  /nix/store/vdg23db1wrv1lcybdlfyxpklz70sv379-python3.14-openrazer-daemon-3.12.5 \
  /nix/store/pkgrgm8bmxh7r7bsfl44jylxw9rr6ci9-openrazer-3.12.5-6.12.119 \
  /nix/store/067qgz9y3wqyzvn3pa06plgs0yr9iq43-python3.14-openrazer-3.12.5 \
  /nix/store/m2xinrrbgi6h4x5c3q6a1xzibiyhhspb-python3.14-openrazer-daemon-3.12.5-man \
  /nix/store/6ba97iwrs1bvla8m27nl60rlkb1bp4fl-python3.14-openrazer-3.12.5-dist \
  /nix/store/f6g8fcc605lpr3m1fgly73zzqq5mb72j-openrazer-3.12.5-6.1.193 \
  /nix/store/4wdv9k3vp12ax3frffk94l0fmqzgf94k-python3.13-openrazer-daemon-3.12.5 \
  /nix/store/f1av2qmvkby30v42px02qfz1vwx1snk1-python3.14-openrazer-daemon-3.12.5-dist \
  /nix/store/m06hl79d8vjfs9hj8zr1nj7hn88azjz1-python3.14-openrazer-daemon-3.12.5-man \
  /nix/store/704pmh996linmmrqnibj5jwd3db15k81-polychromatic-0.9.8 \
  /nix/store/0gi1fbip988mi3ws22gkhb6pnw5jkccm-python3.13-openrazer-3.12.5 \
  /nix/store/hf6nwr4p6f91c2s46g5yindwx1b0y0pq-python3.14-openrazer-daemon-3.12.5 \
  /nix/store/xr83cqzk57vvayfn88hdl354sawr3x3q-python3.14-openrazer-daemon-3.12.5-dist \
  /nix/store/bwfbqi4w3dwk35dkc2ss1ldz5jfbizcs-openrazer-3.12.5-7.3.6 \
  /nix/store/p8bnjv0ywgxyhjcaqv79j7gzihrjw46c-python3.13-openrazer-daemon-3.12.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- linuxKernel.packages.linux_6_12.openrazer
- linuxKernel.packages.linux_6_1.openrazer
- linuxKernel.packages.linux_6_6.openrazer
- linuxPackages_latest.openrazer (linuxKernel.packages.linux_7_3.openrazer)
- linuxPackages_xanmod.openrazer (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod_latest.openrazer (linuxKernel.packages.linux_xanmod_latest.openrazer, linuxPackages_xanmod_stable.openrazer)
- linuxPackages.openrazer (linuxKernel.packages.linux_6_18.openrazer)
- linuxPackages_zen.openrazer (linuxKernel.packages.linux_zen.openrazer)
- python313Packages.openrazer
- python313Packages.openrazer-daemon
- python314Packages.openrazer
- python314Packages.openrazer-daemon
- openrazer-daemon
- razer-cli
- polychromatic

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- linuxPackages.openrazer (linuxKernel.packages.linux_6_18.openrazer)
- linuxKernel.packages.linux_6_1.openrazer
- linuxKernel.packages.linux_6_6.openrazer
- linuxKernel.packages.linux_6_12.openrazer
- linuxPackages_latest.openrazer (linuxKernel.packages.linux_7_3.openrazer)
- openrazer-daemon
- python313Packages.openrazer
- python313Packages.openrazer-daemon
- python314Packages.openrazer-daemon
- python314Packages.openrazer
- razer-cli
- polychromatic
