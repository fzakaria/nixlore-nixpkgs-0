From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell: 7.6.9 -> 7.7.0
Date: Mon, 30 Nov 2026 15:13:00 +0000
Message-ID: <588019.c7282628532@nixpkgs.nixlore.dev>
In-Reply-To: <588019@nixpkgs.nixlore.dev>
References: <588019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588019#issuecomment-7282628532
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 588019`
Commit: [`8d34e0e9412afac7d9abc9eaf7f92c887d618697`](https://github.com/NixOS/nixpkgs/commit/8d34e0e9412afac7d9abc9eaf7f92c887d618697) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d34e0e9412afac7d9abc9eaf7f92c887d618697..pull/588019/head))
Merge: [`b36bcb7f50cd9c24c0162281b320a9597e0691e8`](https://github.com/NixOS/nixpkgs/commit/b36bcb7f50cd9c24c0162281b320a9597e0691e8)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/46426081458/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/0fzqv1pzjx0qcivbzk6i1x39jpw85c1p-powershell-7.7.0 \
  /nix/store/8r425sj4yz5y5y435pzb6nl0xpzazwgm-atomic-operator-0.8.5 \
  /nix/store/ma3ch2sl8m36j5pfm2lypp6sj9s4639k-powershell-editor-services-4.7.0 \
  /nix/store/d9634wvbs68791iqp6hfnwwwslr1b60n-knowsmore-0.1.52 \
  /nix/store/n21qq5wkp21xa71vghglw64bx9lay7yy-python3.14-pypsrp-0.9.1 \
  /nix/store/08iwlsnbg5dpm348llc66dh2646x4y5v-python3.13-pypsrp-0.9.1-dist \
  /nix/store/kpickgxsbzny13f6zliymww4fan8ml3y-windmill-1.839.0 \
  /nix/store/frn292b4b97b0hhwddjflg98asqdipn5-piliplus-2.2.1-pubcache \
  /nix/store/7z16x0mnab53ramdz6ffakz0jmhh9xar-ilspycmd-11.2 \
  /nix/store/5rzmc49mh3xj00pmqjl3lqknkspdppzw-python3.14-pypsrp-0.9.1-dist \
  /nix/store/r62wk4nilrxsps3pcz81awwxqvki3m4s-python3.14-psrpcore-0.3.1-dist \
  /nix/store/5za0xc619d5l30dh96qm64l5vpdcd8as-knowsmore-0.1.52-dist \
  /nix/store/z8lm86vvx4wl604q59sc3vkci28fggjx-adscan-15.0.0 \
  /nix/store/2phf33zf60yjrsdprl02slspf1w0jd3g-python3.13-pypsrp-0.9.1 \
  /nix/store/b7qgprnbnfrmqjc636dhvsl8gfhb8nzw-ssh-mitm-6.0.1-dist \
  /nix/store/qyamcs58dk0faa8yg8i8jgzhm2054d7f-evil-winrm-py-1.7.0-dist \
  /nix/store/7j78bl2fz7ymsfpn8gx0qflr8ggy9na4-python3.14-psrpcore-0.3.1 \
  /nix/store/h7wx9zrdd4ag8ixnijnwhrvbbbhnwbg9-python3.13-psrpcore-0.3.1-dist \
  /nix/store/cwh9jsj50gb3xxa32kaq5ybdlvsi08k8-python3.13-psrpcore-0.3.1 \
  /nix/store/1dp1wrb7gj3ra00lgx7lw5pj70p77krz-piliplus-2.2.1-debug \
  /nix/store/mn4ss12683xkw8ad4q99qrm8hm1z9lmc-netexec-1.5.1 \
  /nix/store/cy1h6c2srhs40924fsbyvryy9zv5xxmr-atomic-operator-0.8.5-dist \
  /nix/store/jq35frgllmlf41y9l0yaj42n64aycb88-evil-winrm-py-1.7.0 \
  /nix/store/wmzjj0r09izdg2nw9p5mbbxq32vm3fl6-ssh-mitm-6.0.1 \
  /nix/store/nyc49wyffy6ha0v50cqd5h6c363p3qsh-netexec-1.5.1-dist \
  /nix/store/n0z8b4pl7mdqc9gyh7gg4jilbss3aq7k-adscan-15.0.0-dist \
  /nix/store/hyw7f44caxh349bz5hs6mgl9k5z2sj2n-piliplus-2.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/yvlwybk6rw5cg0nsskv8npnj02h3ywb5-ilspycmd-11.2 \
  /nix/store/xb0lzfamby4fs4cshmxichfvdxaswmd7-piliplus-2.2.1-debug \
  /nix/store/j5zbl88hnmrc94b01hy0ygfifx7a88j4-python3.13-psrpcore-0.3.1-dist \
  /nix/store/hlx7ggagcbcaickf6nm56aryipmkbjs4-python3.14-psrpcore-0.3.1-dist \
  /nix/store/8fhcc628hm0sf7vjxhzl2bdhqwns54j6-python3.13-psrpcore-0.3.1 \
  /nix/store/zff7lywfdbhlnl0brr4znl1nv3f1h9sb-python3.13-pypsrp-0.9.1 \
  /nix/store/90lmpwlvsh8xg57zhca6s1ccrlnhyds6-powershell-editor-services-4.7.0 \
  /nix/store/k6liapz1wj1hrdvjrl4gdpnvj00zjyxq-netexec-1.5.1 \
  /nix/store/csna3ny1k7qgahikylr5bbh8iw0bqz4h-knowsmore-0.1.52-dist \
  /nix/store/mnlrah5h7kvhsxx39sl7varscsf6d9nl-python3.14-pypsrp-0.9.1 \
  /nix/store/1hp3s576g6ia1afazmjwnl9yah38lydj-knowsmore-0.1.52 \
  /nix/store/h16z3z75yzm21lnkqczxvl61n09nd6s9-evil-winrm-py-1.7.0 \
  /nix/store/v0kvs303qdwjqfx1k8nxgwdiapd6c2l8-atomic-operator-0.8.5-dist \
  /nix/store/jw9x7c4n4cqjkmmxga4x51qdzb9l7lrr-netexec-1.5.1-dist \
  /nix/store/qkm3lshrcnbbl8xg7rf1cahvy2v1mqbq-ssh-mitm-6.0.1 \
  /nix/store/3b6llik4p2d2w09wzsrwsh9wlvdrpklf-windmill-1.839.0 \
  /nix/store/689z78ygkkrikv34z1dqdm8w5m4c9l85-python3.14-psrpcore-0.3.1 \
  /nix/store/n31jgrw1cxad813cnqbnxn8v6rvlg5yk-piliplus-2.2.1-pubcache \
  /nix/store/gzg46iy5bl3gibc39w5mpjr45xcmk1bv-adscan-15.0.0-dist \
  /nix/store/rg06lay5jvnwyxq6avlwpd1pa1gfnlx2-atomic-operator-0.8.5 \
  /nix/store/rn41282q3xr0n9hd58w4ig1gvvvm029i-python3.14-pypsrp-0.9.1-dist \
  /nix/store/fyzgxxwx8f8ah7lqyyksr95ldb481i4v-python3.13-pypsrp-0.9.1-dist \
  /nix/store/fdjzsn3zsz79zivwizi7f5cj9f3yzz2a-piliplus-2.2.1 \
  /nix/store/in81z28gmmy484jdnf2kqsnabs7msxs5-evil-winrm-py-1.7.0-dist \
  /nix/store/74awr5nwzdik1dw4y95kdl4nw83i4alx-ssh-mitm-6.0.1-dist \
  /nix/store/l6y0wckaznxnfks3n2b1m7y30i92mb9h-adscan-15.0.0 \
  /nix/store/2mjndydqj959ksnizc54gfgx02n185js-powershell-7.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/wc4cqsa698jx1ax1qiys7flhs5vp1676-ilspycmd-11.2 \
  /nix/store/0hmxmvmlzk3pcjvqzld90zf23pxn90pa-powershell-editor-services-4.7.0 \
  /nix/store/maph90b62fl6gmc4dx439m9b7x4bkiv0-powershell-7.7.0
```
---
### `x86_64-linux`
:white_check_mark: 15 packages built:

- atomic-operator
- ilspycmd
- evil-winrm-py
- knowsmore
- netexec
- powershell
- powershell-editor-services
- python313Packages.psrpcore
- python313Packages.pypsrp
- python314Packages.psrpcore
- python314Packages.pypsrp
- ssh-mitm
- windmill
- piliplus
- adscan

---
### `aarch64-linux`
:white_check_mark: 15 packages built:

- atomic-operator
- evil-winrm-py
- knowsmore
- ilspycmd
- netexec
- powershell
- powershell-editor-services
- python313Packages.psrpcore
- python313Packages.pypsrp
- python314Packages.psrpcore
- python314Packages.pypsrp
- ssh-mitm
- windmill
- adscan
- piliplus

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- ilspycmd
- powershell
- powershell-editor-services
