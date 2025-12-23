From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs-review: 3.5.1 -> 3.6.0
Date: Tue, 23 Dec 2025 03:08:33 +0000
Message-ID: <473473.c3684907017@nixpkgs.nixlore.dev>
In-Reply-To: <473473@nixpkgs.nixlore.dev>
References: <473473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473473#issuecomment-3684907017
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473473`
Commit: [`e377fbce494401abd9e5aedd9648c72021333031`](https://github.com/NixOS/nixpkgs/commit/e377fbce494401abd9e5aedd9648c72021333031) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e377fbce494401abd9e5aedd9648c72021333031..pull/473473/head))
Merge: [`bf4144ac6fddcade2c50ede156ae16af07b09b72`](https://github.com/NixOS/nixpkgs/commit/bf4144ac6fddcade2c50ede156ae16af07b09b72)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20449842175

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473473-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9ydrp8gpanjmi2hgwss08qvvdhz1mk2w-chirpstack-concentratord-4.5.3 \
  /nix/store/ljklmr913b01mpjff7bbc8g1ziqjqmhs-corto-2025.07 \
  /nix/store/sqbg7c0qfkclpil9b6yhzjxvzydwknw2-crush-0.22.1 \
  /nix/store/0cw6r70armddvbmmnybxzm98g77rg4ys-gcalcli-4.5.1 \
  /nix/store/iqb3mcwryzp8b178ai5yqdqhfn04d777-gcalcli-4.5.1-dist \
  /nix/store/rpgy3hswz72qbhv3bwi6ggqwpmdyl33a-kcl-0.12.3 \
  /nix/store/3l2mi4qmv82qq91n0wyiqlhl90j1vcra-nix-update-1.14.0 \
  /nix/store/x3yf0shv8990y0fsslcdxzyhk85p61ms-nix-update-1.14.0-dist \
  /nix/store/1c6nqrk3pjylzj1gf0sndb1zprhajr4k-nixpkgs-review-3.6.0 \
  /nix/store/gqnzh46d1rj18dm34y2siflwjgy55ar0-nixpkgs-review-3.6.0-dist \
  /nix/store/5qgl59a6514wn8afaw3nlfm2mv8ldi1p-nix-update-1.14.0 \
  /nix/store/nwhsh6frpb1ix6yian515yqxl7hljb08-nix-update-1.14.0-dist \
  /nix/store/j5mrm5xjppprwgvqps6njck6fq3awb5k-nixpkgs-review-3.6.0 \
  /nix/store/dijrwy966xhnarz49gwpzlsnbns9vahv-nixpkgs-review-3.6.0-dist \
  /nix/store/vc4psw9x2f0qbvs6r8i8a65j9ls43k70-nix-update-1.14.0 \
  /nix/store/cp9593s6r1fffcaa5274sqd4ckxncdzv-nix-update-1.14.0-dist \
  /nix/store/c74svc2g0kyhk9i5kkaz1w0cd38v5a19-nixpkgs-review-3.6.0 \
  /nix/store/08zikln2jhlckf3hg97k7arkyrdylsgw-nixpkgs-review-3.6.0-dist \
  /nix/store/pjgiyblvlzrw22nhpwb42f5dlbj84g4y-localtunnel-2.0.2 \
  /nix/store/8nsdl1s1085b6wzvya2in1hnrv2w2my9-mdwatch-0.1.16 \
  /nix/store/ln09qm671y7fa86w8ck537wjkw9km83a-meshlab-2025.07 \
  /nix/store/dhmsqyimiwhqdadaa7hivvbrjwzrg2zs-mlv-app-1.15 \
  /nix/store/rrn5hkrww9gk0pycxdpv5ybzkir9ijzw-nix-update-1.14.0 \
  /nix/store/8cfb8rj0qpz9a032940f4zzflsq6bv2l-nix-update-1.14.0-dist \
  /nix/store/g8gzlwc73ly0zs6c3fl1ipqsmb349k51-nixpkgs-review-3.6.0 \
  /nix/store/5v0nfi2mdqmbwzr99kbb9ka3r9f3aj9q-nixpkgs-review-3.6.0-dist \
  /nix/store/m82kmziz1v5jk4kn82m02cxqinxapmpn-nixpkgs-review-3.6.0 \
  /nix/store/1sdvvripxvcr1sg7diaisyblyk98jqsk-nixpkgs-review-3.6.0-dist \
  /nix/store/rmhshyrsx3bdscbhgn0mdimxzbjbbd1z-python3.12-pymeshlab-2025.7 \
  /nix/store/xabh885gsp9dsw8p1r707ziv9gdjf2ip-python3.13-pymeshlab-2025.7 \
  /nix/store/zrxccpgv6cdwddypsm4z0ry9mjv3kmbp-sus-compiler-0.3.0-unstable-2025-08-28 \
  /nix/store/2sxv277r9fi8h3mxhgjhkk1visnc29lm-nexus-2025.05 \
  /nix/store/ig6z3vqvhvini8vmz9snf2jj4s4qwgp1-nexus-2025.05-bin \
  /nix/store/v9havni8l4ccjqn2p0p1bx20j6lnw9s4-xosd-xft-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473473-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nfyaa9hvy4mmgia5mhpw27kr7p6g9j5w-chirpstack-concentratord-4.5.3 \
  /nix/store/i85ryxpn6aklgyasfi2qpp3n6aaax8kx-corto-2025.07 \
  /nix/store/3c8893lgraqfrbdfslhgbrglbjnjb80m-crush-0.22.1 \
  /nix/store/qrjbhdgi49njxb2nkl1h20bmv16m2pa0-gcalcli-4.5.1 \
  /nix/store/k73i4pr3g4n169x2a4xbzrj0v3vp4i5k-gcalcli-4.5.1-dist \
  /nix/store/xapfx293z5hyjbhcd7dxfh9xlkqdyb52-kcl-0.12.3 \
  /nix/store/c8gsmc6xksha8zj4pjr9kdl8dkdw77q4-nix-update-1.14.0 \
  /nix/store/6jd3x4jwp5b6d8bx65kajbd1kv9y5ya0-nix-update-1.14.0-dist \
  /nix/store/wrxyqj0ar02nqcxckcamvbwrzdm6sf46-nixpkgs-review-3.6.0 \
  /nix/store/8q73jmw324dwlc9jhdqyrmr5kjsv5n0w-nixpkgs-review-3.6.0-dist \
  /nix/store/6501sdz53iz7h1s00ywgis4c2vygzl60-nix-update-1.14.0 \
  /nix/store/mcp2p17vp62cz9jf640hi188c67hnzf8-nix-update-1.14.0-dist \
  /nix/store/8x22xnq0d35yh8bziii7q1cwkxrw7a8i-nixpkgs-review-3.6.0 \
  /nix/store/ksl66j4pn8ym1g3mf9f92gk0asiz7xxn-nixpkgs-review-3.6.0-dist \
  /nix/store/5xi7njksn0vjpl2l64kr336q4vjm3xy5-nix-update-1.14.0 \
  /nix/store/m7kdgcqg3ik5317yjq79xmc5j3f0pfz7-nix-update-1.14.0-dist \
  /nix/store/q3vx023g1sn97m9cn4fbxmzz17xybgsv-nixpkgs-review-3.6.0 \
  /nix/store/dx2ws79bvfg74k7v7p83fngi4zgvfalk-nixpkgs-review-3.6.0-dist \
  /nix/store/s5i4s56zyabwnqnm929m2sx9zjzjavw4-localtunnel-2.0.2 \
  /nix/store/7zab935307qidf735khnk8ipcz57wax2-mdwatch-0.1.16 \
  /nix/store/alq83c6ys4qafi501rcp1dwir7ksqj20-meshlab-2025.07 \
  /nix/store/dsk61nj581k81hnykbnh21axrhqvv14i-nix-update-1.14.0 \
  /nix/store/grw5bf53axy9jq88wcsvjwrgbg1lybzx-nix-update-1.14.0-dist \
  /nix/store/q6pnmmg4l1axk0h02fdbf39hl0hkk3wh-nixpkgs-review-3.6.0 \
  /nix/store/9hbgmg2bi0hk21xq1lzi74xfbw4k3nkj-nixpkgs-review-3.6.0-dist \
  /nix/store/7rd1qwjjc4fand92rg2sfi9sswn4spl7-nixpkgs-review-3.6.0 \
  /nix/store/k9ng2bifw8x2dmmgv2kx9g3iy8mgiv1m-nixpkgs-review-3.6.0-dist \
  /nix/store/2q16n6fhlm623y6ar6y3xiv2mapwpsc4-python3.12-pymeshlab-2025.7 \
  /nix/store/7a2dm9w5y59svymcsxwhr66z7lz7maq5-python3.13-pymeshlab-2025.7 \
  /nix/store/jdyva0sl4dgfn5yv6h6my4wnf6b09z5n-sus-compiler-0.3.0-unstable-2025-08-28 \
  /nix/store/myzxzyqn1fqyfcbnadx0ik61p8zsrwxb-nexus-2025.05 \
  /nix/store/b1ypvr0n4c6bx05n22n90vh00npsvvjh-nexus-2025.05-bin \
  /nix/store/in2kcjymwrqskd362gaawvk0b4q5kzw1-xosd-xft-1.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473473-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zjr39p0fvxswkm62zd77zibxahmz1kba-corto-2025.07 \
  /nix/store/xlx7vp5sddcfzx54b17gl7yfgkb99mnr-gcalcli-4.5.1 \
  /nix/store/aqnxvf6xx9grg9190kj0q99jfgk3a1xv-gcalcli-4.5.1-dist \
  /nix/store/w8pygdds277bq9fxca7f6ypzmxprac0k-kcl-0.12.3 \
  /nix/store/h2g0b32l0yba92w0sbb90jnvg73dglxp-nixpkgs-review-3.6.0 \
  /nix/store/1ygrm09vh9gcj3cmpaki8lvhg5a3ifcr-nixpkgs-review-3.6.0-dist \
  /nix/store/5z3lr2n5bnxsd545nm3biml5rv048p9a-nix-update-1.14.0 \
  /nix/store/xh92j37k5ayn5q3r11ig4jwcz1xgk25k-nix-update-1.14.0-dist \
  /nix/store/ggaybvcw22nb2azsxkcy579iv8z1vxap-nixpkgs-review-3.6.0 \
  /nix/store/ycx3q486223cyxga7hfi8j937rl2fadb-nixpkgs-review-3.6.0-dist \
  /nix/store/rnkhnfz4cg6haqx10a5xaqzayvixmlfz-nixpkgs-review-3.6.0 \
  /nix/store/f9ba2s0v60bhc03f3y0spp605722f8rd-nixpkgs-review-3.6.0-dist \
  /nix/store/zh8kmr5i9qd1z61lg5gcpmwgwrqbg14a-localtunnel-2.0.2 \
  /nix/store/78kpsc0dh2y338dcm1jgqrbzvv2fp2zd-nix-update-1.14.0 \
  /nix/store/nhp9x997va1fpj9kpl00ny7gqdpmlp0p-nix-update-1.14.0-dist \
  /nix/store/4f6dmirrvsblrfa1z14rxkgfgvsggmrv-nixpkgs-review-3.6.0 \
  /nix/store/bb73n6vai0wybbpg2cbbxfj5wxgaymw3-nixpkgs-review-3.6.0-dist \
  /nix/store/pn3ldi9nspw6811sdmc2gl5y7wm33691-nixpkgs-review-3.6.0 \
  /nix/store/nzz5vbcpmb26hcsfvi87xd8wsa2bkycp-nixpkgs-review-3.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473473-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w60fpagnw11cv74bkrk9x32r2xhwj6bf-corto-2025.07 \
  /nix/store/ny5m7sqx1m5vsjq82pdxpwqqkmyrs1ak-gcalcli-4.5.1 \
  /nix/store/lirlzxc432xczdhkf3v60h6n4g6v1yg0-gcalcli-4.5.1-dist \
  /nix/store/gxi7is94hnzfy5pfw9dz6jqqvr3l1mrj-kcl-0.12.3 \
  /nix/store/8w224sihsm3v4xsmy6b5an5r88bvh4hi-nixpkgs-review-3.6.0 \
  /nix/store/hhs751hwz2h3kn89yp2zw4hahg00xxgk-nixpkgs-review-3.6.0-dist \
  /nix/store/3p021knpgr689mi5ws8azrwjv4cry86v-nix-update-1.14.0 \
  /nix/store/klfbgsa4b5sylsji88qcngxz9by25ix4-nix-update-1.14.0-dist \
  /nix/store/qnpnzd9n4y5ic65xd5gzwj38y12dj768-nixpkgs-review-3.6.0 \
  /nix/store/kazhx35k5c610vp310922kfx88xlknj4-nixpkgs-review-3.6.0-dist \
  /nix/store/273v908qnm79dnk8lsl43k377yn9rv6x-nixpkgs-review-3.6.0 \
  /nix/store/pixn0fi53vsjs4qibijg7d9avmgcs6hn-nixpkgs-review-3.6.0-dist \
  /nix/store/y6i0fjdc6hhspqqffccgbkkb9qixh7h3-localtunnel-2.0.2 \
  /nix/store/73drkrjqli8znvk56k23nmiwkg9f9886-nix-update-1.14.0 \
  /nix/store/xjp2gr01626dc7z34cbb277snhjdgblm-nix-update-1.14.0-dist \
  /nix/store/857dbb2b5iyxlnlgg6qgdcpl71bws0k5-nixpkgs-review-3.6.0 \
  /nix/store/hpbsld5bw6za6xx86ganri7fy0s0nm7w-nixpkgs-review-3.6.0-dist \
  /nix/store/4frrfxhbw84w0l0l4hzjj74zswhfd7g5-nixpkgs-review-3.6.0 \
  /nix/store/8ql5r6vzanfq0jgdhzqyqarg8ai76qa4-nixpkgs-review-3.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 34 packages built:

- chirpstack-concentratord
- corto
- crush
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_93.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_93.nixpkgs-review.dist)
- localtunnel
- mdwatch
- meshlab
- mlv-app
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- python312Packages.pymeshlab
- python313Packages.pymeshlab
- sus-compiler
- vclab-nexus
- vclab-nexus.bin
- xosd-xft

---
### `aarch64-linux`

  :white_check_mark: 33 packages built:

- chirpstack-concentratord
- corto
- crush
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_93.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_93.nixpkgs-review.dist)
- localtunnel
- mdwatch
- meshlab
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- python312Packages.pymeshlab
- python313Packages.pymeshlab
- sus-compiler
- vclab-nexus
- vclab-nexus.bin
- xosd-xft

---
### `x86_64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- crush
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- mdwatch
- meshlab
- python312Packages.pymeshlab
- python313Packages.pymeshlab
- sus-compiler
- vclab-nexus
- vclab-nexus.bin

  :white_check_mark: 19 packages built:

- corto
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_93.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_93.nixpkgs-review.dist)
- localtunnel
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist

---

Error logs: `x86_64-darwin`

crush
<pre>Building subPackage ./internal/tui/components/dialogs/quit
Building subPackage ./internal/tui/components/dialogs/reasoning
Building subPackage ./internal/tui/components/dialogs/sessions
Building subPackage ./internal/tui/components/files
Building subPackage ./internal/tui/components/image
Building subPackage ./internal/tui/components/logo
Building subPackage ./internal/tui/components/lsp
Building subPackage ./internal/tui/components/mcp
Building subPackage ./internal/tui/exp/diffview
Building subPackage ./internal/tui/exp/list
Building subPackage ./internal/tui/highlight
Building subPackage ./internal/tui/page
Building subPackage ./internal/tui/page/chat
Building subPackage ./internal/tui/styles
Building subPackage ./internal/tui/util
Building subPackage ./internal/update
Building subPackage ./internal/version
buildPhase completed in 10 minutes 5 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }</pre>

mdwatch
<pre>   Compiling aho-corasick v1.1.4
   Compiling num-conv v0.1.0
   Compiling bitflags v2.10.0
   Compiling pulldown-cmark v0.13.0
   Compiling powerfmt v0.2.0
   Compiling regex-syntax v0.8.8
   Compiling httparse v1.10.1
   Compiling serde_json v1.0.145
   Compiling hashbrown v0.16.1
   Compiling unicode-xid v0.2.6
   Compiling adler2 v2.0.1
   Compiling utf8parse v0.2.2
   Compiling utf-8 v0.7.6
   Compiling ryu v1.0.20
   Compiling time-core v0.1.6
   Compiling equivalent v1.0.2
   Compiling simd-adler32 v0.3.8
   Compiling indexmap v2.12.1
   Compiling miniz_oxide v0.8.9
   Compiling time-macros v0.2.24</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- crush
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- mdwatch
- meshlab
- python312Packages.pymeshlab
- python313Packages.pymeshlab
- sus-compiler
- vclab-nexus
- vclab-nexus.bin

  :white_check_mark: 19 packages built:

- corto
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_93.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_93.nixpkgs-review.dist)
- localtunnel
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist

---

Error logs: `aarch64-darwin`

crush
<pre>Building subPackage ./internal/tui/components/dialogs/quit
Building subPackage ./internal/tui/components/dialogs/reasoning
Building subPackage ./internal/tui/components/dialogs/sessions
Building subPackage ./internal/tui/components/files
Building subPackage ./internal/tui/components/image
Building subPackage ./internal/tui/components/logo
Building subPackage ./internal/tui/components/lsp
Building subPackage ./internal/tui/components/mcp
Building subPackage ./internal/tui/exp/diffview
Building subPackage ./internal/tui/exp/list
Building subPackage ./internal/tui/highlight
Building subPackage ./internal/tui/page
Building subPackage ./internal/tui/page/chat
Building subPackage ./internal/tui/styles
Building subPackage ./internal/tui/util
Building subPackage ./internal/update
Building subPackage ./internal/version
buildPhase completed in 4 minutes 14 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }</pre>

mdwatch
<pre>   Compiling futures-util v0.3.31
   Compiling futf v0.1.5
   Compiling idna v1.1.0
   Compiling ppv-lite86 v0.2.21
   Compiling tokio-util v0.7.17
   Compiling rand_core v0.9.3
   Compiling block-buffer v0.10.4
   Compiling crypto-common v0.1.7
   Compiling aho-corasick v1.1.4
   Compiling bitflags v2.10.0
   Compiling time-core v0.1.6
   Compiling adler2 v2.0.1
   Compiling serde_json v1.0.145
   Compiling regex-syntax v0.8.8
   Compiling powerfmt v0.2.0
   Compiling utf-8 v0.7.6
   Compiling httparse v1.10.1
   Compiling num-conv v0.1.0
   Compiling hashbrown v0.16.1
   Compiling simd-adler32 v0.3.8</pre>
