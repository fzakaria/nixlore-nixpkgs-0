From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.udtools: 0.2.8 -> 0.2.9
Date: Fri, 30 Oct 2026 07:26:54 +0000
Message-ID: <580743.c6517351393@nixpkgs.nixlore.dev>
In-Reply-To: <580743@nixpkgs.nixlore.dev>
References: <580743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580743#issuecomment-6517351393
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580743`
Commit: [`a49c4d2204e1d97ae84ba1378dc1a2b213693a1c`](https://github.com/NixOS/nixpkgs/commit/a49c4d2204e1d97ae84ba1378dc1a2b213693a1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a49c4d2204e1d97ae84ba1378dc1a2b213693a1c..pull/580743/head))
Merge: [`196fcf08409cc300597972365629a9d6809b41cb`](https://github.com/NixOS/nixpkgs/commit/196fcf08409cc300597972365629a9d6809b41cb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007044868/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/saqvxnxpdiq9xvwrmwkmy2nawczwkdka-python3.14-stanza-1.15.0-dist \
  /nix/store/93xwn8q0v4gib6kqwr3zn9a40xy3kxyx-python3.13-libretranslate-1.9.6 \
  /nix/store/500h5lakx6j9k3rjdja5jxpbbhajn57x-python3.13-libretranslate-1.9.6-dist \
  /nix/store/n8kxykg4hindl19g0ydjc1xiak5mbnrc-python3.14-translatehtml-1.5.3 \
  /nix/store/pdv0b8gc97xq3wfkc14r1vx7c2m66glk-python3.13-stanza-1.15.0-dist \
  /nix/store/gbidiis8590m2bhmm7bgv8nz9wpm6sfj-python3.13-stanza-1.15.0 \
  /nix/store/c492bf1r8lxqzfy9k4lkkwxyqs24hsgr-python3.14-stanza-1.15.0 \
  /nix/store/nhj01mj12fn6xf00smf9han9qmhd0cy2-python3.14-libretranslate-1.9.6 \
  /nix/store/1g5yn9f4zn6flg4345gp00viv4mqb4hl-python3.13-udtools-0.2.9 \
  /nix/store/7cc2055yvglxfj9m7aqk3sqm97ssgj7s-python3.13-argostranslate-1.11.0 \
  /nix/store/7x77wgaf5jc1snywxqmnm1zxy00clzbj-python3.13-argostranslate-1.11.0-dist \
  /nix/store/qa1s32z48xszcclrj6hkhrpbwchkgpi7-python3.13-translatehtml-1.5.3 \
  /nix/store/y6n7h4jv6qg65xwvwp733m37cfhj3wq3-python3.13-udtools-0.2.9-dist \
  /nix/store/a82wsm8jb1kpwgfnyvbqljpf1s2qlyiw-python3.13-cltk-2.0.4-dist \
  /nix/store/z8w1djrkjh4pcqvr7r8jsxmmnfay63n0-python3.14-argostranslate-1.11.0-dist \
  /nix/store/1rar4vfg5wbk6ifx9yvml2q3wav6fy45-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/9z0d8bja6lsbrj4mlaq2vhr389pxyr0n-python3.14-argos-translate-files-1.4.4 \
  /nix/store/rcjgl2grlxsmfyxxhaid23a034xnr0sj-python3.14-libretranslate-1.9.6 \
  /nix/store/n19906bsspzw21w7m1civ1gjh1d8aini-python3.13-argos-translate-files-1.4.4 \
  /nix/store/35mnmwjljjbdfci63wlmn99gi3z5q72x-python3.14-translatehtml-1.5.3-dist \
  /nix/store/i3mcxpy0raadbf39bjw4hy3apiw1nynx-python3.14-libretranslate-1.9.6-dist \
  /nix/store/0myw4wdx6f0d92vnvpjb9nq9h2vqh8yv-python3.14-argostranslate-1.11.0 \
  /nix/store/b0i5mjq6ypx3rkr4zhmgfi1nf95qyic6-python3.13-cltk-2.0.4 \
  /nix/store/pzhkpxzbsa34bmlafhybyxxgnsn92dhc-python3.14-cltk-2.0.4-dist \
  /nix/store/i58skcspr2a1yaz0nx8532w4g9iyv3kn-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/q32qslqwiy2bd260d2vcyfds2565gbx6-python3.13-translatehtml-1.5.3-dist \
  /nix/store/ln7201pjbbvpr097wzrid7av4qqxxzy0-python3.14-libretranslate-1.9.6-dist \
  /nix/store/97hzqbx6z6p0870r4w2cbrkwh93s03b3-python3.14-udtools-0.2.9-dist \
  /nix/store/g4rzdg30rm3y3q83hv3hhyd2q6nzfzxd-python3.14-udtools-0.2.9 \
  /nix/store/j45ppfmccy89mbm14sn653f4yk55dbij-python3.14-cltk-2.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxizb58nwacg77h954zpylgi3vw8vksw-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/0c0vb9zighvbk9g7gzqrvbjipb0cbnwq-python3.13-udtools-0.2.9-dist \
  /nix/store/jd92g3fgbsp9plmjwqa19il0hchlwk32-python3.14-libretranslate-1.9.6-dist \
  /nix/store/zwax1j7rylhqv458av8gwy67nlwiyk5r-python3.14-stanza-1.15.0 \
  /nix/store/afigw9h4v2r0w03cvy3kys9yzxnry2zz-python3.14-libretranslate-1.9.6-dist \
  /nix/store/4cw8gnh16wvl1crfy5rn3w2jj141i7yn-python3.13-translatehtml-1.5.3 \
  /nix/store/gzl577krmfc7rdd24c1l9xd6dlaz8p3i-python3.14-stanza-1.15.0-dist \
  /nix/store/hphj36hvwppgc743698sdfj72acxkrc8-python3.14-cltk-2.0.4 \
  /nix/store/ny90krya41qgmynmk16ss1gvwsr5xs9i-python3.14-argostranslate-1.11.0-dist \
  /nix/store/svahpaz8b237c0lvxh6k65mmbn5sb6jl-python3.13-cltk-2.0.4 \
  /nix/store/i84nr7s7g04r2i4psvs42s2nffp2w1bz-python3.14-argostranslate-1.11.0 \
  /nix/store/6sy79vppbra8iw9nsfghqxy0w3aslfss-python3.14-translatehtml-1.5.3 \
  /nix/store/wga4f9ds4pafwdisw0p3g3aygmqz931p-python3.13-cltk-2.0.4-dist \
  /nix/store/b2ixnkj31kvhy1q9hdqzm85h66qi7djf-python3.13-libretranslate-1.9.6-dist \
  /nix/store/06cjx1ihqq1yfs4pjr1qwfsnp63byjfw-python3.14-translatehtml-1.5.3-dist \
  /nix/store/3a2wpg8cmidakgfk6j84mmv1bqxn4lmd-python3.14-argos-translate-files-1.4.4 \
  /nix/store/l5429zasl0yrw5frmwj9r21x86h1dwkd-python3.14-udtools-0.2.9 \
  /nix/store/1zapmcdsa567j4j87chnpl12mpz1diap-python3.13-translatehtml-1.5.3-dist \
  /nix/store/6arll3gr9bfxh9039bx5nrhm8vl96kal-python3.14-libretranslate-1.9.6 \
  /nix/store/rdcg8w8y8xyy71di808m4lp8f15bkprz-python3.13-argostranslate-1.11.0 \
  /nix/store/vsxfmh8bb1fkrm8lsppklf1y3ky8lr02-python3.13-argos-translate-files-1.4.4 \
  /nix/store/jjgy84fzg479ajvy1xnd0s6rc3fqzywa-python3.13-stanza-1.15.0-dist \
  /nix/store/3i7rrkdp9baw2pa0pihw1arwg5q7bx0w-python3.13-argostranslate-1.11.0-dist \
  /nix/store/8k13zsfn9nrbzllmb7dkpwd2ic41h3c3-python3.13-stanza-1.15.0 \
  /nix/store/0i07mccg1zgiww43m2cic3r6sqlrryiw-python3.13-libretranslate-1.9.6 \
  /nix/store/y8nx5clpn488rvg9rnlmla6rza9q5xxz-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/43skn6n5pv69w0yhfswy96fv38gw9p68-python3.14-udtools-0.2.9-dist \
  /nix/store/ry5dz41vnsfxc01kiph7mm86nhhil1qr-python3.14-libretranslate-1.9.6 \
  /nix/store/cig4r2a4nvjm5pwj06j9yrv4r5pfk37r-python3.14-cltk-2.0.4-dist \
  /nix/store/9q8p1dsppvv7dn2vkk203lhp6fz3npv6-python3.13-udtools-0.2.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/axgghv9cgdp5bkwsfdqln5lgkki7asrm-python3.13-translatehtml-1.5.3 \
  /nix/store/7dzf0xcra3ygf0lx2c700p5lljh16q22-python3.14-translatehtml-1.5.3-dist \
  /nix/store/ksvw4h4c5r5j2lip38gpi6vrw5hdp4m0-python3.14-cltk-2.0.4 \
  /nix/store/ydplw7xliklyshcy73xg19pywq69a390-python3.14-translatehtml-1.5.3 \
  /nix/store/bbrl8a82mdh7f0f8ssqb4yc3nmk58j6k-python3.14-libretranslate-1.9.6 \
  /nix/store/3p9l87hfnqgihk7fnc951xs7a8bk3d3d-python3.13-udtools-0.2.9 \
  /nix/store/8s6h212ypy187qhkingm1601akz1jii0-python3.13-cltk-2.0.4-dist \
  /nix/store/yz4qpdmdpv6b5yylma4rlysv1l6cbjiz-python3.13-libretranslate-1.9.6 \
  /nix/store/m6blxz6smd9xwk5szs85wb2xrxn8r0y4-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/qljswbq5rvdg4wd3yirxn2lb24h3m1j3-python3.14-stanza-1.15.0-dist \
  /nix/store/k8nv41a4dpzilimh80pdlhsr1rsif0c7-python3.13-translatehtml-1.5.3-dist \
  /nix/store/392fn2brgzszw0ad856xw789kbnjmkbi-python3.14-udtools-0.2.9-dist \
  /nix/store/vyx0mn74vqyny293fr2c2991yrlgvigx-python3.14-udtools-0.2.9 \
  /nix/store/vqr4hx6zxyqhrh96jp226h7f8ny1bakz-python3.14-argostranslate-1.11.0-dist \
  /nix/store/90jg9ncxvxyr3q4y1d6446d36jf4dq63-python3.13-stanza-1.15.0-dist \
  /nix/store/z15rfimvxnqp3vsck1i7r2bh9s5ai181-python3.13-libretranslate-1.9.6-dist \
  /nix/store/abhavknwkrvq7jqnjwvh3bcc7lx2gb8v-python3.14-cltk-2.0.4-dist \
  /nix/store/b2zf8vnkh040m8aycw7ga43vwc40c16i-python3.14-libretranslate-1.9.6 \
  /nix/store/rqlli6vc99f0qc6cnr6210ynn8x8nb7s-python3.14-argos-translate-files-1.4.4 \
  /nix/store/vsr8ry0kfrwqh5rnwrp8akkc5imc10hz-python3.14-libretranslate-1.9.6-dist \
  /nix/store/hqsri0cmcmgvbg44jp0z1h25b10bg0qb-python3.13-stanza-1.15.0 \
  /nix/store/30b6a86g2fsn9xfz322pnp49bdi4xlnz-python3.13-cltk-2.0.4 \
  /nix/store/wra7firgf12cahahfhxr5zf4xh68zla4-python3.14-stanza-1.15.0 \
  /nix/store/779zylbqhqaixjw3ic4acy906lzfifb0-python3.14-libretranslate-1.9.6-dist \
  /nix/store/dbdsh1cn66zj40mxcvx4dmc5glhjqvw2-python3.13-argos-translate-files-1.4.4 \
  /nix/store/w6q8lix2hwn3jysaq03p4bkn1g0qrh4z-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/f5nh1yi58f8f80a5wmln1v4hp3336hgw-python3.14-argostranslate-1.11.0 \
  /nix/store/aq2dxzmf10q33rznbnsgdxx11q5rjwyy-python3.13-udtools-0.2.9-dist \
  /nix/store/y4gy2lwih05wy9hkdysnnrnr73l25f3w-python3.13-argostranslate-1.11.0-dist \
  /nix/store/rhzfp52qhl54a50059lr39gygzips3k6-python3.13-argostranslate-1.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- python313Packages.argostranslate
- python313Packages.argos-translate-files
- libretranslate
- python313Packages.cltk
- python313Packages.translatehtml
- python313Packages.udtools
- python313Packages.libretranslate
- python313Packages.stanza
- python314Packages.cltk
- python314Packages.libretranslate
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.udtools
- python314Packages.argos-translate-files
- python314Packages.argostranslate

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- python313Packages.argostranslate
- python313Packages.argos-translate-files
- libretranslate
- python313Packages.libretranslate
- python313Packages.translatehtml
- python313Packages.udtools
- python313Packages.cltk
- python313Packages.stanza
- python314Packages.cltk
- python314Packages.libretranslate
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.udtools
- python314Packages.argos-translate-files
- python314Packages.argostranslate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 15 packages built:

- libretranslate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.libretranslate
- python313Packages.stanza
- python313Packages.translatehtml
- python313Packages.udtools
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.libretranslate
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.udtools
