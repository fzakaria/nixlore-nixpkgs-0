From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] melpa-packages: updated 2025-12-23 (from overlay)
Date: Tue, 23 Dec 2025 15:55:31 +0000
Message-ID: <473610.patch.54065e45e99d@nixpkgs.nixlore.dev>
In-Reply-To: <473610@nixpkgs.nixlore.dev>
References: <473610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473610/commits/54065e45e99d77f409ae35d0bc1fd98db8efe067
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 3073 ++++++++++-------
 1 file changed, 1794 insertions(+), 1279 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index dac08861f790..5c6fc5cf6c94 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1598,20 +1598,20 @@
   "repo": "xenodium/acp.el",
   "unstable": {
    "version": [
-    20251127,
-    1649
+    20251219,
+    2135
    ],
-   "commit": "8f82c9a65bb44ba2aad452bfa2a62c443bc12fb1",
-   "sha256": "0kgb7ir65kh2112i0gsanhniqk5li021p4g2fs6w3vis8ygsz2wc"
+   "commit": "7b67facc657a7388a53ea8bba5d6e7eba20fa3e0",
+   "sha256": "0znm5qihx2qy3hgw0idg8j7bnhz8k3yaadff3y6696qckdh0qlnr"
   },
   "stable": {
    "version": [
     0,
-    7,
+    8,
     1
    ],
-   "commit": "f9dd828c7bfb209523e907cc947668924ff9f1bf",
-   "sha256": "04sd5qwfd3cgb8anfa7ygs4pjl1k9d0crf033cs3ymhi2lfmiq8i"
+   "commit": "9caa610d8d56b1001c6a5d17bddb508f1734f5b6",
+   "sha256": "0dialj0qjkz1i8i7d500n86z5qpzllm71fl2y73s98sbxq2bl1mk"
   }
  },
  {
@@ -1858,11 +1858,11 @@
   "repo": "louabill/ado-mode",
   "unstable": {
    "version": [
-    20250719,
-    1831
+    20251201,
+    2259
    ],
-   "commit": "d03e2aab90cce83485b095297921ba0e24f43c69",
-   "sha256": "1x0nm6ij0j6bb1vjlg05zhz35bv1lr98pjlnzvk1h6k98l9rrih7"
+   "commit": "0bf66c877e5773ae8e86d4bee286f29a4abd56e9",
+   "sha256": "03vz59b81yg54z736mirkr5vxj5f47c2vhmwsv0irfhhzqvis59h"
   },
   "stable": {
    "version": [
@@ -2136,28 +2136,26 @@
   "repo": "xenodium/agent-shell",
   "unstable": {
    "version": [
-    20251128,
-    1431
+    20251221,
+    2111
    ],
    "deps": [
     "acp",
     "shell-maker"
    ],
-   "commit": "17aa148caa685b0a23c978098ffdeb59fe2c2682",
-   "sha256": "0drvxr9s4d33x8vwig5kwsjc85xs4ar59g46ra94a3fy1jc59dqq"
+   "commit": "013d968e387f489d6e977dfd90b96c13279f357f",
+   "sha256": "0rxb89bdp2lqqjw3qyxhkwmh7h35pvz135sqx2qsk89cdrz03r7z"
   },
   "stable": {
    "version": [
-    0,
-    18,
-    1
+    152
    ],
    "deps": [
     "acp",
     "shell-maker"
    ],
-   "commit": "3803449d80318bb4005fd9509ebc8a669750ceea",
-   "sha256": "0876j6a9wwcg6n7giwbvnyxfjka42b5vadnnbrvxv8vkxf6nsrj0"
+   "commit": "d3c7c7edcbf4a310915082474aab2d23922796ec",
+   "sha256": "12zxb8v5dbk2k49s2a6qmljr7s4rx3qp0rfnrl3nska3slz24yxj"
   }
  },
  {
@@ -2303,8 +2301,8 @@
   "repo": "tninja/aider.el",
   "unstable": {
    "version": [
-    20251125,
-    23
+    20251201,
+    133
    ],
    "deps": [
     "magit",
@@ -2312,8 +2310,8 @@
     "s",
     "transient"
    ],
-   "commit": "6f6472586413f59cce992ecaa79276e3b56212ca",
-   "sha256": "1932ghif057mxm9nz1213gf8j26ispl6ikfr90hrlag168c2f630"
+   "commit": "5c2c093f20e14ca5f47ebbb35d4e198550f9fffc",
+   "sha256": "0hdxmkp8gd3ryj3i17d7gfb2x38522xlk8n911vdb2nb64p1yxw7"
   },
   "stable": {
    "version": [
@@ -2339,16 +2337,16 @@
   "repo": "MatthewZMD/aidermacs",
   "unstable": {
    "version": [
-    20251122,
-    1547
+    20251203,
+    2318
    ],
    "deps": [
     "compat",
     "markdown-mode",
     "transient"
    ],
-   "commit": "1158314ef4319fd7f0c0eb84a1d17250a6b5648f",
-   "sha256": "13kzhv3fn4161b2wcdg09ynzcg6siyymqchj6fgav0kg41aicyz5"
+   "commit": "6d0c41d1cfd24821fb32933edf8c0c2a9bb8c847",
+   "sha256": "0mwh2ikw3kkbphm2f8grgygmib51azwisp5s7nljb17aq7ncdk3h"
   },
   "stable": {
    "version": [
@@ -2602,19 +2600,19 @@
   "repo": "alezost/alect-themes",
   "unstable": {
    "version": [
-    20251109,
-    1013
+    20251205,
+    1503
    ],
-   "commit": "cd188417e66d29ac79235e40f745fa160e2b9421",
-   "sha256": "0a6mm3vhfqxdi04y60bfjlsyv9b12p0fwwzz00q8y4gdzxadk79d"
+   "commit": "b1f97e4bc0dc6ec91c7e9999fbe9fa371016463b",
+   "sha256": "1xzvndk9iyblvgv2snw8r82dw6xjd9lwdmv99j3j3lanxbc1i58p"
   },
   "stable": {
    "version": [
     0,
-    10
+    11
    ],
-   "commit": "89560047934c236d05ea6b911c0c63702a8e06f3",
-   "sha256": "190clnm5x4hpzrq2wp18vxg6614ly3ciyv0y1sm9rfr9w9z5i0ya"
+   "commit": "032dfebede02d44c167328f95c7ea5846d340e3c",
+   "sha256": "1bx8kd34j9w77hw44nv9gipwkqa3q9zx87r5gpyddzblrsvixq8d"
   }
  },
  {
@@ -3044,8 +3042,8 @@
  },
  {
   "ename": "amber-glow-theme",
-  "commit": "106fea07ef7cb988cad2260792a844b680abde79",
-  "sha256": "0dxmqs1sa5wzdkzqk562awyifsz10jsjcs4v7x5fy398v7m3z4hs",
+  "commit": "ed003ab9ae6be92e4a606a99ec05bf925e1b9a83",
+  "sha256": "1ymw8a5ckfbxas3qb76amnh113hww9524m02c6kzxp0wpzgqk99y",
   "fetcher": "github",
   "repo": "Umer-Arif/unique-emacs-theme-pack",
   "unstable": {
@@ -3458,11 +3456,11 @@
   "repo": "anki-editor/anki-editor",
   "unstable": {
    "version": [
-    20251107,
-    1231
+    20251222,
+    1345
    ],
-   "commit": "9289601129d42c4621a87fde856e077847314dcc",
-   "sha256": "1rxmj3mxvqcxqkgd4qvh6fa9asd4iqd3qvk07vm8bff7253mzsci"
+   "commit": "59d75f6b6b632c2616c85ff19f39cb9e85a3d8a7",
+   "sha256": "091hlynq7yj0cn82mnj12wh1x8b7d1j8wk1gir65hrz6xiclwbsh"
   }
  },
  {
@@ -3991,11 +3989,11 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20251128,
-    1951
+    20251213,
+    2023
    ],
-   "commit": "436cd94b3e01c8c4314645417ce40b1acdb5d2cb",
-   "sha256": "0ddaplrzkcp26b5bni3l8np7gn623ijdak8fd0ifrnxnga6i3hdl"
+   "commit": "8a6b75008d0cb5c5dabb08281ad2393ba4341d1c",
+   "sha256": "1rl088zp1r37ycpx1lqxxn1va2qpyadj0xj420wdyc4s8zb94jl6"
   },
   "stable": {
    "version": [
@@ -4384,20 +4382,20 @@
   "repo": "sachac/artbollocks-mode",
   "unstable": {
    "version": [
-    20250327,
-    1744
+    20251211,
+    1624
    ],
-   "commit": "1ef30f2cabaa2054e77d66eb7999381dde26eb18",
-   "sha256": "07b116cn3gv35pffxcfwn1nadxdh356j8w4n6pc42rvgxycjrxs4"
+   "commit": "63d20ed2846226f45b35eded69a776143a772ea4",
+   "sha256": "0x3f5pnv28fh48jz8zy00h7kzjh2f754jds8f71px6smnzzfh2pm"
   },
   "stable": {
    "version": [
     1,
-    1,
-    2
+    2,
+    0
    ],
-   "commit": "583c7048a1b09cd79554423d5115f5ddd129d190",
-   "sha256": "133c1n4ra7z3vb6y47400y71a6ac19pyji0bgd4kr9fcbx0flx91"
+   "commit": "63d20ed2846226f45b35eded69a776143a772ea4",
+   "sha256": "0x3f5pnv28fh48jz8zy00h7kzjh2f754jds8f71px6smnzzfh2pm"
   }
  },
  {
@@ -5033,30 +5031,29 @@
   "repo": "jyp/attrap",
   "unstable": {
    "version": [
-    20250605,
-    1039
+    20251221,
+    914
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "1ff353ea82beb4a338cc3979b62d69701d6bc877",
-   "sha256": "14ppmy0cd4pwd0q60v6g5b008x4bm1rl6ikrr9llvhjqvwmjpfn6"
+   "commit": "2cb8d146635a4e1fb92a027551253629c6f55a1b",
+   "sha256": "0ixxgp3fvx67a6a9xm4z25iaw9mbliyijxr30aj8pd3ski6i8c5b"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
    "deps": [
     "dash",
     "f",
-    "flycheck",
     "s"
    ],
-   "commit": "4cf3e4a16255997e7c3c39682a72866a0a37dd4b",
-   "sha256": "0wqc7bqx9rvk8r7fd3x84h8p01v97s6w2jf29nnjb59xakwp22i7"
+   "commit": "2cb8d146635a4e1fb92a027551253629c6f55a1b",
+   "sha256": "0ixxgp3fvx67a6a9xm4z25iaw9mbliyijxr30aj8pd3ski6i8c5b"
   }
  },
  {
@@ -6263,17 +6260,17 @@
  },
  {
   "ename": "autoscratch",
-  "commit": "3a7d9122d09bb952c1ae34cf0104cb82a0f6e2b5",
-  "sha256": "01h33w3w9isjwz1mcr87zflhgnc14f8655la0h9bf3033jnbi5g8",
-  "fetcher": "github",
-  "repo": "TLINDEN/autoscratch",
+  "commit": "1313ff637b89103e237dd371f4d2dee24545e055",
+  "sha256": "176b99n6qznragz18z2rzykflx7m6y06bwzlnidk5vq0nsgx2i0z",
+  "fetcher": "codeberg",
+  "repo": "scip/autoscratch",
   "unstable": {
    "version": [
-    20230612,
-    719
+    20251217,
+    1834
    ],
-   "commit": "c5cf26b41f86aeb9f8bc64da2fe484ece807ac19",
-   "sha256": "0sypalcyz6lmcqmddcl0wjxvry1mpdpzni7z7z2m3fnwcgx201hx"
+   "commit": "c56cc89dc4a51e0d5966391d78849dc391634bb5",
+   "sha256": "16r2qk907sgh3xzzxgww9q7i8z02w44f5wcirfjyj9pbsf0g9ja1"
   }
  },
  {
@@ -7096,11 +7093,11 @@
   "repo": "tinted-theming/base16-emacs",
   "unstable": {
    "version": [
-    20251123,
+    20251214,
     144
    ],
-   "commit": "94505fbd01acb4af3f742a584aea6203dd7d5029",
-   "sha256": "1yi2fd6rpb81gzkd2hlwsrsgk21lqilb8ii1hdz3za63afy95hhc"
+   "commit": "4166d35bb193f0d619072d671fbb1c76b750eb6f",
+   "sha256": "1s7n9rfjqm1zsj5sgvd3rkf8hpmrxrarf3qk1wkziir2vk6xkh6m"
   },
   "stable": {
    "version": [
@@ -7801,10 +7798,10 @@
  },
  {
   "ename": "berry-theme",
-  "commit": "5b4f894550eaf41d04bb2884f34d8da2901e90d2",
-  "sha256": "00xidbi6fr4kk4kgvimhbjnmh2ggy2b39a2pv0k1cd07sinphkbm",
+  "commit": "ed003ab9ae6be92e4a606a99ec05bf925e1b9a83",
+  "sha256": "1w6klmgv484z9cnk0bprldaz4hwprxw1907p7hfipkj0x5ha4922",
   "fetcher": "github",
-  "repo": "madara123pain/unique-emacs-theme-pack",
+  "repo": "Umer-Arif/unique-emacs-theme-pack",
   "unstable": {
    "version": [
     20250224,
@@ -7993,19 +7990,19 @@
   "repo": "kristjoc/bible-gateway",
   "unstable": {
    "version": [
-    20251008,
-    1132
+    20251219,
+    2150
    ],
-   "commit": "fb79e01beb9b3499c230da034f9eb1f8639a8139",
-   "sha256": "01s7vw8z0h0v3yczhli7h82hab1i6jc7ljfn5zxz21r52ir6g3vq"
+   "commit": "c9769ead9dc0bc9dbde015dfc367342a2c1c4bc3",
+   "sha256": "0xbgb6vb37l54yf5849w10brdzp47l17ql4pxy68zfr21q6g4vn2"
   },
   "stable": {
    "version": [
     1,
-    2
+    4
    ],
-   "commit": "fb79e01beb9b3499c230da034f9eb1f8639a8139",
-   "sha256": "01s7vw8z0h0v3yczhli7h82hab1i6jc7ljfn5zxz21r52ir6g3vq"
+   "commit": "b16fe8da14a90ee785d77d8c8c2af94df39a04bd",
+   "sha256": "1x92yxnhbyvhp4amw1m01vmyccxsfvv4nwvcy76kkhpni9dzsyvf"
   }
  },
  {
@@ -8246,14 +8243,14 @@
   "repo": "tarsius/bicycle",
   "unstable": {
    "version": [
-    20251101,
-    1937
+    20251212,
+    2319
    ],
    "deps": [
     "compat"
    ],
-   "commit": "baeb42c79fa213c1e47ab1158c01abdf0a4c54d3",
-   "sha256": "0mihvfhs3klm3ydc9zicfs4cpbyg48wdkw0wp7nk6bifa8a28j7s"
+   "commit": "80643a60f8066cba20a51f419be0c168af7fcbd7",
+   "sha256": "0mhwvv7q743d3m4il8ds1j8qskb9qbp541v89g6sqbz3f4d32am9"
   },
   "stable": {
    "version": [
@@ -9030,14 +9027,14 @@
   "repo": "lapislazuli/blue.el",
   "unstable": {
    "version": [
-    20251119,
-    2110
+    20251204,
+    2112
    ],
    "deps": [
     "magit-section"
    ],
-   "commit": "9aaf48ee5cb9731c0bfcc5368da3ba1a6fc06804",
-   "sha256": "1mk7hlcxsa6ssh0aixskf00h86d6xyrvncnhxzdia9xjp28lgkaw"
+   "commit": "1d130e8042dcbe8eca0bf87c2adc60d6a7287150",
+   "sha256": "0290fi2drxqf5axak6cjgkjc83dz2znc13w41xqkd7whzr17xfmf"
   }
  },
  {
@@ -9353,11 +9350,11 @@
   "repo": "ideasman42/emacs-bookmark-in-project",
   "unstable": {
    "version": [
-    20251126,
-    519
+    20251214,
+    537
    ],
-   "commit": "9602be7da3fbd78ca6a94ca28f67ace08d82d497",
-   "sha256": "15pbwq84nv4rl2lxbpclnwwq0c5nc941z243akb11kd0yxrqapr9"
+   "commit": "7839b4c9cd79d3993774867a97c9c5cf83944862",
+   "sha256": "1cd617p5d195m05lvmvihk13hmmwg4pxji23dryvd59xrl87zclh"
   }
  },
  {
@@ -9407,16 +9404,16 @@
   "repo": "jyp/boon",
   "unstable": {
    "version": [
-    20250527,
-    1749
+    20251212,
+    1343
    ],
    "deps": [
     "dash",
     "expand-region",
     "multiple-cursors"
    ],
-   "commit": "b562e2dbcb089e37ff5a1276f6a5663af6dc15e1",
-   "sha256": "0qyxh8p9nc28gp1r76mazs383cg5mfhyxkcxm0ssfxqv8svvyrcp"
+   "commit": "28b3ff88673d73a4a907a47c22e82864a5c7a031",
+   "sha256": "0988lf0faqzkj3kh7jxac4xf5ffnwy9xa1gv8a7lzygv1kgvh99d"
   },
   "stable": {
    "version": [
@@ -9440,15 +9437,15 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20251119,
-    1634
+    20251130,
+    1841
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "2669e518b176dc3abc0b40d9557e3f8356cda87c",
-   "sha256": "01gayd8wn7ac9hliy1vy9ckspy0xsir57xi036nypq88gdwvj89a"
+   "commit": "eea04635be203f500a9f94024416518b84649528",
+   "sha256": "17rgki7zbj1s8ldpfg8k5nv0l8rzc90n5rq4d3ywrq69ak8w58jp"
   },
   "stable": {
    "version": [
@@ -9838,11 +9835,11 @@
   "repo": "browse-kill-ring/browse-kill-ring",
   "unstable": {
    "version": [
-    20231104,
-    1450
+    20251208,
+    1041
    ],
-   "commit": "03cc18c08a549568edb6bc710c307c19bc507ef3",
-   "sha256": "0bvcs6zsp2yinr71cnvyb40a2vwv2p0v98bhjxcfl19namalh7p3"
+   "commit": "26ea5759c996e782abadc61b85c5f9324d1d1dae",
+   "sha256": "1wr0adcbb6l9ma5lnjq37w0f7m7w7vw77f7jvm53x3vw0cpz3mmv"
   },
   "stable": {
    "version": [
@@ -10155,11 +10152,11 @@
   "repo": "ideasman42/emacs-buffer-name-relative",
   "unstable": {
    "version": [
-    20251016,
-    2312
+    20251214,
+    600
    ],
-   "commit": "089ef7a1ea3156f900aeb7e0674e780fd230ecda",
-   "sha256": "0apz4z6hzy8nnsvsra316nsw5xqxd3j9dqf9zq799vqv4diswa9c"
+   "commit": "a2e902c04ab68ec52b7c721d89a999f8eb2daae2",
+   "sha256": "1cx9f2bvcaapbk2xjrc0331ghgqx0rl650slc1sj7r9m05cjv6sd"
   }
  },
  {
@@ -11516,25 +11513,25 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20251115,
-    1822
+    20251221,
+    1843
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a3f190328df26f89046b9bfd2ae0adb859c102bd",
-   "sha256": "1hvdqrr0nbgimzx74srkmfk9fqgh44hvgfph048mrr0saf4mv4qj"
+   "commit": "281ef8d6f44faa12d6eb9990366ac4bc920c62b1",
+   "sha256": "0s2pirvws93nrrfcz1bwzbvmzgd5sv4hrf2012i5ag42c0skdqmh"
   },
   "stable": {
    "version": [
     2,
-    3
+    4
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a3f190328df26f89046b9bfd2ae0adb859c102bd",
-   "sha256": "1hvdqrr0nbgimzx74srkmfk9fqgh44hvgfph048mrr0saf4mv4qj"
+   "commit": "281ef8d6f44faa12d6eb9990366ac4bc920c62b1",
+   "sha256": "0s2pirvws93nrrfcz1bwzbvmzgd5sv4hrf2012i5ag42c0skdqmh"
   }
  },
  {
@@ -11554,11 +11551,11 @@
   "stable": {
    "version": [
     1,
-    2,
+    3,
     0
    ],
-   "commit": "d135c9ca5e15219eaf131dfce1a41afdbaea9aab",
-   "sha256": "1ix6zi7dy1lrn80cfxsnakq6z4ip5ks3rkczswysy6nrnbhjfdv8"
+   "commit": "7dbb95989721016f8b590245ec7528c6ff03d1fe",
+   "sha256": "18pv2nkqbr8ypajm4vk64dkrcnlganwd9qqnzgabvbsr60s77xky"
   }
  },
  {
@@ -11844,28 +11841,28 @@
   "repo": "kickingvegas/casual",
   "unstable": {
    "version": [
-    20251121,
-    2150
+    20251202,
+    2123
    ],
    "deps": [
     "csv-mode",
     "transient"
    ],
-   "commit": "9b0a3e60e9dac97fcb0a3a937d4c1f0c637e15b8",
-   "sha256": "1arxmcgibrpb8wr0y8s9wyas07g9n3zf4w3f17a3zmbjn0xjdqkm"
+   "commit": "f38fb5e5d850d96d57559526bff973f41cf73940",
+   "sha256": "10hdhpgsxhvyi6ybcvlfhwm88q34sgsb43jvgg7m4jm98n1nvima"
   },
   "stable": {
    "version": [
     2,
     11,
-    1
+    2
    ],
    "deps": [
     "csv-mode",
     "transient"
    ],
-   "commit": "9b0a3e60e9dac97fcb0a3a937d4c1f0c637e15b8",
-   "sha256": "1arxmcgibrpb8wr0y8s9wyas07g9n3zf4w3f17a3zmbjn0xjdqkm"
+   "commit": "f38fb5e5d850d96d57559526bff973f41cf73940",
+   "sha256": "10hdhpgsxhvyi6ybcvlfhwm88q34sgsb43jvgg7m4jm98n1nvima"
   }
  },
  {
@@ -12487,16 +12484,16 @@
   "repo": "worr/cfn-mode",
   "unstable": {
    "version": [
-    20251123,
-    907
+    20251214,
+    908
    ],
    "deps": [
     "f",
     "s",
     "yaml-mode"
    ],
-   "commit": "346324ff624b68bc478204c1ae909147346ba701",
-   "sha256": "0gyin25kwckhz4vkg45kirscwrj2hpj8dz9nql51dff72sf6r541"
+   "commit": "3eaff0fa545774761fb6b86783b5c9e538a825b6",
+   "sha256": "0jmh2ymc1z15800w924dmnf9s0lhrq3016zqvn29v4y0g5b7282l"
   },
   "stable": {
    "version": [
@@ -12760,28 +12757,28 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20251119,
-    744
+    20251217,
+    1818
    ],
    "deps": [
     "shell-maker",
     "transient"
    ],
-   "commit": "83b327ba55cd116d892a9b44f00bc65543b7c22e",
-   "sha256": "15rsnmb3k1rf9g3dkmc900mzsanfvjmbpg3774gsbb4h278c01jl"
+   "commit": "e240b1a9004c1452b8bcb5279b4fa79d9f60def7",
+   "sha256": "04bxrx48qsf3wfcyzfhdgbcik5ws3p5afj13kl50v3jw45ci0md3"
   },
   "stable": {
    "version": [
     2,
     30,
-    2
+    4
    ],
    "deps": [
     "shell-maker",
     "transient"
    ],
-   "commit": "c5b9394fed338eb5bb129590aa29edb14f6d9ba7",
-   "sha256": "0jyhcy27g4dpcd49a2f23smmnxjsvbdzpa71207svillrgiafg8f"
+   "commit": "7a91afaddcb33ce2bd933844fa312fd89b3a47bd",
+   "sha256": "0bq9p4pg59pvr4lck90xv72glyhfibsv5v6f1ic2pp01v40s478y"
   }
  },
  {
@@ -13809,16 +13806,16 @@
   "repo": "pprevos/citar-denote",
   "unstable": {
    "version": [
-    20250614,
-    2046
+    20251220,
+    2230
    ],
    "deps": [
     "citar",
     "dash",
     "denote"
    ],
-   "commit": "9223c052d8583d5a9faa7f7237daedbbd55e9553",
-   "sha256": "10fshqxww7141f1y43my07wx9i4kyiykh10xq84g4k8a2vd615jf"
+   "commit": "0c04d022ff2c992ec233938a14cbfc4f4914c431",
+   "sha256": "18x45fkadz1mx1qq3q5rgxmcws1pqkv4dxvkwarp49x23fm7mvjq"
   },
   "stable": {
    "version": [
@@ -15005,20 +15002,20 @@
   "repo": "clojure-emacs/clojure-ts-mode",
   "unstable": {
    "version": [
-    20251112,
-    927
+    20251202,
+    1521
    ],
-   "commit": "31f12ea1e386fe0e8eb3641e8b55bd0103eeb111",
-   "sha256": "1i8lcbycxkhmhckwydx1p27alsb8844vqvcsgg1bvjkgvk986ynr"
+   "commit": "96fdffcbe9e1b8ebf9ad14e23b06f62cc3422e22",
+   "sha256": "1j78j9ig2x3g8qgsdrs38r3v0rva48c074d7kyag1aa0p7s37kr0"
   },
   "stable": {
    "version": [
     0,
-    5,
-    1
+    6,
+    0
    ],
-   "commit": "66cdee12e950f147e523849bcaf74c403ce06bad",
-   "sha256": "1nhz174z5vdjsvv2xzb32l0v8qgkac35lwmppck2bc4lrf5g3c52"
+   "commit": "96fdffcbe9e1b8ebf9ad14e23b06f62cc3422e22",
+   "sha256": "1j78j9ig2x3g8qgsdrs38r3v0rva48c074d7kyag1aa0p7s37kr0"
   }
  },
  {
@@ -15064,15 +15061,16 @@
   "repo": "magit/closql",
   "unstable": {
    "version": [
-    20251101,
-    1940
+    20251215,
+    1734
    ],
    "deps": [
     "compat",
+    "cond-let",
     "emacsql"
    ],
-   "commit": "4a60723ae4bfe809a9affcf3306cb40e0ca1ca6c",
-   "sha256": "110xlykmgd77z908l54kws7qcgj9hk7r33zmbk13dabl3wf8yzzk"
+   "commit": "cbead2f2958449e6a1c4e93e956ef20c56593bc0",
+   "sha256": "1kcbzj21mkfmmn1awax1hb24ykw7dxg52xb93bqabk26vh5qxnjj"
   },
   "stable": {
    "version": [
@@ -15258,20 +15256,20 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20251119,
-    1357
+    20251208,
+    1833
    ],
-   "commit": "a0c7f1d29c77fd5c862b087f9d2442c84798a4b6",
-   "sha256": "105j8a74n712p9vzqcxb5ckap5vwpxfxv95xd9prwicjpbv0mij7"
+   "commit": "485f11a780435eb6495b79227d3237383778ac3e",
+   "sha256": "0qcnrrcdj4kbx76q73y5a0iiww5vc9ickyjp26f3l9dkrp41y9yw"
   },
   "stable": {
    "version": [
     4,
     2,
-    0
+    1
    ],
-   "commit": "a0c7f1d29c77fd5c862b087f9d2442c84798a4b6",
-   "sha256": "105j8a74n712p9vzqcxb5ckap5vwpxfxv95xd9prwicjpbv0mij7"
+   "commit": "485f11a780435eb6495b79227d3237383778ac3e",
+   "sha256": "0qcnrrcdj4kbx76q73y5a0iiww5vc9ickyjp26f3l9dkrp41y9yw"
   }
  },
  {
@@ -15435,10 +15433,10 @@
  },
  {
   "ename": "code-awareness",
-  "commit": "1d5b6a9073ab474cf66b283bf996fdd9fc017b7b",
-  "sha256": "1k9x0xa9jz2azc65zwcy182dakz201hkxkry5idz79fd424sy5jf",
+  "commit": "899d8bebad73b4d2d404d769a8c147b5984219ff",
+  "sha256": "1w5jvxk1ngiqr6q2zvrrmix73l95vsd4r0df2c7yvs4yws7idmqd",
   "fetcher": "github",
-  "repo": "codeawareness/kawa.emacs",
+  "repo": "CodeAwareness/kawa.emacs",
   "unstable": {
    "version": [
     20251117,
@@ -15815,14 +15813,14 @@
   "repo": "ankurdave/color-identifiers-mode",
   "unstable": {
    "version": [
-    20250709,
-    134
+    20251205,
+    2247
    ],
    "deps": [
     "dash"
    ],
-   "commit": "162e56caa183c16f252b3e0a9dc816e5baaaea28",
-   "sha256": "1dx9rqvh7vgq8jygl5h1206jnn7s4w7b1gpqx1fvyafb4zyi06k4"
+   "commit": "a868ccaeb2be5109391f8cb66004c9f457f0506f",
+   "sha256": "0h6lrlkkbclwhhh664nld27z28fmdp4am2ga79427mzpb8llpkl9"
   },
   "stable": {
    "version": [
@@ -16975,16 +16973,16 @@
   "repo": "pkryger/company-forge.el",
   "unstable": {
    "version": [
-    20251101,
-    1346
+    20251217,
+    942
    ],
    "deps": [
     "company",
     "forge",
     "ghub"
    ],
-   "commit": "17f20cf41bd8711e1e8d9c93a7385dad55754ff0",
-   "sha256": "1ig8a8qsyxlx0ch8m7gx2fw8rflkr7xsg4frzghl14lk4wf0r65l"
+   "commit": "690410aff610b55dac4b43d02c8f549803d46e7a",
+   "sha256": "16yqd2jz4i9zf5zjyjp1n5xgb0vw67ck34ihhf4ki071i9zpghiy"
   }
  },
  {
@@ -18661,8 +18659,8 @@
   "repo": "necaris/conda.el",
   "unstable": {
    "version": [
-    20250719,
-    140
+    20251201,
+    2104
    ],
    "deps": [
     "dash",
@@ -18670,8 +18668,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "8a1a934a2de576d4158b1b12329be4f5be931a4a",
-   "sha256": "1gfsxlcv4rzihf9w65n10lagn4q5wvpg29lqs4xdn8lvgc7wycvp"
+   "commit": "82b9f77a7f7d5c6ea91e06c5bd54d8a43a75f977",
+   "sha256": "0d2kbr6kvacyd6skdgwm14z7hy7xdqlz6mvjzsfa1pfn84yigvd8"
   },
   "stable": {
    "version": [
@@ -18727,17 +18725,17 @@
  },
  {
   "ename": "config-general-mode",
-  "commit": "35763febad20f29320d459394f810668db6c3353",
-  "sha256": "1pqivnyb1yljzs3fd554s0971wr9y6g1dx3lgym9gi5jhpyza38z",
-  "fetcher": "github",
-  "repo": "TLINDEN/config-general-mode",
+  "commit": "1313ff637b89103e237dd371f4d2dee24545e055",
+  "sha256": "0skjwk10plbv3i2h7hwl4mv91515gys37xi8zjr7xnyyjjlpz9a1",
+  "fetcher": "codeberg",
+  "repo": "scip/config-general-mode",
   "unstable": {
    "version": [
-    20171024,
-    1840
+    20251217,
+    1842
    ],
-   "commit": "b4a8e6ba0bb027a77e4a0f701409f3e57bb2e4c0",
-   "sha256": "115sk0h6i1bfnxw1v11719926cvnq7gyisjcysvkam40hp3d5fx5"
+   "commit": "f92cc6d9b3f3cc49e58cea2b10ad3c2e8aced813",
+   "sha256": "1mff2c266rra82p6jdxdxwj210wk2jrq0c6a3zvh9j8k0rnmmv5y"
   }
  },
  {
@@ -18884,25 +18882,25 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20251123,
-    1137
+    20251129,
+    758
    ],
    "deps": [
     "compat"
    ],
-   "commit": "e82f398a702a55b081e36e49b38fce6edf39be54",
-   "sha256": "0dcvj9v57zck6xc47ga6ybv0gv1j2nvs35y89cp6lrpgylzrlj7l"
+   "commit": "d0370320d9fdde5ac6e0a27720f51138315af882",
+   "sha256": "1qhmlig5z5gmavzw4l7ml3rqgr6aa7as80wxrdigf5i6mdn58z67"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f2965873f94815c6a7e742bf2303135a6f59b24e",
-   "sha256": "0m4fsvz73pfbi4cglihvv6h19zx1iwdx3cqs2wfnxqh589vrkmr4"
+   "commit": "d0370320d9fdde5ac6e0a27720f51138315af882",
+   "sha256": "1qhmlig5z5gmavzw4l7ml3rqgr6aa7as80wxrdigf5i6mdn58z67"
   }
  },
  {
@@ -19935,8 +19933,8 @@
   "repo": "copilot-emacs/copilot.el",
   "unstable": {
    "version": [
-    20251117,
-    510
+    20251210,
+    1016
    ],
    "deps": [
     "editorconfig",
@@ -19944,8 +19942,8 @@
     "jsonrpc",
     "track-changes"
    ],
-   "commit": "8e43edf1f3efe094ea42a21863b3b742a339742c",
-   "sha256": "00lqpjb0qxh9pzh0vd579s21hmq1gvnln0r942aml2y9zibn0gqx"
+   "commit": "7ee4758bb748beac7d29e62de5d2e752ebafb858",
+   "sha256": "0r8g1yv8csq9l069myiy57kak39dym3klqbxs08l693j9zmdyflg"
   },
   "stable": {
    "version": [
@@ -19971,8 +19969,8 @@
   "repo": "chep/copilot-chat.el",
   "unstable": {
    "version": [
-    20251112,
-    1222
+    20251211,
+    520
    ],
    "deps": [
     "aio",
@@ -19984,8 +19982,8 @@
     "shell-maker",
     "transient"
    ],
-   "commit": "1bded1dbe4e8044913fec3db5cc68bc710d55344",
-   "sha256": "1n1v6199cgh1g3i7vfzj2nh50phy9zidqv76cs9mrpr4jxjvgq8r"
+   "commit": "ca446c226f08ae13fa6d173f4e3094a2e54adf09",
+   "sha256": "0k9masn4937sx4j6sd5cw7fqi9q8v8n06i0ajsrk9c46zvs18afl"
   },
   "stable": {
    "version": [
@@ -20156,25 +20154,25 @@
   "repo": "minad/corfu",
   "unstable": {
    "version": [
-    20251116,
-    1939
+    20251222,
+    1050
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d9f88cbdb8de0cdca8b234a99949931b42f2cf83",
-   "sha256": "05yj2if0r923c5jk90jm77bs6z8324zfg720lqfygvyd6a23dwxr"
+   "commit": "4be939efc6e40b3c028167343b930faf6017a555",
+   "sha256": "0lc996gynw2zdqkj4szaib0fg6336bhnvf9lp175p3cd4vf5gvcd"
   },
   "stable": {
    "version": [
     2,
-    5
+    6
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2d7d5d25a9003077329d3469b64d81a60a629aba",
-   "sha256": "14ddl6dby5hlphpcsnwxkvw61hh1cyhilpgsyj17fzw9xwpp4q9w"
+   "commit": "81af89b43aceb5714fcd21daabcfd4b77008e22e",
+   "sha256": "0psy7ximwnansy9pppcw1l2fryr15v2vqgj81q649743py6nd60l"
   }
  },
  {
@@ -20571,14 +20569,14 @@
   "repo": "redguardtoo/counsel-etags",
   "unstable": {
    "version": [
-    20230808,
-    1227
+    20251204,
+    1415
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "ffa6b962204478995a3005fc825172bcdbbcc0e1",
-   "sha256": "0gs84gxxvfdv76glqv6zngfy5arq8by4gwzyy8rx17n3m6sifc5b"
+   "commit": "476196a7e82dc118ec2c659658c3fc71d5f2ee60",
+   "sha256": "0bq1v7a05dnf5fv0r5a0zzn1pai9yxvk5ysrwhfc2h5iwh5vlp70"
   },
   "stable": {
    "version": [
@@ -21877,11 +21875,11 @@
   "repo": "radian-software/ctrlf",
   "unstable": {
    "version": [
-    20221112,
-    340
+    20251212,
+    141
    ],
-   "commit": "9b4cf6c79a961f2bfbb949805aa300fcf1eb40a6",
-   "sha256": "061id540spjycgy2xshj8kwgdngkjinznhx2qp5pmqzzx7z7rpfb"
+   "commit": "3e1d4d74b201e45a2d471675f5fdae370f23f947",
+   "sha256": "0mcchmw7kc7676rmh2psmqmijwdkqrj8js7nk12g3y1ydyskypd2"
   },
   "stable": {
    "version": [
@@ -22642,15 +22640,28 @@
   "repo": "trevoke/dag-draw.el",
   "unstable": {
    "version": [
-    20251121,
-    1936
+    20251218,
+    1333
    ],
    "deps": [
     "dash",
     "ht"
    ],
-   "commit": "056b9ac9c8ed8fd06bd1bb55a60cadd1370ba949",
-   "sha256": "1r8djlf51ygafyp65cakqmfd5mw75c27cp9b6y0fikp1jlv535g7"
+   "commit": "0c10afdff9f1ebfeea242e921fa22bb385cdf899",
+   "sha256": "11m2b30asrg54cysim6yyc4fhym9mgjg909yjjwja45qp8q3llin"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    4
+   ],
+   "deps": [
+    "dash",
+    "ht"
+   ],
+   "commit": "0c10afdff9f1ebfeea242e921fa22bb385cdf899",
+   "sha256": "11m2b30asrg54cysim6yyc4fhym9mgjg909yjjwja45qp8q3llin"
   }
  },
  {
@@ -23893,11 +23904,11 @@
   "repo": "ideasman42/emacs-default-font-presets",
   "unstable": {
    "version": [
-    20251126,
-    350
+    20251214,
+    1133
    ],
-   "commit": "0ac18ca47b80934fe0c8beffcbafac3312c8a12f",
-   "sha256": "0krcrqyssfrbyaa99ij0fq7z1vindkj2var6dw8cq503gzznbcvd"
+   "commit": "6d69a989409ba3498032d9218abe92f58148562f",
+   "sha256": "00v94ckw5klljdv0pm4xjpcm9qhq6i5r76kzn7fkkjm1jvgp6cmj"
   }
  },
  {
@@ -24271,15 +24282,28 @@
   "repo": "swflint/denote-agenda",
   "unstable": {
    "version": [
-    20250407,
-    2324
+    20251206,
+    42
    ],
    "deps": [
     "denote",
     "seq"
    ],
-   "commit": "2643a4ebeb7185a2becc287ccfc6de1265c561be",
-   "sha256": "1y8d8kr5mlv8a9wpdydz4xb6s977xq16alh0y5mf9h87qg996p8x"
+   "commit": "90876a96663c1cb8baf4281e79aea51a95bd5be6",
+   "sha256": "124makwh91ljkgjnnyq5sbaj921gwvcph2hya281f6hg17idndba"
+  },
+  "stable": {
+   "version": [
+    2,
+    0,
+    0
+   ],
+   "deps": [
+    "denote",
+    "seq"
+   ],
+   "commit": "90876a96663c1cb8baf4281e79aea51a95bd5be6",
+   "sha256": "124makwh91ljkgjnnyq5sbaj921gwvcph2hya281f6hg17idndba"
   }
  },
  {
@@ -24786,14 +24810,14 @@
   "repo": "minad/dicom",
   "unstable": {
    "version": [
-    20251115,
-    1813
+    20251218,
+    2251
    ],
    "deps": [
     "compat"
    ],
-   "commit": "161d7b6b990cf608f5f71b4a6c840cfa57107d35",
-   "sha256": "1inmzamm88zzq98x5xjc97c0kk9mgdmj9jw6vklmhiady2v8jy6y"
+   "commit": "608963ef1475335d7466b50c38c5aaaeeb4cf98a",
+   "sha256": "1zsgjc3ahp9pdbjxhs4jxlf4v7fjsr7dy5j95r4k62pk8qf4ykwn"
   },
   "stable": {
    "version": [
@@ -24901,11 +24925,11 @@
   "repo": "ideasman42/emacs-diff-ansi",
   "unstable": {
    "version": [
-    20251126,
-    1134
+    20251216,
+    227
    ],
-   "commit": "5db2c410fc754a919b5b6811277646da5a26778c",
-   "sha256": "0zvbvwzrx05p6xgpndsil215rmgvcmrnfk77xxknllvk15isqqfj"
+   "commit": "dd600ebdc632c8f525dcba392526e6e56fcbca61",
+   "sha256": "0i4m3i8xkivdzwhjg0rsdmnzg3k8239q5mv0nhcq9425d04gwim8"
   }
  },
  {
@@ -24916,11 +24940,11 @@
   "repo": "ideasman42/emacs-diff-at-point",
   "unstable": {
    "version": [
-    20250922,
-    2326
+    20251216,
+    111
    ],
-   "commit": "ecc81b4af98acc06cae3e593d83e74fd51f5b9f8",
-   "sha256": "0m27lwjhn9hywydyxvslhf1g1hax3nbw61j4b5imvrlnn5plj7q1"
+   "commit": "9c1617f0fba88c1f7daef78276c86d4447c99d48",
+   "sha256": "0hczq10isqzvj8p4vdxp51pd5698lqwzrnqyjdqiq048h7clsr2b"
   }
  },
  {
@@ -24931,14 +24955,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20251126,
-    112
+    20251216,
+    242
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "685ea2d50607a9902f1c6c141ee6268d759b9b25",
-   "sha256": "0mb2b3rrv349fx4sa6q4kvf6xfr601b4fhlhrac519x0a0kbg1q6"
+   "commit": "e79aa49ad3cbbe85379cf6646db3aaacd3b04708",
+   "sha256": "0fvxngcbx36vqj72fllfp5iqwihcqd1dfhmqr3m1284191q83na3"
   },
   "stable": {
    "version": [
@@ -25054,16 +25078,16 @@
   "repo": "pkryger/difftastic.el",
   "unstable": {
    "version": [
-    20251021,
-    1320
+    20251217,
+    921
    ],
    "deps": [
     "compat",
     "magit",
     "transient"
    ],
-   "commit": "9cb89fcff94f68b869e214b08d7af7265b78ecbd",
-   "sha256": "158qb1ymgfqkxnj02lgairgcwzd10m3l5inqbhsr0202jcmijr8a"
+   "commit": "1ed9a8459d84b7489efb2094250485c5e2913149",
+   "sha256": "02p0p7r6d4390cvjqhnfnvvh2zbm0my1vwyf5zf3jmps8widn1s9"
   }
  },
  {
@@ -25503,11 +25527,11 @@
   "repo": "Duncan-Britt/directory-slideshow",
   "unstable": {
    "version": [
-    20250828,
-    1527
+    20251218,
+    554
    ],
-   "commit": "2b18d6bd1b74d7eb481da584d14f93e01e02362f",
-   "sha256": "09gvm3q3azr3z9pd2hivj2711g10fhnjaw5rxkg34fz88swxjvs7"
+   "commit": "a54e6bc923f1f31867d7899ec179eb91f3dda300",
+   "sha256": "1yiaaxnrdqsril7h2pkax4pl6h0qjjn3y1a5db926s2v71k5agik"
   }
  },
  {
@@ -25591,6 +25615,24 @@
    "sha256": "0gk01vhk69l61k9wjzdin7dqzq19flzz405x14j1h0cjcxs0w5pr"
   }
  },
+ {
+  "ename": "dired-du-duc",
+  "commit": "3cc342c2e3d35e6ea625f6fd857fc7e013b1f7fe",
+  "sha256": "152ph7ji9gzx328qaf6if08qiqg5jlmap2fl2xi0vk28linxv7zb",
+  "fetcher": "github",
+  "repo": "meedstrom/dired-du-duc",
+  "unstable": {
+   "version": [
+    20251221,
+    1514
+   ],
+   "deps": [
+    "dired-du"
+   ],
+   "commit": "4948e2ce646fb6ddcf6a2f14ce42c3a07a828ae1",
+   "sha256": "06arxvkxc2zdz5l2syn7q8ajq5xm0f978ngj8pkw4wg6nfbifdh5"
+  }
+ },
  {
   "ename": "dired-duplicates",
   "commit": "962f7c87d0630399ea388f25ec5792fa2f2b4489",
@@ -26325,6 +26367,30 @@
    "sha256": "0ajj8d6k5in2hclcrqckinfh80ylddplva0ryfbkzsjkfq167cv2"
   }
  },
+ {
+  "ename": "dired-video-thumbnail",
+  "commit": "ddbdeec3cd032b379c1d9ebd83b4d58590867cf8",
+  "sha256": "0y56ansa74f5zc5hx0d0i0gisxim3mbbyh5hwl9p9hcpyxqvbcyv",
+  "fetcher": "github",
+  "repo": "captainflasmr/dired-video-thumbnail",
+  "unstable": {
+   "version": [
+    20251215,
+    816
+   ],
+   "commit": "4735c6d81c48228f9dccc48a09ca715bf2e6ffad",
+   "sha256": "0bizd7fn9yj47gql6bs23m2fwp6vkms0ynvl51bphlbcza1jlq5q"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "commit": "316c668e93e07176201f493d85dcdb7fcf8d682e",
+   "sha256": "1i3igxiczrj485ncqql73l57rb7zn5wljz190x9h8l3j7yr51v0r"
+  }
+ },
  {
   "ename": "dired-view-data",
   "commit": "4a3f94025604a6efc529891d4bc78293f0a11a98",
@@ -27517,11 +27583,11 @@
   "repo": "spotify/dockerfile-mode",
   "unstable": {
    "version": [
-    20250315,
-    1426
+    20251221,
+    1644
    ],
-   "commit": "8135740bfc6ad96ab82d39d9fe68dbce56180f4c",
-   "sha256": "0flbf53cqwldrpbbbschkacf105bzm42bd0c7pdkjr5bdc37wlai"
+   "commit": "97733ce074b1252c1270fd5e8a53d178b66668ed",
+   "sha256": "0xxinakpqiyp7vl11ydwqkwq0h726pbdsnfwfc6z43dyz9b5nyp0"
   },
   "stable": {
    "version": [
@@ -27774,16 +27840,16 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20251126,
-    1552
+    20251219,
+    240
    ],
    "deps": [
     "compat",
     "nerd-icons",
     "shrink-path"
    ],
-   "commit": "85dc5f033e057135a90958f258c5c6362c5497de",
-   "sha256": "1zxxr86ga30m062s3vh1gh95fyc2dpm712md7k8flxmd0f83dsn2"
+   "commit": "2d40bdb8f317425153ea6b685be6435392d9406d",
+   "sha256": "01445nc0kx900079ki14gh1cb9wwhipxzkc0b4x8b8jbbrfiw1bj"
   },
   "stable": {
    "version": [
@@ -27838,14 +27904,14 @@
   "repo": "doomemacs/themes",
   "unstable": {
    "version": [
-    20250924,
-    2042
+    20251211,
+    106
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "376cf4bdd7d296a3da94aa9a6c68761e7c38a252",
-   "sha256": "0ii2c64dwwvrr0nd78a7csin92wvy2mwvgzzqgxjiky8czrk4g6d"
+   "commit": "ad9b1bd1c21e25f044a4d2c3db41734666b00d16",
+   "sha256": "0lpbphra73whcghl5dq8q93ryxzn7kr8gj4mzbisfplyfcl83h0h"
   },
   "stable": {
    "version": [
@@ -28818,11 +28884,11 @@
   "repo": "xenodium/dwim-shell-command",
   "unstable": {
    "version": [
-    20251028,
-    1030
+    20251211,
+    1325
    ],
-   "commit": "44b35c8af2e1c5ba156a7a4d1766c3b6e55611ad",
-   "sha256": "0861180d26g1kwivg1jbhm05wm1bhc9y1q264vyrgw11976xkm8j"
+   "commit": "35ca64d529987578dbbdf3f07d34310ee727b4a5",
+   "sha256": "1sh49z46dy6jvqqb95p237qwfl5vncxbq9r93qcjnsk6y0iy43fy"
   },
   "stable": {
    "version": [
@@ -28842,14 +28908,14 @@
   "repo": "lsth/dwin",
   "unstable": {
    "version": [
-    20251128,
-    2028
+    20251208,
+    2300
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ed1ca4f2b9ba148f6075896ca113548811ef6b80",
-   "sha256": "0fhkzlbigqvbasb28lbm7j4fbh0xk2kc0a4pssr35z2ryay3hl8j"
+   "commit": "cbef68f873f02af3e40173c31013e01876a21b71",
+   "sha256": "1wpnfg2nvaqgs0mgamha360y9m5d5makxw969ihcywacn2rgp9mc"
   },
   "stable": {
    "version": [
@@ -29323,6 +29389,36 @@
    "sha256": "1d2krw9x1mw6jn1q07nbq2qi92fms85q3i9wa2q5drs3368l55vr"
   }
  },
+ {
+  "ename": "eager-state",
+  "commit": "dbabb1a1e4495521dec9bb46ca709269cbdebb41",
+  "sha256": "1wgd614xinlqlpc4ss0zy6qmjr7c878dbz0ynk60jbwysmhl53zh",
+  "fetcher": "github",
+  "repo": "meedstrom/eager-state",
+  "unstable": {
+   "version": [
+    20251221,
+    1617
+   ],
+   "deps": [
+    "llama"
+   ],
+   "commit": "7d34fc1f4f341a971ec165fd54b1f42eb9982971",
+   "sha256": "0h8xixld412nfbsqz59s51d5digfnqlhik1hq4vvpk6172a5z4jm"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    1
+   ],
+   "deps": [
+    "llama"
+   ],
+   "commit": "f9716129a17cca7a3f4271a9c822a9986457f229",
+   "sha256": "0x9nzxa5ff963cxfzaj2br577vllk5kccp8in5j93p8n46209mxr"
+  }
+ },
  {
   "ename": "earl",
   "commit": "900e956e83f8ef7ef8a88827602677b11acf605f",
@@ -29361,20 +29457,20 @@
   "repo": "emacs-eask/eask",
   "unstable": {
    "version": [
-    20251115,
-    2211
+    20251215,
+    731
    ],
-   "commit": "6b0c7c46e686afb559f52974be6be9a21763398d",
-   "sha256": "16f7cbzld21waqmh6152i7v03csv8ym2z8ksv4ans4vkgk9v0895"
+   "commit": "97ffac19407c499db8852b1cd5276b8005123a7d",
+   "sha256": "0gym2b8y53680wnsrai1m2jk7yslf8lckd9p9wpn5d16ngsbhknd"
   },
   "stable": {
    "version": [
     0,
-    11,
-    7
+    12,
+    0
    ],
-   "commit": "c80c69aaa78f2172f0619bc793877b2b8ace9e33",
-   "sha256": "1g4rr0b9nikrq8lmy9gvbaqf49qfwxcb3s24p1cwbaa5p82k8097"
+   "commit": "e1b4a0eb476a40518ee29b84f2987e310d4e33a2",
+   "sha256": "0pg2cv0rlwiivfq6gy1db1q1y7imns8wid5i2glag7xyh05bncbg"
   }
  },
  {
@@ -29503,28 +29599,28 @@
   "repo": "masasam/emacs-easy-hugo",
   "unstable": {
    "version": [
-    20250908,
-    2343
+    20251220,
+    949
    ],
    "deps": [
     "request",
     "transient"
    ],
-   "commit": "ee4a6d2ee65d90c0c1739bc688d08f7b855a6b8a",
-   "sha256": "0hvw9hwc0q0lj5gksgaijm6j9w0w8s5mj1721k7121l66h9c0c8n"
+   "commit": "dafe607c5192d14234639fb45c65a5644a0adb23",
+   "sha256": "1dhqh72dfahs41s5i5hi95zziwfr4gzw44kl2p269msz2w74csdx"
   },
   "stable": {
    "version": [
     3,
-    12,
+    13,
     62
    ],
    "deps": [
     "request",
     "transient"
    ],
-   "commit": "ee4a6d2ee65d90c0c1739bc688d08f7b855a6b8a",
-   "sha256": "0hvw9hwc0q0lj5gksgaijm6j9w0w8s5mj1721k7121l66h9c0c8n"
+   "commit": "dafe607c5192d14234639fb45c65a5644a0adb23",
+   "sha256": "1dhqh72dfahs41s5i5hi95zziwfr4gzw44kl2p269msz2w74csdx"
   }
  },
  {
@@ -29850,8 +29946,8 @@
   "repo": "editor-code-assistant/eca-emacs",
   "unstable": {
    "version": [
-    20251124,
-    2208
+    20251220,
+    2211
    ],
    "deps": [
     "compat",
@@ -29859,14 +29955,14 @@
     "f",
     "markdown-mode"
    ],
-   "commit": "acc209e697060f0d022a515141eeda332661b557",
-   "sha256": "1dngysa3gi50b4z992hn95x919sbg8djjgbpvy1zikggyxb3q0zb"
+   "commit": "d2a0a738e68c3d5ac8e4137de1e5bebf3637517d",
+   "sha256": "17a53j4pr4liyyf854x04xk4qrd38z45j3x4gqlfj8sp9c67r1l7"
   },
   "stable": {
    "version": [
     0,
-    3,
-    1
+    4,
+    0
    ],
    "deps": [
     "compat",
@@ -29874,8 +29970,8 @@
     "f",
     "markdown-mode"
    ],
-   "commit": "c0a144c0c8c4019ccb30c750930d2d359513d4df",
-   "sha256": "1w70wyh6a1r3km3mli5cqk27ih801spdd5przjpa2m2xvwh6mcra"
+   "commit": "65d2d2c51ffad6930874e7e6af07b59545a6c351",
+   "sha256": "1a299xbcvc8p1xb8k7xjcb2x46fxafb8ps15pdz3qlqw836fybbm"
   }
  },
  {
@@ -30332,11 +30428,11 @@
   "repo": "editorconfig/editorconfig-emacs",
   "unstable": {
    "version": [
-    20251127,
-    2310
+    20251221,
+    650
    ],
-   "commit": "5be6d1b972197d4a398962841c1e6b6993ad5c78",
-   "sha256": "0gbb7wfp96f9b42cnfcydmg8abfplxlam5f75vz2zs17iqgw5hmn"
+   "commit": "6783cb2a9fb82dc152e633e2e40162c150a4e818",
+   "sha256": "1fha616s0r66dz0s8m0h0fj6y6rky76nrbh5aqzlfn5dbr6b3xxj"
   },
   "stable": {
    "version": [
@@ -31004,8 +31100,8 @@
   "repo": "millejoh/emacs-ipython-notebook",
   "unstable": {
    "version": [
-    20250307,
-    1731
+    20251212,
+    1623
    ],
    "deps": [
     "anaphora",
@@ -31016,8 +31112,8 @@
     "websocket",
     "with-editor"
    ],
-   "commit": "271136654631d42105164163fff3d8ceec4c5e40",
-   "sha256": "08yjlikjxybha49fw6if3ms9dj2v2sbhyyc0k4d5afiq360bwr9r"
+   "commit": "8fa836fcd1c22f45d36249b09590b32a890f2b9e",
+   "sha256": "1rdl8s98f4i0lpmzk9paap16zgaxaxhwavg2sax40ihc395xzpac"
   }
  },
  {
@@ -31102,15 +31198,15 @@
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20251110,
-    242
+    20251219,
+    454
    ],
    "deps": [
     "llm",
     "triples"
    ],
-   "commit": "70036806b488d3c933e95334c99866532e21944f",
-   "sha256": "1whz361xh0ims2kwhpahpgslcr4q2v64cx4wki4gi5llnbg2sr7c"
+   "commit": "c66fe562c2953304d404883b2811e6270d03cf74",
+   "sha256": "1ivk6dqmrpa278ir90k09l10lv5q3nyl96l100gfn1q008fkq6w5"
   },
   "stable": {
    "version": [
@@ -31289,20 +31385,20 @@
   "repo": "meedstrom/el-job",
   "unstable": {
    "version": [
-    20251008,
-    1626
+    20251202,
+    2353
    ],
-   "commit": "4d58724cfe98fab1613d95629a155147532e00fd",
-   "sha256": "00jy2b5bj30qaaaxpp99fhbi6jz2r0xm1fl0z4ggh84v7dx9dhy4"
+   "commit": "274f999ceee3db6c48e3550964c547161a3ee1bb",
+   "sha256": "1m4q0d8j55wgzbwqkwfh0a5dwlag7qcnfg1mjgmg8l8848q88w7q"
   },
   "stable": {
    "version": [
     2,
-    5,
-    3
+    6,
+    1
    ],
-   "commit": "6d72fdde4a62183a8870d467c80f6ff98bfe7ec1",
-   "sha256": "1y4cdf1kafrhf24jbhw2f8415n1x22hczy2di6ysr3mv4im0nvsr"
+   "commit": "274f999ceee3db6c48e3550964c547161a3ee1bb",
+   "sha256": "1m4q0d8j55wgzbwqkwfh0a5dwlag7qcnfg1mjgmg8l8848q88w7q"
   }
  },
  {
@@ -31756,11 +31852,11 @@
   "repo": "casouri/eldoc-box",
   "unstable": {
    "version": [
-    20251111,
-    2306
+    20251218,
+    435
    ],
-   "commit": "84bff3a1da2db9e5451e06241642b6f7216f09f8",
-   "sha256": "02ni8jihl3ig2jbrd2dix41j3373nvsjp3fm43piwi7q75m8j1zz"
+   "commit": "595262ec8ff56e8f86ef77d8e69339e84117e5f0",
+   "sha256": "0vbapkdra82hnirgwbbpp6qczfsag9jyi078cf921cyqzfh8cfkn"
   },
   "stable": {
    "version": [
@@ -31848,15 +31944,15 @@
   "repo": "huangfeiyu/eldoc-mouse",
   "unstable": {
    "version": [
-    20251126,
-    1410
+    20251219,
+    1101
    ],
    "deps": [
     "eglot",
     "posframe"
    ],
-   "commit": "2c76900a95cbc90eacd914b4231282c9370dab23",
-   "sha256": "0cdws6rcfc371nxzkaz7qm1n4xgdc9v99p3mpr1012kr3aw7n3qc"
+   "commit": "7b4e64be8c7ce44b7fb763f40e72f7900aa4b119",
+   "sha256": "0iqh6x152yhvxlcyjyd93404abx5xs1bhzf4fds410icgj7wwg8z"
   },
   "stable": {
    "version": [
@@ -32566,11 +32662,11 @@
   "repo": "ideasman42/emacs-elisp-autofmt",
   "unstable": {
    "version": [
-    20251126,
-    531
+    20251209,
+    58
    ],
-   "commit": "35acb57405af8768569a80205b161c806816f2a3",
-   "sha256": "038fkrbp1yy9jr8wqxki83cka7hjqskbljfpr74l8957cv7w1zpx"
+   "commit": "aa0adce42f6f3cb25677aa4fb67c18bdf5526926",
+   "sha256": "1jiwd1jj178216pcm7vg3fkg7vwvdrknc6irbi87qffx3j2y9qax"
   }
  },
  {
@@ -32942,8 +33038,8 @@
   "repo": "s-kostyaev/ellama",
   "unstable": {
    "version": [
-    20250918,
-    1606
+    20251220,
+    2246
    ],
    "deps": [
     "compat",
@@ -32951,14 +33047,14 @@
     "plz",
     "transient"
    ],
-   "commit": "2857f85b8f10eb587afb8cb3da1d96cb236b2856",
-   "sha256": "1q89z24vfj9r8x6rqcbif3nk987m7hh17n3jyk59q3iwivbgrpbd"
+   "commit": "dfda86230dd312ad259eb4b7b1264546f0a02810",
+   "sha256": "0acb9mk59fljwbap5y5llz95piwnq2q58vzy8k8kx09v69hv2h5s"
   },
   "stable": {
    "version": [
     1,
-    8,
-    7
+    9,
+    1
    ],
    "deps": [
     "compat",
@@ -32966,8 +33062,8 @@
     "plz",
     "transient"
    ],
-   "commit": "4fa24686efab65b27487428d5f92057304d1445f",
-   "sha256": "14f4mwkjsldygvv232d3ivkggizm3ccyrgyd01hymfmv6xazj155"
+   "commit": "dfda86230dd312ad259eb4b7b1264546f0a02810",
+   "sha256": "0acb9mk59fljwbap5y5llz95piwnq2q58vzy8k8kx09v69hv2h5s"
   }
  },
  {
@@ -33706,15 +33802,15 @@
   "repo": "emacscollective/elx",
   "unstable": {
    "version": [
-    20251101,
-    2004
+    20251212,
+    1101
    ],
    "deps": [
     "compat",
     "llama"
    ],
-   "commit": "0fb0bc2c33a0bff2d02848c70f17f3060810a114",
-   "sha256": "01iqjy7lzvyzb87v7hqrmcs0yp280vhb3xvlwysilm1w8qv3bqsn"
+   "commit": "c640a3a86b96dcca03c444147e1a63540e6d561e",
+   "sha256": "08b31zzfrdi65zgjazygyznxy55jxr7zzmlk69kicbawxrv82cr4"
   },
   "stable": {
    "version": [
@@ -33822,11 +33918,11 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20251116,
-    1655
+    20251130,
+    1841
    ],
-   "commit": "e1908de2cf2c7b77798ef6645d514dded1d7f8a4",
-   "sha256": "0p69p0dqnp3bkgrbpl2v9q9qr5rh7bf9hbd1lb7cbq5pc93vqrkv"
+   "commit": "f177a41e93b92a4b1139a553eed5415ca33f439c",
+   "sha256": "1wn4p8hwxl8agzl4gh9qa2zca33zm68mdz0a9lln5q7rix06qd3w"
   },
   "stable": {
    "version": [
@@ -33870,11 +33966,11 @@
   "repo": "emacsorphanage/emamux",
   "unstable": {
    "version": [
-    20200315,
-    1220
+    20251204,
+    2049
    ],
-   "commit": "6172131d78038f0b1490e24bac60534bf4ad3b30",
-   "sha256": "1cv9b15lj2663aik9s0s2bj05vv4zfzz2w7wjbj6s5vlnf5byfnl"
+   "commit": "0c42b04c1ee50d81872a736b768f44f544141b45",
+   "sha256": "16vqz37r0wh885jiriak6s1f0dh8f7d29kcfq8ibvp6ak6dqrmkv"
   },
   "stable": {
    "version": [
@@ -34067,10 +34163,10 @@
  },
  {
   "ename": "ember-twilight-theme",
-  "commit": "5b4f894550eaf41d04bb2884f34d8da2901e90d2",
-  "sha256": "07v58l7a6nzl0wvvwljvnj9qipfjkqmv6gxs6fd8g84k33w8rs0d",
+  "commit": "ed003ab9ae6be92e4a606a99ec05bf925e1b9a83",
+  "sha256": "0n2f09rm1rkaqksc0401iip3i814snaiklqr10giyhrh25gw2djs",
   "fetcher": "github",
-  "repo": "madara123pain/unique-emacs-theme-pack",
+  "repo": "Umer-Arif/unique-emacs-theme-pack",
   "unstable": {
    "version": [
     20250224,
@@ -34213,16 +34309,16 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20251125,
-    1121
+    20251201,
+    1510
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "2b652057ca75b99fab6fb8da90ead645b4a6af13",
-   "sha256": "1lvc9p9skx7x1x07i7h7ga593c60bh32n7lzdf1v9n1i706b8xqv"
+   "commit": "b5a5816e2b73952413927eacc5d701d524d0d494",
+   "sha256": "0yzxc749ms4zknylnggcmy0wn0qn6y12svz6wfx9lsh2is8flpn5"
   },
   "stable": {
    "version": [
@@ -34624,15 +34720,15 @@
   "repo": "isamert/empv.el",
   "unstable": {
    "version": [
-    20251116,
-    2314
+    20251214,
+    1032
    ],
    "deps": [
     "compat",
     "s"
    ],
-   "commit": "6b40d9e6f8d479eb22a8649fb92de513d3fc2b44",
-   "sha256": "1jcs9hyqv5gwfjrd2j6rm7blhcafb9fx32crzcy40i0k78r5qdjh"
+   "commit": "7ef178763d3d3044fd030368d66e15a0bbeed160",
+   "sha256": "0x05gr6ficx3aw02akvgqy6jz5fhi2j07arc516bh50dxk99msnc"
   },
   "stable": {
    "version": [
@@ -35232,15 +35328,15 @@
   "repo": "GioBo/eplotly",
   "unstable": {
    "version": [
-    20251118,
-    2156
+    20251221,
+    1257
    ],
    "deps": [
     "f",
     "jack"
    ],
-   "commit": "dd8165b20726a53fd90ce2499105842ce71211bf",
-   "sha256": "0iji8vgb2ilb424v3j81nig9p3cv01a82hbd4ippj1si5sjxjz1y"
+   "commit": "7f36d03d7d3226da05c4e60a692f9a1055d92212",
+   "sha256": "0na4bq74kj161lq4dbziwpvxvyf4n67rxbyi5ya0292lb46a57w2"
   }
  },
  {
@@ -35356,14 +35452,14 @@
   "repo": "emacsomancer/equake",
   "unstable": {
    "version": [
-    20241223,
-    1825
+    20251208,
+    2019
    ],
    "deps": [
     "dash"
    ],
-   "commit": "1ab9d567830bce355670455c0a91bf2e2730c919",
-   "sha256": "1gy6gxpmw2d649xyvsz4ci2h734f3pgl7ny7ckpng7s1z6p6dqkb"
+   "commit": "60e9cbfae7a79e14a8e95da1148122c05500eb20",
+   "sha256": "1q7nxyz6am155m4abhd8s5pik0wj0ck5gf6pgg5i4jcq7b81lzci"
   }
  },
  {
@@ -35919,10 +36015,10 @@
   "stable": {
    "version": [
     28,
-    2
+    3
    ],
-   "commit": "dff037f64e8eaa0a591866e967ee2b7164329376",
-   "sha256": "128pmwgbjb138pkw78pklh7myzlbrlnkjl55vsrsj3p3k96i9lp7"
+   "commit": "ab489c0b260c637a9487f8753909ea94dacbbec2",
+   "sha256": "142why4nsw8i6kvmnrj45wnsqw5qpp28gpwlv99j08n45riqjzia"
   }
  },
  {
@@ -36316,11 +36412,11 @@
   "repo": "0xhenrique/esb",
   "unstable": {
    "version": [
-    20250602,
-    218
+    20251208,
+    653
    ],
-   "commit": "874ad790046f35c2a4a5589841f5ee9923ad8d8f",
-   "sha256": "0f3d1y1ikr24cfy5qihllqqfwm45xccah21v4h96lvrij5wc6vg0"
+   "commit": "3646ddab71ede860257182a7e772aad476533d39",
+   "sha256": "1rvw7ka03i8g55kjbldysza3xv359yjn813dxv20hjgkzsb9iv4p"
   }
  },
  {
@@ -37015,11 +37111,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20251015,
-    1619
+    20251212,
+    937
    ],
-   "commit": "a7d685bd9a3dbc8540edf86318012a0a0528e49e",
-   "sha256": "0cigas5ixhkly1vkrgrd5dw45haj629xrfsxql2q2pxm2rjfg2ir"
+   "commit": "e39ca8fa7fce703aa2851e83987a412737d575f0",
+   "sha256": "15cmw66fg2m777zfhgc2rlwgvh3iw1iyq02y7w3d97jd6rcj60nw"
   },
   "stable": {
    "version": [
@@ -37180,16 +37276,16 @@
   "repo": "ShuguangSun/ess-view-data",
   "unstable": {
    "version": [
-    20250516,
-    121
+    20251219,
+    1514
    ],
    "deps": [
     "csv-mode",
     "ess",
     "transient"
    ],
-   "commit": "5ec1c7206f1431c7b24f0990497ecc7e0fb33939",
-   "sha256": "1nbwk312rqx1nlqk1cy7nirj8dsjpbwy0rqzybgly5s1rgldfnl5"
+   "commit": "7dcbd23d4cef2030753d16e1ca1811d3466484e7",
+   "sha256": "02aaf2lqcl3a7zwqi906x5v9jj2g0rnnj2n50nzzck9mk9jnhp04"
   },
   "stable": {
    "version": [
@@ -37921,15 +38017,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20251024,
-    2337
+    20251205,
+    1511
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "092408dcf7655c299d69b8cacb85bdea59598196",
-   "sha256": "1pqh5g4wzs60p642h85h71vgwgpc46a0wxih2db7d57acivh1czf"
+   "commit": "cd6cdf337ea96abc742a97be61c817788f512413",
+   "sha256": "0sil02hh14lbfgsyrcxfnvfcqvsvr6wdh4yvamc5sy0zscc191m8"
   },
   "stable": {
    "version": [
@@ -38561,11 +38657,11 @@
   "repo": "redguardtoo/evil-matchit",
   "unstable": {
    "version": [
-    20241205,
-    641
+    20251212,
+    1256
    ],
-   "commit": "84a6d34c1a1282c43c6ccef2ead3eaa41fd1535f",
-   "sha256": "06ayyw8nim5fi819hr30x54wx2ba6aqvlh7r0vld06xc0zsjdhm3"
+   "commit": "eb2b0c776c9d1cf3199c24473499ce4adfa44178",
+   "sha256": "0ai2grwhkblvrl35x610rjvi1m9ydm7fysczaks3g2885l66b59h"
   },
   "stable": {
    "version": [
@@ -38761,14 +38857,14 @@
   "repo": "juliapath/evil-numbers",
   "unstable": {
    "version": [
-    20241208,
-    523
+    20251216,
+    54
    ],
    "deps": [
     "evil"
    ],
-   "commit": "f4bbb729eebeef26966fae17bd414a7b49f82275",
-   "sha256": "0gqx0cvpi9cjr9f811ry6294bck919zblq6vib8722b2pfj8mani"
+   "commit": "5362f19b78409b3220756cb2bf960a90d1196ee6",
+   "sha256": "1wqkhnk4nha0lzhy9gk99swdj4krqbaqv6aj4wasbh4zai0lqvpn"
   },
   "stable": {
    "version": [
@@ -40895,11 +40991,11 @@
   "repo": "ideasman42/emacs-fancy-compilation",
   "unstable": {
    "version": [
-    20251030,
-    2357
+    20251214,
+    1102
    ],
-   "commit": "7a2ea9eb09563f392e37a0b6860fb7ae96e9e8dd",
-   "sha256": "1ng9bxxxk9n3a0rn34jssgsq0cwfgk7l3ybgy2kcl14nkb6a8scv"
+   "commit": "502d36e0fb4c4daedc16ea5d732dcbc8285d6fb1",
+   "sha256": "1y4g653a4rykhknr13ddwp7d4x66815b6gjx3p1gvfi06n5dda7p"
   }
  },
  {
@@ -41092,6 +41188,21 @@
    "sha256": "042dkz12rcj27ymla1lg70vwg3n7vb9i5908ga6vabn7q61bxbsh"
   }
  },
+ {
+  "ename": "fastbuild-bff-mode",
+  "commit": "82d2018ac802b8d8c57c7f233bd8a182b6df0ecc",
+  "sha256": "1ykfa07pkrpdsf7wf1r9xsj5c28nh7vbxns81ir3pbz4zmfkzpkj",
+  "fetcher": "github",
+  "repo": "cyberkm/fastbuild-bff-mode",
+  "unstable": {
+   "version": [
+    20251215,
+    1553
+   ],
+   "commit": "14f60c94c08c37e45a7d7205867b804dfc059160",
+   "sha256": "02a8zwffdv1dvd9nb34p3206pbg1na1hrbl1i39l9da0vwzi1qzr"
+  }
+ },
  {
   "ename": "fastdef",
   "commit": "f6effb2fbccc71e8a44c53138e3c21f10dc55fbc",
@@ -42557,28 +42668,28 @@
   "repo": "plandes/flex-compile",
   "unstable": {
    "version": [
-    20251123,
-    2259
+    20251218,
+    243
    ],
    "deps": [
     "buffer-manage",
     "dash"
    ],
-   "commit": "4e1057bb8f2430015a8912d05763d971c843f43c",
-   "sha256": "1x3fz0gjm6c7pdypja6rry3441z74nhiyhhxdz9mljzaq0j9ksiv"
+   "commit": "f15d23afabd03c39583b1a87dd847a91cb7bfe34",
+   "sha256": "0k1q4fmh43jwcl81v4qxr4s0azbikh6cnfa0ngs8g83ahrwdag76"
   },
   "stable": {
    "version": [
     1,
     7,
-    0
+    1
    ],
    "deps": [
     "buffer-manage",
     "dash"
    ],
-   "commit": "4e1057bb8f2430015a8912d05763d971c843f43c",
-   "sha256": "1x3fz0gjm6c7pdypja6rry3441z74nhiyhhxdz9mljzaq0j9ksiv"
+   "commit": "f15d23afabd03c39583b1a87dd847a91cb7bfe34",
+   "sha256": "0k1q4fmh43jwcl81v4qxr4s0azbikh6cnfa0ngs8g83ahrwdag76"
   }
  },
  {
@@ -43749,15 +43860,15 @@
   "repo": "flycheck/flycheck-eglot",
   "unstable": {
    "version": [
-    20250626,
-    212
+    20251218,
+    443
    ],
    "deps": [
     "eglot",
     "flycheck"
    ],
-   "commit": "0d7f0afc9bf08fce4a3ee225ec6540a91f8cfd76",
-   "sha256": "0px7nhalypm2xv1nbzms15b868950887wiad49d6xr8p0jlaxg88"
+   "commit": "8ed9ca960ebdf500dd56a5335f9090e3cbfcd6b2",
+   "sha256": "1371na84y11gs6q0hgn0wg93rllyzlf53w1x3fy5cbvidgh611a6"
   }
  },
  {
@@ -43944,14 +44055,14 @@
   "repo": "weijiangan/flycheck-golangci-lint",
   "unstable": {
    "version": [
-    20250910,
-    1938
+    20251203,
+    2053
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "38cc30eb8b3056260993bd085f5ae6bc90af177f",
-   "sha256": "0ac8rfbpb434qvlh2prb3sil4nwvnf51z2zx14cmqfjn70yphxiv"
+   "commit": "f7e36e19d6af39d098b94a2e7524dbd7b585ce67",
+   "sha256": "1h77vyrx0cswwmqww0ac75vfw9v8ylxfr715rfh3c30920gb2ip8"
   }
  },
  {
@@ -47034,14 +47145,14 @@
   "repo": "erickgnavar/flymake-ruff",
   "unstable": {
    "version": [
-    20250928,
-    1825
+    20251221,
+    2344
    ],
    "deps": [
     "project"
    ],
-   "commit": "fed03d99366bb4666dd0ed101572b093f1a55b09",
-   "sha256": "1b6k6lr483kq9nhs2wkndz7x7qscfwmadnnhsdvlmqdn9mrp3jf6"
+   "commit": "8f1602fa4ddf0abd3dfb8051cbd0259fc351d015",
+   "sha256": "1mm7lq4qrq8m56cwygi2darm1kakwprm4fm1x3h12slgk4fayww5"
   }
  },
  {
@@ -47215,26 +47326,26 @@
   "repo": "mkcms/flymake-x",
   "unstable": {
    "version": [
-    20251020,
-    2034
+    20251208,
+    1843
    ],
    "deps": [
     "flymake"
    ],
-   "commit": "5476c4d1ff2539da0f9335615678f938b4da95df",
-   "sha256": "1v0v4vxhkg7vr6lpqq0rbs86v5ckdnc6md5gvys4y2ss4l0zn4im"
+   "commit": "0f50d49dff71a16a50e53619578a6c64fd6d6be1",
+   "sha256": "10nrr7sbf7fn2lz1zxjjbmh95rjzk0zl1f5lfhj1c5fdq71cfyl7"
   },
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
    "deps": [
     "flymake"
    ],
-   "commit": "2f31aae3548ab2575f55e4cead5a4be964fe8f38",
-   "sha256": "11dn3bq362dpr3d64hgpbklnqh877ghb3wn5rj74b49c4c0sdk7g"
+   "commit": "0f50d49dff71a16a50e53619578a6c64fd6d6be1",
+   "sha256": "10nrr7sbf7fn2lz1zxjjbmh95rjzk0zl1f5lfhj1c5fdq71cfyl7"
   }
  },
  {
@@ -47305,14 +47416,14 @@
   "repo": "konrad1977/flyover",
   "unstable": {
    "version": [
-    20250917,
-    528
+    20251208,
+    647
    ],
    "deps": [
     "flymake"
    ],
-   "commit": "f94a1f4956f8410ff42715315091c79dd340138e",
-   "sha256": "0f0aiinp68k9fifanywa2cpk0dgbccrwxa3sbcdd1icb5skaz8v6"
+   "commit": "0446b4289bd7a3f169f2ab8eb6f6fa0365322bab",
+   "sha256": "0j7m3ma14q5gdlkhiq00f17v7sz8z7ddjv14hijxpmzqc2awrhyd"
   }
  },
  {
@@ -48036,8 +48147,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20251113,
-    2133
+    20251201,
+    1658
    ],
    "deps": [
     "closql",
@@ -48052,8 +48163,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "37b4b2bf8f946db588b51fbaf5f27662739fdfe8",
-   "sha256": "02mkl5j6ykzyh8dzdkswfkr96c9ay0d75hh5qxapqacn3q2nsq5w"
+   "commit": "325dbcd6fff652e28787950bada2484241dd3365",
+   "sha256": "1nn2ng5y2zws5683pc56blky5v1i150qx6yn3p6x7km4bw2035jl"
   },
   "stable": {
    "version": [
@@ -49457,8 +49568,8 @@
  },
  {
   "ename": "gams-mode",
-  "commit": "07c7057b75a61012e880ea3d4f08ee2b5e8fc06c",
-  "sha256": "0vqs24sf0l314q4g1fzaw99ghs9ig997kcyihnfj5mrmzqwj4n5q",
+  "commit": "0247c99cee02e7a91ac86c53ac268324eb854a2d",
+  "sha256": "0hfhf10pnc2vd1l5swrrixl7sk7hw9flmfbpvbz9mk1c8n2rnwdg",
   "fetcher": "github",
   "repo": "ShiroTakeda/gams-mode",
   "unstable": {
@@ -49601,6 +49712,24 @@
    "sha256": "09q0himrz7a6xgz0jmcl85qc5xhk5fwi6d2vw1n8qaiavm96ksdy"
   }
  },
+ {
+  "ename": "gdshader-mode",
+  "commit": "9123c6839fdd0589986e4f8effe0ca619d55440f",
+  "sha256": "08vhcj41jkq0md818lry3qxhiwdgraq948yjwc3ymrixpr039ggf",
+  "fetcher": "github",
+  "repo": "bbbscarter/gdshader-mode",
+  "unstable": {
+   "version": [
+    20251123,
+    1852
+   ],
+   "deps": [
+    "glsl-mode"
+   ],
+   "commit": "8e9efda9393d44be96009f37ff7201df3d36f05f",
+   "sha256": "14663pwznfqb5rsimv00rhrgkagmyr7jwzfj1s0wkqwv5dhxbdi8"
+  }
+ },
  {
   "ename": "geben",
   "commit": "6f8648609e160f7dcefe4a963e8b00475f2fff78",
@@ -49686,14 +49815,14 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20250922,
-    2344
+    20251220,
+    2301
    ],
    "deps": [
     "project"
    ],
-   "commit": "43b9a034aa12d0fd9f27cfdbe7d35affaaf9c19b",
-   "sha256": "07z38plzi5fpsq1r522acgdjbi36hh1i3cdjvg7rdxxlxgmjb0w9"
+   "commit": "8842104d1521a00c182ce78e9d50d394e9ba86f5",
+   "sha256": "05sfrads398vh8wghlwhqw809s91j6n5v3k1lfi25dqlp2zvif7m"
   },
   "stable": {
    "version": [
@@ -49832,14 +49961,14 @@
   "repo": "emacs-geiser/gauche",
   "unstable": {
    "version": [
-    20250311,
-    735
+    20251213,
+    1148
    ],
    "deps": [
     "geiser"
    ],
-   "commit": "9eb8b35f0c3bf44ae7990be707591ed8498b6fa3",
-   "sha256": "0ahhd7092bm76981hgid4dn60xpgl0vrw35h8d7y08wpr9kswsch"
+   "commit": "adbd3c8d9031955c5941af459ea0e2bd60b7c925",
+   "sha256": "02qbld0k8s7l1805lvrigrb0q36rw7rbsagm6cwbz8wvlh4a5pzk"
   },
   "stable": {
    "version": [
@@ -50391,28 +50520,28 @@
   "repo": "anticomputer/gh-notify",
   "unstable": {
    "version": [
-    20251103,
-    133
+    20251209,
+    1735
    ],
    "deps": [
     "forge",
     "magit"
    ],
-   "commit": "c992d7f4b9cc2bcdc27a8f61bc77cc09e85dc7cd",
-   "sha256": "1b9fhrd5kcsxvwdic3v2fa7fcjig6cc3kfy8w28gi124c06wsmgs"
+   "commit": "d606d1390778cb104c28dbc5220e685293e1e687",
+   "sha256": "17mszbyl8162j0c4jn8hlyiy3a8s9b80n7q32n09vdnrs1akdg25"
   },
   "stable": {
    "version": [
     2,
     1,
-    7
+    8
    ],
    "deps": [
     "forge",
     "magit"
    ],
-   "commit": "c992d7f4b9cc2bcdc27a8f61bc77cc09e85dc7cd",
-   "sha256": "1b9fhrd5kcsxvwdic3v2fa7fcjig6cc3kfy8w28gi124c06wsmgs"
+   "commit": "d606d1390778cb104c28dbc5220e685293e1e687",
+   "sha256": "17mszbyl8162j0c4jn8hlyiy3a8s9b80n7q32n09vdnrs1akdg25"
   }
  },
  {
@@ -50530,16 +50659,17 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20251113,
-    2133
+    20251130,
+    1842
    ],
    "deps": [
     "compat",
+    "cond-let",
     "llama",
     "treepy"
    ],
-   "commit": "423c0838c15a55208d4475e05aaaac85a6461b22",
-   "sha256": "1hhkdlbfy4pnr2nhw0cp0wg8l50318hn41iv05ydrykj3v9a2zky"
+   "commit": "9f416605d560ed2a6b62a87d1f624549901b1102",
+   "sha256": "1r22sj9l2zrxakja636pskl0lrkmgkrz7r0k0w6icn9836v2kjq1"
   },
   "stable": {
    "version": [
@@ -51465,10 +51595,10 @@
  },
  {
   "ename": "github-browse-file",
-  "commit": "4a4e45ad670f6ffb567c4465844ecea7f698e027",
-  "sha256": "1lvbiv6nrpx4k0j8zldx4n52srkagkj1dfyns9bvnk58x8cizxp9",
+  "commit": "424e2bd3cbf6932f60400911483a6664342719c0",
+  "sha256": "0kws8b53bnpdz981fm6vqkwj1r34l6aif5bsmcfg2y6a7lj7rp2i",
   "fetcher": "github",
-  "repo": "ozanmakes/github-browse-file",
+  "repo": "emacsattic/github-browse-file",
   "unstable": {
    "version": [
     20160205,
@@ -51925,14 +52055,14 @@
   "repo": "TxGVNN/gitlab-pipeline",
   "unstable": {
    "version": [
-    20241101,
-    356
+    20251213,
+    1504
    ],
    "deps": [
     "ghub"
    ],
-   "commit": "9f6e7a1523b6ac63214a9d71b269360ebd0fa30e",
-   "sha256": "00r9k7gb3k7hl9lnwikljgcgw2hi9kdpsl211p27h0asrlglgyaf"
+   "commit": "0e35528cffa04e6d3621066c7406b2c1260a56ce",
+   "sha256": "04y2hpfxmfwnm3mk711wrj6wgkg6qhyq0il3ircil9ky5bdbyqc4"
   },
   "stable": {
    "version": [
@@ -54108,11 +54238,11 @@
   "repo": "stuhlmueller/gpt.el",
   "unstable": {
    "version": [
-    20251125,
-    1824
+    20251214,
+    540
    ],
-   "commit": "b7df9de71227dc2b91d4953a46994ab42301c935",
-   "sha256": "1rjazqd1d2skjjd2qd837651ydnc0vlkxylq11dnfj3rwm7b6wry"
+   "commit": "f2686a12e6703b970f569ad33762166a396bf2a2",
+   "sha256": "0c3vdx3dfnmrx7f5l87j9j7ha0jnbbgjyyql14bspc99wy0d1591"
   }
  },
  {
@@ -54179,15 +54309,15 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20251128,
-    803
+    20251218,
+    224
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "73144b7345693b046174364edb68e1a5f5a3c7ed",
-   "sha256": "0bkfzyhgk1ddsqr4ycx6lh6i6ircvs6gvgajqd7p796h79rl5rrf"
+   "commit": "0f65be08ead0c9bc882fad5a4dcb604448e366a6",
+   "sha256": "0vrzmxg5xaazjpagavbx297vk042qjvygy6ffbxgjvkz68j8vy7v"
   },
   "stable": {
    "version": [
@@ -54206,14 +54336,14 @@
  },
  {
   "ename": "gptel-agent",
-  "commit": "f321418abe82e755f55a6144fd89ce93fd1a7615",
-  "sha256": "0g5gh7ljs47ivw0iifb4xxb06724vcw83drm732k9vk39rnk8ilk",
+  "commit": "7b185b0f884fd83edbeec5bf3d1bb1d591dddb5f",
+  "sha256": "0g624a09yv4i4hxcal17zmfpqayds85h5a2zwsk7csg2br9yg119",
   "fetcher": "github",
   "repo": "karthink/gptel-agent",
   "unstable": {
    "version": [
-    20251126,
-    723
+    20251210,
+    453
    ],
    "deps": [
     "compat",
@@ -54221,8 +54351,8 @@
     "orderless",
     "yaml"
    ],
-   "commit": "320c6327a16d0792409f6901234dbdf9611cc613",
-   "sha256": "13a8bvqdgzxsgilvjg5np4c2iq1rl5nkhf65i9qbghb8wqqvdpwz"
+   "commit": "99a8b940271fbe68cdfb7c2329d090dc4ef04b99",
+   "sha256": "1bmvdya60l120a18pl4j10n1pydmxr376f93d66s1dwkxp8jkiwy"
   }
  },
  {
@@ -54303,6 +54433,26 @@
    "sha256": "0ywf9rzszvjrkqmj9anfnj7qass6ra2yn8szfwmkn7xwyiq2pijw"
   }
  },
+ {
+  "ename": "gptel-forge-prs",
+  "commit": "5b21aa286414f2fae79821b5f11c3ebeab68fa63",
+  "sha256": "1byhw3h87m7psc2j4icwrb5jdm00p9xp5lr8zlhqmf7kzvgjgymp",
+  "fetcher": "github",
+  "repo": "ArthurHeymans/gptel-forge-prs",
+  "unstable": {
+   "version": [
+    20251216,
+    923
+   ],
+   "deps": [
+    "forge",
+    "gptel",
+    "magit"
+   ],
+   "commit": "6aa4183a1eba89172e40c518c0c22c4b772fc393",
+   "sha256": "181pvwwifxijm2qjczsl0ahf68qldncasff8rhkazxi5y21vdw19"
+  }
+ },
  {
   "ename": "gptel-magit",
   "commit": "ff0bfddad842451900e66c345838d7738091f66c",
@@ -54330,20 +54480,20 @@
   "repo": "mkcms/gpx-mode",
   "unstable": {
    "version": [
-    20250417,
-    2141
+    20251208,
+    2014
    ],
-   "commit": "c66bae867160fcf0d18799baedb7087466dcbf0d",
-   "sha256": "02mqisgdny26y2dybw6izjqvvsfrxscffp427cf0k6m96q9w28xl"
+   "commit": "f9a34cf11a41b991ae93cce34a0b6fc3b2050f4a",
+   "sha256": "1w0651cln7pnvb3fj8x98djnmg14b2lh17qn7lpxqr1s41d53i4c"
   },
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
-   "commit": "b79baf93040fb5c89e803848e8aff31331ea03b8",
-   "sha256": "0ffqzihh1c874bj53hdgjcvwhkmp2pdmcl6rmzjv1m9ijxhxnjmj"
+   "commit": "f9a34cf11a41b991ae93cce34a0b6fc3b2050f4a",
+   "sha256": "1w0651cln7pnvb3fj8x98djnmg14b2lh17qn7lpxqr1s41d53i4c"
   }
  },
  {
@@ -54670,11 +54820,11 @@
   "repo": "davazp/graphql-mode",
   "unstable": {
    "version": [
-    20240218,
-    1603
+    20251213,
+    1110
    ],
-   "commit": "2183895ea7932359586c4bb99e8562c4aef3aaf7",
-   "sha256": "1qn45sscx2jdwd3yyw344d225911q314ghfj4d8c4w5vvxw726hb"
+   "commit": "ccec811d0f1cb13e63e330234e408d56ba0f4d8e",
+   "sha256": "0csaz9wad6gpvwck166y6ddppg9z6c795fmxndfxvgfprv0pab5c"
   }
  },
  {
@@ -55692,25 +55842,25 @@
   "repo": "hhvm/hack-mode",
   "unstable": {
    "version": [
-    20250304,
-    640
+    20251212,
+    2139
    ],
    "deps": [
     "s"
    ],
-   "commit": "0addbff8b61cfd75b81961507a1646c4acd316ba",
-   "sha256": "047b1a0lffa3lh7wsaycf9qkasj1zp1zsa52m8477bgkhvkf010y"
+   "commit": "86a981bd7bc9929750abc7cea368d58c6ebb86fa",
+   "sha256": "12acw817jnisa68lx845vmnl582fi7bfg3qwqkm0cwn1s7fpa4mi"
   },
   "stable": {
    "version": [
     1,
-    3
+    4
    ],
    "deps": [
     "s"
    ],
-   "commit": "d0f6e8dfdf6fa8cc33e3fe75f0f2de9407b98ce8",
-   "sha256": "193xkclq7i299c3crm6d1w17aqs7c2j1xkvnknhjb80z9xraq213"
+   "commit": "86a981bd7bc9929750abc7cea368d58c6ebb86fa",
+   "sha256": "12acw817jnisa68lx845vmnl582fi7bfg3qwqkm0cwn1s7fpa4mi"
   }
  },
  {
@@ -56688,15 +56838,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20251115,
-    1450
+    20251212,
+    555
    ],
    "deps": [
     "helm-core",
     "wfnames"
    ],
-   "commit": "9540c7e7230c4743b4b7cb2449faa1aebb216baf",
-   "sha256": "0d2ajz2nqrskqkfa6gnpnxk8mqwd4hrhzqpadqca7sdnlrwy67c8"
+   "commit": "08fb63fab625e90b699999151dada80232a7c81b",
+   "sha256": "04dka0myf6sfyc46myx6fqyfq42lxybd2y4cr0vsrfizqd3lmiks"
   },
   "stable": {
    "version": [
@@ -57499,14 +57649,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20251031,
-    1743
+    20251211,
+    709
    ],
    "deps": [
     "async"
    ],
-   "commit": "23fb3c57b919b942e670cf2bb287618b379627dd",
-   "sha256": "1j2r4p0rwxxyf7hihz1r044z858h4dx7aqk516l643dcrc62zjnc"
+   "commit": "c9a6c2542e5ec48700d1a72632cef009e5ee3253",
+   "sha256": "1xjy0scdlg6dd86m33jgkzkx4zbp42i2634vf7g3jhi7z8hyia5h"
   },
   "stable": {
    "version": [
@@ -60511,15 +60661,15 @@
   "repo": "emacs-helm/helm-system-packages",
   "unstable": {
    "version": [
-    20251124,
-    1134
+    20251217,
+    713
    ],
    "deps": [
     "helm",
     "seq"
    ],
-   "commit": "0ae4ab08443c269150350960d151c44642a07b7a",
-   "sha256": "13z1xch0d14zb4bsv1cka94p7x5aiid5nqnr17151p61frjlry2g"
+   "commit": "1264926a5ae8974e1809fc02e8d059d6398d625f",
+   "sha256": "1hgjpmc84axim9k77amj0nqh003h8frpikx1blbg7kz72d7wmvy2"
   },
   "stable": {
    "version": [
@@ -62517,8 +62667,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "d1431c9e678de6e0c179b2a2bf405e8804472fee",
-   "sha256": "0r4sw6wlapdsvjpnsiahwpx3hhx9kgkfjbaid5567whwj7fs1hsj"
+   "commit": "cc0ceaeed24f122fba89200888d367659cc8662e",
+   "sha256": "1h8s8avnyxm1vvlkmn6ka6kzw121i7pq54jzckssf9iwn2zgykk1"
   },
   "stable": {
    "version": [
@@ -63138,11 +63288,11 @@
   "url": "https://git.savannah.gnu.org/git/hyperbole.git",
   "unstable": {
    "version": [
-    20251126,
-    227
+    20251214,
+    323
    ],
-   "commit": "028402df7bb32b7ef471e6bfb32725ae27c318a1",
-   "sha256": "0ghwr8gjid47ff3i2i9ssx0qmsjd194l8s1jjx07wfrvb6fqz981"
+   "commit": "b7cc26a2af8c33b2ce55a8304a811cbfdde341ea",
+   "sha256": "1r91brd937f297224l9h85wv7gqaiyvzcwbhkqiing5cc556nad0"
   },
   "stable": {
    "version": [
@@ -63311,20 +63461,19 @@
   "repo": "precompute/hyperstitional-themes",
   "unstable": {
    "version": [
-    20250611,
-    1813
+    20251214,
+    1417
    ],
-   "commit": "0fe57ce5edb4237608ff93a41d9f24edb287eec0",
-   "sha256": "09rynnz9cnj1m80cg6mxcxxf4ipcppkab966p0wq4hmk3z5s3hcz"
+   "commit": "86b942006b6c201e0ee4608797d9acc0083f499a",
+   "sha256": "1mfqgywpzjm3hs5lmjzyvvc18navv93z6x7vaynb0micxcdvw8ly"
   },
   "stable": {
    "version": [
     3,
-    1,
-    1
+    2
    ],
-   "commit": "4004a9ca832ce1a8e3ece4a639a11fcccf9066ec",
-   "sha256": "1bj749hp8bcmn6vmgff5nz69bidplvvsb1028q9xjfgm5a5f3k55"
+   "commit": "86b942006b6c201e0ee4608797d9acc0083f499a",
+   "sha256": "1mfqgywpzjm3hs5lmjzyvvc18navv93z6x7vaynb0micxcdvw8ly"
   }
  },
  {
@@ -63847,11 +63996,11 @@
   "repo": "ideasman42/emacs-idle-highlight-mode",
   "unstable": {
    "version": [
-    20251126,
-    1130
+    20251214,
+    614
    ],
-   "commit": "4f5183c480c3cfa32175624f6845e8f19211553a",
-   "sha256": "0kyw1hlglrnndk8cvbwnh65w2ssmgvkrs5wc51gmhp6cxys5kja7"
+   "commit": "425f1b247ca5176d47ff1d8b07a6a9293a066f82",
+   "sha256": "1yxfih5r85xrr5j8lzcssj2pfqnnbvrc87jx6lw3wxpcy8sxcks6"
   }
  },
  {
@@ -64265,15 +64414,15 @@
   "repo": "idris-hackers/idris-mode",
   "unstable": {
    "version": [
-    20251128,
-    1608
+    20251203,
+    1548
    ],
    "deps": [
     "cl-lib",
     "prop-menu"
    ],
-   "commit": "9b743421cd530ebc52efd36619dc35b1c2dbb953",
-   "sha256": "0nxcrgg442cnmg3vmv4sa70359ni7s8grk02qxss40bzrsl5va6l"
+   "commit": "85928dc4cc2c22010fa91661abd55e6bd3dbacee",
+   "sha256": "169a19x861yj18wrkjx4mxm12lvfdzw320f9lddsc2xcsdlrmm5v"
   },
   "stable": {
    "version": [
@@ -64747,20 +64896,26 @@
   "repo": "petergardfjall/emacs-immaterial-theme",
   "unstable": {
    "version": [
-    20250124,
-    826
+    20251222,
+    1352
+   ],
+   "deps": [
+    "modus-themes"
    ],
-   "commit": "cbfe12f95d05d56929dad6b0f996089288fb9eae",
-   "sha256": "11i1xkh7sva5dlqrxylrzjk8j5qhh5x1ml13n23yp6zvd4b63z00"
+   "commit": "c478e875d9949a0b8341fa146ea9a408997623f5",
+   "sha256": "0q3462vg46qp03ac870lvg6jl1ri3z9h7gd4b9kazfaj88n13p52"
   },
   "stable": {
    "version": [
     0,
-    9,
-    4
+    10,
+    0
    ],
-   "commit": "cbfe12f95d05d56929dad6b0f996089288fb9eae",
-   "sha256": "11i1xkh7sva5dlqrxylrzjk8j5qhh5x1ml13n23yp6zvd4b63z00"
+   "deps": [
+    "modus-themes"
+   ],
+   "commit": "c478e875d9949a0b8341fa146ea9a408997623f5",
+   "sha256": "0q3462vg46qp03ac870lvg6jl1ri3z9h7gd4b9kazfaj88n13p52"
   }
  },
  {
@@ -67712,6 +67867,24 @@
    "sha256": "0m70vxjj49kf8bzni2qchgzgx808z1fcfh02cflkhjcb77dkq8d6"
   }
  },
+ {
+  "ename": "iwd-manager",
+  "commit": "093a26c99ce57251392500dca5cfb69a7618502a",
+  "sha256": "0jwqk658lg3f51bp5g5h44rhz75bvg87zl69yxdq8hkb2a6wwirh",
+  "fetcher": "github",
+  "repo": "sarg/wifi-manager",
+  "unstable": {
+   "version": [
+    20251221,
+    1835
+   ],
+   "deps": [
+    "promise"
+   ],
+   "commit": "ec2b209e408eef08d19fa135253aa22a0317815a",
+   "sha256": "0imxqvjw2if3chzj4jisz8035s61l4ldp36vl33wa15jzb0mxd33"
+  }
+ },
  {
   "ename": "ix",
   "commit": "3a9d68fcf5bddbf07909b77682474dc592077051",
@@ -68610,13 +68783,13 @@
   "stable": {
    "version": [
     2,
-    4
+    5
    ],
    "deps": [
     "compat"
    ],
-   "commit": "e0ad6ea90e25c363a419eb5dbc378ae82252ed0a",
-   "sha256": "0gwq5fv84bdp0yrk853dxmfrw3az6gyjnfk9ckyja9cnqjlbh0d3"
+   "commit": "a678be8cf0888947789a10a493c8b1c3a7066f52",
+   "sha256": "1ql2gv9jrva5l16d9xm2fz77ganpri7p73br1k0sj9kvinkyqxyf"
   }
  },
  {
@@ -68627,8 +68800,8 @@
   "repo": "unmonoqueteclea/jira.el",
   "unstable": {
    "version": [
-    20251114,
-    1916
+    20251208,
+    1845
    ],
    "deps": [
     "magit-section",
@@ -68636,13 +68809,13 @@
     "tablist",
     "transient"
    ],
-   "commit": "227c59839f90d3426d1d94c906dee69dee62ca5b",
-   "sha256": "1kyyk76f6jmc70cq4bhhdasz8k00hcclc8b217amwandzi0hzw80"
+   "commit": "3b4b5260d6e6c14fe1fc2bcffe64f3a9b9f30245",
+   "sha256": "0wwzw84qrzzw1bywpfz81x4z9fb84dikxgb5dx4hji97j1s6w21k"
   },
   "stable": {
    "version": [
     2,
-    14,
+    15,
     0
    ],
    "deps": [
@@ -68651,8 +68824,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "227c59839f90d3426d1d94c906dee69dee62ca5b",
-   "sha256": "1kyyk76f6jmc70cq4bhhdasz8k00hcclc8b217amwandzi0hzw80"
+   "commit": "3b4b5260d6e6c14fe1fc2bcffe64f3a9b9f30245",
+   "sha256": "0wwzw84qrzzw1bywpfz81x4z9fb84dikxgb5dx4hji97j1s6w21k"
   }
  },
  {
@@ -69898,8 +70071,8 @@
   "repo": "gcv/julia-snail",
   "unstable": {
    "version": [
-    20250910,
-    703
+    20251211,
+    2305
    ],
    "deps": [
     "dash",
@@ -69908,8 +70081,8 @@
     "s",
     "spinner"
    ],
-   "commit": "7b50882f5aec33aa9c120f89c2e604f71bdd7a26",
-   "sha256": "08q44hp2g6v69frfczh4d6mhjd1k3jzmnnyd9mv55vp2kcc35xgy"
+   "commit": "5a7e2d479c5c68b21fdb18c8fc41b9d5e7e487ab",
+   "sha256": "05cyr83ni94h9vp6dr8h81ywgl0nvjjzp7dp4h1w0q52c6vcm3bx"
   },
   "stable": {
    "version": [
@@ -70047,11 +70220,11 @@
   "repo": "lewang/jump-char",
   "unstable": {
    "version": [
-    20180601,
-    1348
+    20251205,
+    508
    ],
-   "commit": "1e31a3c687f2b3c71bbfab881c6d75915534bb9e",
-   "sha256": "1nzln2l6sy67qz30107sgyhhfacy85im9vdlbv1hp4fzdmxxkx84"
+   "commit": "6d7e7b090c4c5af77626f45e64e0677f356fce5b",
+   "sha256": "06f483z0s0crqc22ivh5q4j1sw5x71wgmh2vgwc55blch985r048"
   }
  },
  {
@@ -70119,8 +70292,8 @@
   "repo": "emacs-jupyter/jupyter",
   "unstable": {
    "version": [
-    20250402,
-    1740
+    20251201,
+    1512
    ],
    "deps": [
     "cl-lib",
@@ -70129,8 +70302,8 @@
     "websocket",
     "zmq"
    ],
-   "commit": "3615c2de16988c4dd9d1978bfa10ee3092e85b33",
-   "sha256": "0kmh0m2qjichd07wf3f9w11hrkpnbiy7vli9ad0ric82k56xsbvj"
+   "commit": "de89cbeca890db51ba84aee956658f89aaa0b642",
+   "sha256": "09mcnl4piynzynjad7zy35rp6qn35xh1zrfc7kyws8qmii3561db"
   },
   "stable": {
    "version": [
@@ -70579,11 +70752,11 @@
   "repo": "Fabiokleis/kanagawa-emacs",
   "unstable": {
    "version": [
-    20250909,
-    1307
+    20251222,
+    1218
    ],
-   "commit": "78d1cd9acf7617f5641854c7dcc05d9285ec0cd3",
-   "sha256": "0xw2na9dlaa5k2v80vyq5rjc3lxa74j7gakyd2h0zwdq307yhy7s"
+   "commit": "1eddb5fe124dbec2a4b65e3e314fa49e41f36122",
+   "sha256": "1skpw13k6561p3n0cac9jflb7m0z250n23npaq9swjv5kja1vpj9"
   }
  },
  {
@@ -70896,8 +71069,8 @@
   "repo": "jinnovation/kele.el",
   "unstable": {
    "version": [
-    20251129,
-    456
+    20251211,
+    128
    ],
    "deps": [
     "async",
@@ -70906,11 +71079,10 @@
     "magit-section",
     "memoize",
     "plz",
-    "s",
     "yaml"
    ],
-   "commit": "923d884728349e21372d4f65804bd5676b1cb73c",
-   "sha256": "1cvmy1nysc9v4fd2qafjb3nsy1df6c9xhg8yf885yr5ryn8bjrgn"
+   "commit": "3303c146905043098197fc8ec1283252447ad321",
+   "sha256": "1z8v6kxj7bpfhq7p6a7k5fkfpyb7x63i3vg03vnf1hlg6g92skmk"
   },
   "stable": {
    "version": [
@@ -71202,14 +71374,14 @@
   "repo": "tarsius/keymap-utils",
   "unstable": {
    "version": [
-    20251101,
-    2023
+    20251212,
+    1059
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b230f47067bd09d0c6ad783efcc763c2003f1617",
-   "sha256": "0hc99j6fcbfypaqp9ymv61d0swpx47m6qx4q77xlkrx58n2b7xnf"
+   "commit": "20e2ebcdf0cb04666c6cf5060cc60078794db704",
+   "sha256": "0d4xqsscyd09djqk2cqyq5669cfy2x09nsql4zdy73y9zxkdbxxz"
   },
   "stable": {
    "version": [
@@ -71448,15 +71620,15 @@
   "repo": "khoj-ai/khoj",
   "unstable": {
    "version": [
-    20251118,
-    2330
+    20251208,
+    432
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "043777c1bd73234aedf37d346bf007abef61cb5a",
-   "sha256": "0f9hmsq5cy1h79mwczyj66g0a5fr99ashd2rddl2iknfr1ywvhbs"
+   "commit": "f4c519a9d00fcedfc8ab06e4f48307acc7555d39",
+   "sha256": "1hc8mlpm91n10y2i4c2p9hjmn09d3h5zmi45zijqm39b9j7h66ij"
   },
   "stable": {
    "version": [
@@ -71591,6 +71763,30 @@
    "sha256": "0axvhikhg4fikiz4ifg0p4a5ygphbpjs0wd0gcbx29n0y54d1i93"
   }
  },
+ {
+  "ename": "kirigami",
+  "commit": "1f4ca365a1dd826cc03deeb0dd544d014a129218",
+  "sha256": "0g8x4j4x2r8qfcjcylr709z9yb0hpy373id2fzar9pk8zr54f72w",
+  "fetcher": "github",
+  "repo": "jamescherti/kirigami.el",
+  "unstable": {
+   "version": [
+    20251202,
+    1126
+   ],
+   "commit": "b23cae12111dd193b968d6e319dff8131e7796b0",
+   "sha256": "1hpvciaknziafbsrkdjyj0rp5dgvpcjvzs104h65f7x2z9gxynp9"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "commit": "a73e2a79f267f185bb25807947a4a89cdee87164",
+   "sha256": "0qxs5bi97bw5p24znwilwc1ab2zhm571nwhj0qm23sdg4zzxs3w3"
+  }
+ },
  {
   "ename": "kite",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -71679,14 +71875,14 @@
   "repo": "mew/kixtart-mode",
   "unstable": {
    "version": [
-    20251011,
-    1421
+    20251222,
+    1130
    ],
    "deps": [
     "eldoc"
    ],
-   "commit": "f1a713f812af49cd109efa30ad498008e31b87c6",
-   "sha256": "1p5m9m0wap7zbypfyizzhplxjrbrjb34x6rxji0hg3j6jpf986ji"
+   "commit": "a889a37dbe96529b92372170092cc9bbf045fe83",
+   "sha256": "1aqs4x1dkkmx230p75jy9k99v40kq02jw2adgy9df65cln85jlaq"
   },
   "stable": {
    "version": [
@@ -72371,8 +72567,8 @@
   "repo": "isamert/lab.el",
   "unstable": {
    "version": [
-    20250827,
-    5
+    20251203,
+    1024
    ],
    "deps": [
     "async-await",
@@ -72382,8 +72578,8 @@
     "request",
     "s"
    ],
-   "commit": "a29b3ccadeab31b6582fedd0e35e5bf46c96fc64",
-   "sha256": "1c8nmj7m0c3j1pdrp7dgcx0kfv9vrjsam0vw4b82k7pxl3k3dcc7"
+   "commit": "a8e0064950166b0e77ab2038306eff49c058cae0",
+   "sha256": "0pfpmzgafd8j0aksbx8kwfhhryh3rdcpls4az51hmh2x5k3xklg0"
   },
   "stable": {
    "version": [
@@ -73174,14 +73370,14 @@
   "repo": "AnselmC/le-gpt.el",
   "unstable": {
    "version": [
-    20250814,
-    230
+    20251203,
+    1304
    ],
    "deps": [
     "markdown-mode"
    ],
-   "commit": "79662c6a8846a6c667ab6d3521c70050e01b9538",
-   "sha256": "1msa3xxy6dymyar9kiw0ibqyxg7f1z66vn89ck8vz5wll95jgj3x"
+   "commit": "a05675c3855fe9a5fd3e4a14b9737df22fcfddbe",
+   "sha256": "0dvfb1wlhi1y3dqqwl5wg4zp1iwiy865r7xwqvpn4xhx70mnmdi4"
   }
  },
  {
@@ -73461,11 +73657,11 @@
   "repo": "ledger/ledger-mode",
   "unstable": {
    "version": [
-    20250821,
-    1439
+    20251219,
+    2350
    ],
-   "commit": "e9bb645e8f05cf7ad0819b0450db7e84c9ed3f41",
-   "sha256": "0kghc44drp69fiw7gzsjzwqzhxcgqxl57jynk7fhycqf1sbw8i1x"
+   "commit": "40e6a167530e21968e3ce7b8cb74e7595cb6009a",
+   "sha256": "020sm0ljnbx389cspn1blz1d19w6sx4j68cp39b8hb9h9xdd4n55"
   },
   "stable": {
    "version": [
@@ -74505,6 +74701,30 @@
    "sha256": "0rxqam6cgi404m8n45mw73j3jdd2gb3iwpmyyixbv3cxfb7y1b0l"
   }
  },
+ {
+  "ename": "lisp-docstring-toggle",
+  "commit": "0f7139a3ab88df2237fc068644d08ef5c00c8709",
+  "sha256": "0nkz2pr4m52l43hmxbcj3dg6s0d5828wp396bgv9drgyjgir3spf",
+  "fetcher": "github",
+  "repo": "gggion/lisp-docstring-toggle",
+  "unstable": {
+   "version": [
+    20251123,
+    1932
+   ],
+   "commit": "3379f337efe01699b40ca8cfb9ca41c166d933ad",
+   "sha256": "1bxn1fy27h9xdgrl6p2zncywmcsh3w20vxh1z1njq2lfgnc6c4j4"
+  },
+  "stable": {
+   "version": [
+    1,
+    1,
+    0
+   ],
+   "commit": "75a7a3f7cbdaacca99f9452aae9e38f46db883ae",
+   "sha256": "1h2mqlza35mm3mx3q3jg45ad58rxxd9iw1d9b0r0j99k51wkb315"
+  }
+ },
  {
   "ename": "lisp-extra-font-lock",
   "commit": "13e01d4faf9ecb4dde8b6eb4acdb0e48e3e5b6ea",
@@ -75341,15 +75561,27 @@
   "repo": "tanrax/lobsters.el",
   "unstable": {
    "version": [
-    20251013,
-    656
+    20251217,
+    1458
    ],
    "deps": [
     "request",
     "visual-fill-column"
    ],
-   "commit": "a12d8a30307a5070bf222f9fa0d908b627a3908a",
-   "sha256": "0g9f7x4apq8c5w65fpjs0dqx5r1y7ppmyz0vd8msddn2s321yv5n"
+   "commit": "58f91e5adc9660a54a3f6eb1cd49fbbeb2229b74",
+   "sha256": "19nik1vaazf0w43fvksshx2c1fbby0fyafn2859jbdmvxwb5imw7"
+  },
+  "stable": {
+   "version": [
+    1,
+    2
+   ],
+   "deps": [
+    "request",
+    "visual-fill-column"
+   ],
+   "commit": "58f91e5adc9660a54a3f6eb1cd49fbbeb2229b74",
+   "sha256": "19nik1vaazf0w43fvksshx2c1fbby0fyafn2859jbdmvxwb5imw7"
   }
  },
  {
@@ -75826,8 +76058,8 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20251116,
-    13
+    20251217,
+    2120
    ],
    "deps": [
     "compat",
@@ -75835,8 +76067,8 @@
     "seq",
     "stream"
    ],
-   "commit": "07a9952cd6c03e9573afecf95ffb4eed7521d559",
-   "sha256": "1g7cg7d16ww85jh08smprxnj0flhsqnl4qhi52vfcfrlmp90lrbn"
+   "commit": "fff3936e6156a88b9b4f2e113fb0eaff5062952b",
+   "sha256": "13lid0scjxynqlvvigmakwfm01pvnbja9lc9ygiij9mzd1rf755l"
   },
   "stable": {
    "version": [
@@ -76440,8 +76672,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20251124,
-    1817
+    20251221,
+    1949
    ],
    "deps": [
     "dash",
@@ -76452,8 +76684,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "2b497a75132b9eb6758712318d60f5e929cb1172",
-   "sha256": "18c3aav8q32kk538f6ndd0j5lr0pbykjg624gf4m072ymnsn9r6g"
+   "commit": "c6e3660d32813b02ba3de60045de734e680bbcc7",
+   "sha256": "0m4a37pdz9p6g2fv5s2ya4pbfkkx5rbivw484wd8wk1mbqr1n21b"
   },
   "stable": {
    "version": [
@@ -76799,8 +77031,8 @@
   "repo": "emacs-lsp/lsp-treemacs",
   "unstable": {
    "version": [
-    20250328,
-    1727
+    20251217,
+    1621
    ],
    "deps": [
     "dash",
@@ -76809,8 +77041,8 @@
     "lsp-mode",
     "treemacs"
    ],
-   "commit": "312dee2b3ab776868c2b367d0ac15259689d981a",
-   "sha256": "043zqbx1y98bp9n6cq3cmm490rlhcj35mnm7jf52bny17fldchap"
+   "commit": "49df7292c521b4bac058985ceeaf006607b497dd",
+   "sha256": "17jp3xfi1xxqn8amqx279pns3r25xhx789bjlqmj2apm338wm6z2"
   },
   "stable": {
    "version": [
@@ -76933,6 +77165,24 @@
    "sha256": "0rdsjmmi95agb859997qdhbk0dns2jyx2mlg8rync58wna70nmbn"
   }
  },
+ {
+  "ename": "lumos-mode",
+  "commit": "d3ebb067849df2e5b80472c7944168eb32edc958",
+  "sha256": "1l07j5qhzq5bb6jpzmnkcd2ibba5kn2qbdmfc2g7w35ky3kqyv9c",
+  "fetcher": "github",
+  "repo": "getlumos/lumos-mode",
+  "unstable": {
+   "version": [
+    20251211,
+    650
+   ],
+   "deps": [
+    "lsp-mode"
+   ],
+   "commit": "0caf9dccb2676f5d4a7080c3ff515ea65c926038",
+   "sha256": "1smm1sk904gvnyman25zsxrsm8v4k6lwnr3vwi2rk177hdnyms96"
+  }
+ },
  {
   "ename": "lurk-mode",
   "commit": "f315c69ce5ec82f7daa5e83869cc1440e475e443",
@@ -77478,14 +77728,14 @@
  },
  {
   "ename": "magit",
-  "commit": "5fad9ce9c4e730fd6073d479ce0d3aca9b2f18b9",
-  "sha256": "0dv5d16va6djx2nl3w6i0src9dkrcw025cw63fwwb85j0ph4dsp9",
+  "commit": "ad502b9c75d8b2cc09f5fe64dcc5b36e434129b4",
+  "sha256": "1h3zqmc1jz9l8g5mfc2miihib29w69nsyg8anyfqbij1v0rdg3ln",
   "fetcher": "github",
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20251125,
-    1404
+    20251217,
+    1836
    ],
    "deps": [
     "compat",
@@ -77496,8 +77746,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "4800ace210d5eb82b00428f0ff74723c986181ba",
-   "sha256": "1fbyas1a674ir3a59j5gml54xyza6g04bfz682bg136jc99ddscy"
+   "commit": "655bc502a3bdd7f07928524515a736e4b8101eaf",
+   "sha256": "0ds8wj44i52668kz2jc0h64p3gi2f2qq3b9r6bg1rfqi69q6q3xn"
   },
   "stable": {
    "version": [
@@ -77807,16 +78057,16 @@
   "repo": "douo/magit-gptcommit",
   "unstable": {
    "version": [
-    20250421,
-    1917
+    20251206,
+    1143
    ],
    "deps": [
     "dash",
     "llm",
     "magit"
    ],
-   "commit": "97dfcf33777731ba8d8ad0522c2deb0554a143fe",
-   "sha256": "1nwxkmgg5a5ni365rp23bg6r80j36bjlz0544lhw4k99ydxm0clm"
+   "commit": "4a60438fd2a349610e571f10596f6642dfab119d",
+   "sha256": "0li82bf6cmwmh7mb2bfz4m9dy6w01sn89lvsx1ywwi96vax36688"
   }
  },
  {
@@ -78092,8 +78342,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20251125,
-    1404
+    20251220,
+    917
    ],
    "deps": [
     "compat",
@@ -78101,8 +78351,8 @@
     "llama",
     "seq"
    ],
-   "commit": "4800ace210d5eb82b00428f0ff74723c986181ba",
-   "sha256": "1fbyas1a674ir3a59j5gml54xyza6g04bfz682bg136jc99ddscy"
+   "commit": "649b4c972151c0ee495876c0d4c8c13787614886",
+   "sha256": "0dh8rzmjakmjayrlxz5z47ql7jnkrzq9v4h0qpn96mlfm4ffm9rr"
   },
   "stable": {
    "version": [
@@ -78845,25 +79095,25 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20251123,
-    1133
+    20251219,
+    1422
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d38041df2c2d175040bbdb1df6e4cc75a75ca4f8",
-   "sha256": "180v5y24rjrbh4dk66x3xhx3vb52yj520d61bkxrx790555a0y8g"
+   "commit": "c3e7b1904423bda143249c0d02cbb7cc7ed8bee0",
+   "sha256": "0hgjzd14qwh2434c94al05vq49gxw1b7k52ww9033hcrvpspgr6h"
   },
   "stable": {
    "version": [
     2,
-    5
+    6
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f4058af89839566495d6037d35489da6eee45250",
-   "sha256": "064kc6p8zh6vbrcg06jilc7s2zc2kb8bddbqxr0mdypm8pwvymg4"
+   "commit": "c3e7b1904423bda143249c0d02cbb7cc7ed8bee0",
+   "sha256": "0hgjzd14qwh2434c94al05vq49gxw1b7k52ww9033hcrvpspgr6h"
   }
  },
  {
@@ -78979,6 +79229,24 @@
    "sha256": "1j37x4rqx2syhrmv1iwq3r3myc01jsczszm7bja3rj156hc6fqz0"
   }
  },
+ {
+  "ename": "markdown-mermaid",
+  "commit": "e99f7e1c90d6fe954e292e4df1655a17fc7cba1c",
+  "sha256": "0x9dqjfjj8j850vhbzs4358wva8i8hlpya88l2l7p7fka5235kav",
+  "fetcher": "github",
+  "repo": "pasunboneleve/markdown-mermaid",
+  "unstable": {
+   "version": [
+    20251215,
+    8
+   ],
+   "deps": [
+    "markdown-mode"
+   ],
+   "commit": "b78f912115e5c218235f3d89a592749c01452be0",
+   "sha256": "1f6ihh9kbv3w3q6xk7zxmbcdm3shdwdm6qrc0qzha90bf55hxycm"
+  }
+ },
  {
   "ename": "markdown-mode",
   "commit": "74610ec93d4478e835f8b3b446279efc0c71d644",
@@ -78987,11 +79255,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20251028,
-    412
+    20251204,
+    852
    ],
-   "commit": "b524618c3ed28906a7522482727f121428ce7e2e",
-   "sha256": "0x47v2gj9w8i4ffbxydvkfk5h0pwgzc0rlngk0aqqss8ash4wac4"
+   "commit": "92802fae9ebbc8c2e4c281c06dcdbd74b8bca80e",
+   "sha256": "1qiy6pi7pl1a70axqrs86yysn3nglgjj63k7kdlrnhkwbs38fi6i"
   },
   "stable": {
    "version": [
@@ -79095,30 +79363,30 @@
   "repo": "ardumont/markdown-toc",
   "unstable": {
    "version": [
-    20250812,
-    237
+    20251210,
+    2018
    ],
    "deps": [
     "dash",
     "markdown-mode",
     "s"
    ],
-   "commit": "3835390ac44c5dc712d4caae5661995f0639262e",
-   "sha256": "02i385xaz6r260sch3ra1xl88z7d6c6fly985nn3x97fqpas1b47"
+   "commit": "29e5c0f33ed026a5f993e4211f52debd7c02b3ba",
+   "sha256": "12p9i6sah599lzpki4276g0lla137klnq796n11wkr0cas1rgbyg"
   },
   "stable": {
    "version": [
     0,
     1,
-    5
+    6
    ],
    "deps": [
     "dash",
     "markdown-mode",
     "s"
    ],
-   "commit": "9565eeaa1d26bc0ab83eb65bd30470888f724044",
-   "sha256": "1l49hi4nwralx5kg4aqjj2b592y71ba4i91vmlzk5rrcjmdnc6b0"
+   "commit": "29e5c0f33ed026a5f993e4211f52debd7c02b3ba",
+   "sha256": "12p9i6sah599lzpki4276g0lla137klnq796n11wkr0cas1rgbyg"
   }
  },
  {
@@ -79266,10 +79534,10 @@
  },
  {
   "ename": "marron-gold-theme",
-  "commit": "5b4f894550eaf41d04bb2884f34d8da2901e90d2",
-  "sha256": "0854v04g796fv9478b70qxvvg0f99v2865ca25g18yygm80fx4zb",
+  "commit": "ed003ab9ae6be92e4a606a99ec05bf925e1b9a83",
+  "sha256": "1081aim79gv6q49yird58yvfhi5hnzmp5g9ip15d7cxb1cig2zzb",
   "fetcher": "github",
-  "repo": "madara123pain/unique-emacs-theme-pack",
+  "repo": "Umer-Arif/unique-emacs-theme-pack",
   "unstable": {
    "version": [
     20250224,
@@ -79347,14 +79615,14 @@
   "repo": "deirn/mason.el",
   "unstable": {
    "version": [
-    20251117,
-    1738
+    20251212,
+    2009
    ],
    "deps": [
     "s"
    ],
-   "commit": "27c86dc000966cac96d5f0fd265af17d5f53c9b1",
-   "sha256": "17wrgcldz7zd9x7n0lf13lpj8938adbm06flg9nyyfrwbynnhdgs"
+   "commit": "3d3bc83bbb364f913b7bfd3f198048ba4a57f06f",
+   "sha256": "0gdsds797r7hppl5wrmsnpn5fv85hcpby38m1cj2g5wchkk7md6x"
   }
  },
  {
@@ -79365,15 +79633,15 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20251117,
-    1458
+    20251201,
+    1553
    ],
    "deps": [
     "persist",
     "tp"
    ],
-   "commit": "1ac040c113c061c173206658657cdee708001471",
-   "sha256": "1yv9qvxbx1p62451mx6mbacy7a24pl91i778bwlgwfvkcyb0ihbp"
+   "commit": "3c00418bfbb13f450551c28a97f8870e8ce3fef9",
+   "sha256": "09vv8gb7pnk4js9n44fpch69x0a3bs1ajixfli2fq7lfdwsphvls"
   },
   "stable": {
    "version": [
@@ -79779,14 +80047,14 @@
   "repo": "lizqwerscott/mcp.el",
   "unstable": {
    "version": [
-    20251029,
-    1132
+    20251219,
+    314
    ],
    "deps": [
     "jsonrpc"
    ],
-   "commit": "963b4af6ce743fbb6224f61bb61f05de1c37f511",
-   "sha256": "05k1j3xnzs4swl4xj2l5kpazq603jyqqq3iz7vf4f3iily81csfx"
+   "commit": "125e0a4478ff1404880ea4e593f5e4ff0122cb83",
+   "sha256": "02rapj0vgnml518hr1vxvv7bljpa6ldcnxi676gysng2p1kn4f0q"
   }
  },
  {
@@ -79966,11 +80234,11 @@
   "repo": "ideasman42/emacs-meep",
   "unstable": {
    "version": [
-    20251126,
-    308
+    20251216,
+    648
    ],
-   "commit": "f03cb16f39174ee9b03c245193aee964d17eb53b",
-   "sha256": "0ggyvrhfldkk6v8w7gcas98dccrb080dgc2n2v4dzlfvh0krhsai"
+   "commit": "7326cf40194d41362044fff9fe171b7369273142",
+   "sha256": "0jkghdmgrmp17hfy1l426yzb73gmwqfqw1zkm522pnbnnvh3lzsf"
   }
  },
  {
@@ -80200,14 +80468,14 @@
   "repo": "skissue/meow-tree-sitter",
   "unstable": {
    "version": [
-    20251118,
-    1939
+    20251214,
+    323
    ],
    "deps": [
     "meow"
    ],
-   "commit": "ef69efbbc5a7d13c29ce871327a51622e03eafc7",
-   "sha256": "0zibaf43fzk1xrng9isrsfhw85wyh3aq7hn94gl29wjnzv01sc2a"
+   "commit": "f050dc0867b7a37efc2c6432b33305a0f14b1029",
+   "sha256": "14fvrxpz6lrdqwa540llqjj98m7bdsv1np9nss9bdffckcgxyf7f"
   },
   "stable": {
    "version": [
@@ -80556,8 +80824,8 @@
   "repo": "seblemaguer/metal-archives.el",
   "unstable": {
    "version": [
-    20240824,
-    1026
+    20251204,
+    1858
    ],
    "deps": [
     "alert",
@@ -80565,8 +80833,8 @@
     "metal-archives",
     "org-ml"
    ],
-   "commit": "b7279dd0331cb5da4a8f0aa25378d22e0042dc40",
-   "sha256": "05s8rwp3qmsxadq3wbwvj0czwkp16vn2rrjpjrrjbd80yh80grwn"
+   "commit": "b4924354481b853a6fee58b2817a6b0a3e1674b7",
+   "sha256": "1rpgiqylivcd22dvj8sr01b1wzq7zzc2gr8d9mscpdclzq6r54ib"
   }
  },
  {
@@ -80691,11 +80959,11 @@
   "repo": "kazu-yamamoto/Mew",
   "unstable": {
    "version": [
-    20251104,
-    625
+    20251127,
+    544
    ],
-   "commit": "e50839aebada2eef2acefcadd1e5e68550dba672",
-   "sha256": "1zks12ga6jsprcrlrzljkfdbf2q1igm3a0wydiwympdam6vnag4b"
+   "commit": "505fa0a42dd16a361bd08030318725ddc8bd8954",
+   "sha256": "1pvdwwzh0v0i013dg1g76zw5dkmc49s5i64a5wqrw2nbjjn6wrm8"
   },
   "stable": {
    "version": [
@@ -81050,14 +81318,14 @@
   "repo": "eki3z/mini-echo.el",
   "unstable": {
    "version": [
-    20250603,
-    1543
+    20251203,
+    1147
    ],
    "deps": [
     "hide-mode-line"
    ],
-   "commit": "bf75ba6db68dc622b537cf322019afcf282cfe3d",
-   "sha256": "0viacf7k7z7wlrpxz4p0w09iggxg5pp3fb833has2v4qkkl6vsw9"
+   "commit": "3a490395652ff7938129f84c7154996672244baf",
+   "sha256": "1y40xffpakq7b8wrbvhcncrhvd006h44avms5nzyypisvcdmjvbf"
   },
   "stable": {
    "version": [
@@ -81295,14 +81563,14 @@
   "repo": "tarsius/minions",
   "unstable": {
    "version": [
-    20251101,
-    2032
+    20251211,
+    1945
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7bd15dd0a12e898db6b24b03d4aa797f525fb0e8",
-   "sha256": "06s2gd47q2lp4lj0ycrjihhn41ws9d3mh6ap9a7gz3b0blifpb4i"
+   "commit": "4e27da98ab8f6dc5b56a9e5e2b537f5230da7af7",
+   "sha256": "1yzp8d3g23p71cc8mw16qrj61w9799d908c3mxjwmyy7366s3ssa"
   },
   "stable": {
    "version": [
@@ -81439,28 +81707,28 @@
   "repo": "milanglacier/minuet-ai.el",
   "unstable": {
    "version": [
-    20251015,
-    1814
+    20251218,
+    2234
    ],
    "deps": [
     "dash",
     "plz"
    ],
-   "commit": "6d48b96f09ce3418971cd3ae8ff083b47e440047",
-   "sha256": "1bh31a3xapsggz4blpr5h0gmdcrkv50bpnv87p2xmkm31q9jkykm"
+   "commit": "d3ce06dfd33f475a63544c1937868a907553afae",
+   "sha256": "1i99gx9h4idbc73lff14gl7bpp05wgk47wjr5ypnww26nn51a07y"
   },
   "stable": {
    "version": [
     0,
-    6,
-    0
+    7,
+    1
    ],
    "deps": [
     "dash",
     "plz"
    ],
-   "commit": "a6f4daf27e5816dc9cddf744a844a007084a93ac",
-   "sha256": "15zhdzbk2nsn0gxawpzg9vlsqmddbhnv7jg896kjhsf1if12bvmi"
+   "commit": "7b34bf0f0334478dab15ce185eacc794a6c7415f",
+   "sha256": "085iclc2766sv6mxim7ppxdcss769zax2gk92wpj5130zpayngzq"
   }
  },
  {
@@ -82026,11 +82294,11 @@
   "repo": "ideasman42/emacs-mode-line-idle",
   "unstable": {
    "version": [
-    20250918,
-    51
+    20251213,
+    954
    ],
-   "commit": "9275f772db735215f121edcd4498810fa90ea8d4",
-   "sha256": "0rrj86m5pg3mfqmvdvnbcyn5cvdi375yhv8qq89n112s9gy8zsqj"
+   "commit": "a024ff2cad890ce83d08dafbd9fc4754ceda3100",
+   "sha256": "04v5dvn5dmd7p6pd36cam262j2ywjbvpihfb4cbg476rayq9q7vn"
   }
  },
  {
@@ -82194,11 +82462,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20251129,
-    513
+    20251219,
+    1306
    ],
-   "commit": "c41281151f71f76a50f463e041bd2298d78c5220",
-   "sha256": "17q56bf61hr0lf4dhkj0afifqvisb2vlrbq82jrrcwq9qknqjgly"
+   "commit": "46d4b492664bdaafc814c4a5017da995a8d0d1ee",
+   "sha256": "1d09gybic2ivly8bp9171gfrrvabz74wwwr1s4avzldrswxrmdii"
   },
   "stable": {
    "version": [
@@ -82218,11 +82486,11 @@
   "repo": "kuanyui/moe-theme.el",
   "unstable": {
    "version": [
-    20250527,
-    611
+    20251218,
+    536
    ],
-   "commit": "212d05cf64ac7b8387c7a66b0630cc027c7da7b5",
-   "sha256": "09hlh2ldjw2q324791rkck92fccxq7wj9g6d9l0jda31vwm2vd5v"
+   "commit": "a7c8279e8e6160a52236a69ef1a3b2111be29693",
+   "sha256": "1c657z5pm6j6dyddzyjrbilsxzdm8sr3jkjrbf452fjyr697kzw5"
   },
   "stable": {
    "version": [
@@ -82987,11 +83255,11 @@
   "repo": "google/mozc",
   "unstable": {
    "version": [
-    20250602,
-    713
+    20251022,
+    236
    ],
-   "commit": "d703e617246b3916edcb5b95812badef1a2764bc",
-   "sha256": "15wjfmz7bjac9dcyvv1ndxcnskgaz5jn95rac5y43jwljvw3nnfx"
+   "commit": "d9c3f195582de6b0baa07ecb81a04e8902acf9af",
+   "sha256": "12mpqlw7msmy62mwyxc1jyc30777iy5nyij2sn90pvz6x8n2n94b"
   },
   "stable": {
    "version": [
@@ -83598,29 +83866,29 @@
   "repo": "lordpretzel/mu4e-views",
   "unstable": {
    "version": [
-    20250302,
-    1417
+    20251130,
+    249
    ],
    "deps": [
     "esxml",
     "ht",
     "xwidgets-reuse"
    ],
-   "commit": "0be7be5cf10808adabf93cdcb892a340a761ddd9",
-   "sha256": "0p6zkn8kzspfilig6hbm9a6sx1fr9p8mw968sg2xz7dmkdlvwvkk"
+   "commit": "892ea3163fa4964e9fc99e732e0c0d21d4931ae7",
+   "sha256": "1qw5plmmpi5jakxgcpxfaia40ka6pshz7p4rrpchn1k2lfc04q20"
   },
   "stable": {
    "version": [
     0,
-    7
+    8
    ],
    "deps": [
     "esxml",
     "ht",
     "xwidgets-reuse"
    ],
-   "commit": "e0f60e314d034e02fbc3696c3cb9e3598eed9070",
-   "sha256": "0n6s4qab595rda1xfyad9qvry1ipfih4jzkaxabhw3a60jk3h3vy"
+   "commit": "892ea3163fa4964e9fc99e732e0c0d21d4931ae7",
+   "sha256": "1qw5plmmpi5jakxgcpxfaia40ka6pshz7p4rrpchn1k2lfc04q20"
   }
  },
  {
@@ -83631,11 +83899,11 @@
   "repo": "timmli/mu4e-walk",
   "unstable": {
    "version": [
-    20251128,
-    1525
+    20251216,
+    2015
    ],
-   "commit": "9fb9efd3b99a06ac75535a1cd6630515f1a632ca",
-   "sha256": "1szwnacn0bj82mp2bs88ss869jivwc03iz1nq5kh8hl37j5378v1"
+   "commit": "3d0b613cfdd52f0ddf56f305d8f96e9a52b3e4f9",
+   "sha256": "18n6l3pgh57mll2rgg2byxyzimbknq2waaik42vd3svaf913npzk"
   }
  },
  {
@@ -84467,6 +84735,30 @@
    "sha256": "1pd6c0jc1zxx3i3nk4qdx7gdf1qn8sc9jgqd72pkkpzvdwv998cp"
   }
  },
+ {
+  "ename": "nael",
+  "commit": "fcba56a2a43e730605340af7d94d609e2a15eaf4",
+  "sha256": "09fw11fpyimyhlnwpcmpdn148dkwlrpbbs8frvzyn38rlmyi740n",
+  "fetcher": "codeberg",
+  "repo": "mekeor/nael",
+  "unstable": {
+   "version": [
+    20251217,
+    1400
+   ],
+   "commit": "7a8fb2615a10f57380bb83fad1f0c12775c4b6c5",
+   "sha256": "0dxbv0v2mpc69p5xig33mavnap9hcyzcrrqz61drbzva4cd7lln0"
+  },
+  "stable": {
+   "version": [
+    0,
+    6,
+    4
+   ],
+   "commit": "5524ce167c3f2e8de318c3b0d46a048cb981e129",
+   "sha256": "110zspf6wgzfbabhxc2aw3cn9464xyj8j7rjka6qcvp04yx7iw73"
+  }
+ },
  {
   "ename": "naga-theme",
   "commit": "7ce263bd4cfb1985bcc2669a7a4908946f763128",
@@ -85042,20 +85334,20 @@
   "repo": "babashka/neil",
   "unstable": {
    "version": [
-    20241209,
-    1218
+    20251217,
+    857
    ],
-   "commit": "0b7373dd1b5a0dc7f8aff83b8e65d75d7d5e23bc",
-   "sha256": "1hbhab0xc7hksfpmjd93zg8xsch3vjnq67hz99s91l8hnqcik939"
+   "commit": "196e8f7933289902965fdc6da2d0227b80e06936",
+   "sha256": "1rn5ykaccwmgx7s68nksfv6v5s9qz7saq3ayhafzfpv3smj02p0m"
   },
   "stable": {
    "version": [
     0,
     3,
-    68
+    69
    ],
-   "commit": "78ffab1868dc04b2eec5d7195d2d8f92c416e528",
-   "sha256": "0z3imz4b2j64pri0nml3v4lhlycw5ah271q4qi5g8qifbfn9anms"
+   "commit": "fa793214d7820e6763108c942e9cf16e1cd2db96",
+   "sha256": "0lk0ppykxp4nci6989bz0rh5jb4a4pl0pdzqim87kxv1ji2rc6rm"
   }
  },
  {
@@ -85143,11 +85435,11 @@
   "repo": "rainstormstudio/nerd-icons.el",
   "unstable": {
    "version": [
-    20251125,
-    1823
+    20251214,
+    1318
    ],
-   "commit": "772987a28d6408f840331c52c91d04b623a87048",
-   "sha256": "0n3kjz3ir43ghs0pq86plcz5mpf3m0qn19ahi0705pv56hgvr0h8"
+   "commit": "081f6f4f99b9460b63b5a2a6087b62fefd06a5d0",
+   "sha256": "078lac0zdi7xzrgr3rc6xri05w6ch9iva5whyra5mxmkf89fn531"
   },
   "stable": {
    "version": [
@@ -85314,15 +85606,15 @@
   "repo": "hron/nerd-icons-xref",
   "unstable": {
    "version": [
-    20250625,
-    1113
+    20251214,
+    1029
    ],
    "deps": [
     "nerd-icons",
     "xref"
    ],
-   "commit": "477369eac3597199a42c15aa0b9bbce9498d56fe",
-   "sha256": "06k1f50nb6mwqwpll2ppb80xzjqzngnmpkhf08dihxpdg8kjfgca"
+   "commit": "47db9ce08fe6514ddb36bdd714256f4e3985579a",
+   "sha256": "0dfnbxv31b8fsm4318bykj0vi9vjsh7a315w0plrrprqmqjkx7vl"
   }
  },
  {
@@ -85374,11 +85666,11 @@
   "repo": "Feyorsh/nethack-el",
   "unstable": {
    "version": [
-    20251025,
-    1205
+    20251213,
+    1310
    ],
-   "commit": "c3d4b8980fa812de2f07094e3d1aac90eed7d7a7",
-   "sha256": "03hqzs34098qnxsnwiklcwqx6b4d4z2lgz1vl0pdd04k3v2z24r3"
+   "commit": "475d6113aa8a09fb81b581f3fb23fbfe76f7de22",
+   "sha256": "10p9jlb685ij3z45hsiybrf6zixibn66d0z444f2j8fimjbzh8wa"
   }
  },
  {
@@ -85799,11 +86091,11 @@
   "repo": "mrcnski/nimbus-theme",
   "unstable": {
    "version": [
-    20250327,
-    1319
+    20251201,
+    2205
    ],
-   "commit": "cb52913a6875df509f3ac8f2302f869abd65f670",
-   "sha256": "14fiqll57y04qb4phkjvwga2vypla0xs84m0g488hnz7gzlmxhpx"
+   "commit": "fb35c0c89e7da72945d3ee6f72042f25920adb04",
+   "sha256": "00g509drv53h10bd0r24i52vvdz7wh2ljsx1kwybsd1pgnxx8qs0"
   },
   "stable": {
    "version": [
@@ -86836,15 +87128,15 @@
   "repo": "publicimageltd/notmuch-bookmarks",
   "unstable": {
    "version": [
-    20230727,
-    1504
+    20251203,
+    2059
    ],
    "deps": [
     "notmuch",
     "seq"
    ],
-   "commit": "7c053fd2d278dc3a9f07f86975867bfbb4e7448d",
-   "sha256": "1azg565r94h7qaxsv5qsc2x11clhsvlb49ssn06ashh2my9xxxj7"
+   "commit": "11375003fc0a8440b7ff721b786a8eb4493af45f",
+   "sha256": "13xim9f91h8bmscch2d8fz324c7g2j02n165kpw7yszg4snikgk1"
   },
   "stable": {
    "version": [
@@ -86962,14 +87254,14 @@
   "url": "https://depp.brause.cc/nov.el.git",
   "unstable": {
    "version": [
-    20250615,
-    1051
+    20251213,
+    1501
    ],
    "deps": [
     "esxml"
    ],
-   "commit": "933816c190633fa1f2f0667ba105d1311572b3c6",
-   "sha256": "0bjvgdhjh10yhg8hyi7bkbfdrv78s46y3ijzagi3ba3d6fvs7vdk"
+   "commit": "874daf5e4791a6d4f47741422c80e2736e907351",
+   "sha256": "1gvi6b5lwyv4bc7f76npdj780v5k1ggnnknh7050xifawri3a2ja"
   },
   "stable": {
    "version": [
@@ -87677,20 +87969,20 @@
   "repo": "will-abb/aws-athena-babel",
   "unstable": {
    "version": [
-    20251102,
-    2212
+    20251130,
+    2251
    ],
-   "commit": "5c73a0ea5b8278c5d288d5fd260b204536fe5413",
-   "sha256": "0zy5z0kjr5zzjxqqx7ha7vvfchm214ii75nkn9rjph6lf6b8wa1c"
+   "commit": "dd46b58566129ab9a2c93d7702d90dea6900fddb",
+   "sha256": "0bs8gppq85vby5yl0gld0rx4x121b4f8b4ljnv9lsscx4p078v8n"
   },
   "stable": {
    "version": [
     2,
     1,
-    4
+    5
    ],
-   "commit": "5c73a0ea5b8278c5d288d5fd260b204536fe5413",
-   "sha256": "0zy5z0kjr5zzjxqqx7ha7vvfchm214ii75nkn9rjph6lf6b8wa1c"
+   "commit": "dd46b58566129ab9a2c93d7702d90dea6900fddb",
+   "sha256": "0bs8gppq85vby5yl0gld0rx4x121b4f8b4ljnv9lsscx4p078v8n"
   }
  },
  {
@@ -87725,14 +88017,14 @@
   "repo": "lhernanz/ob-bigquery",
   "unstable": {
    "version": [
-    20250425,
-    651
+    20251201,
+    558
    ],
    "deps": [
     "org"
    ],
-   "commit": "64d1c6f7fb7f04a8d23a38e648d2558513e98cf6",
-   "sha256": "019q3rwg69ssy4yzcshygkmiwfyj63rm3461lyhck6rxhklksf43"
+   "commit": "1ee7996e603faad6edc1eda09b51c25841262218",
+   "sha256": "0zkk3mdissmnv28cdqyhp540s8khasfln66j6d44k0466ly7h6bg"
   }
  },
  {
@@ -88114,6 +88406,36 @@
    "sha256": "0x6s58fqka5by7mr6w1xqx788han6wrmd0y2xi4sbpk4nyknld4x"
   }
  },
+ {
+  "ename": "ob-duckdb",
+  "commit": "02caf553985115571298e1b6fe89bb4f22d741f6",
+  "sha256": "0xzy3vwiih7fynvkii5xqx549lid0p23r0ypm3ikb3rjww283mb1",
+  "fetcher": "github",
+  "repo": "gggion/ob-duckdb",
+  "unstable": {
+   "version": [
+    20251220,
+    1924
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "c50b3168dc40ba646f137e8f090a2272f611d135",
+   "sha256": "0wmp0sssmz22x4ha7nb1l455cd1wg4hfinqzcg7haj3d3d2b6f7d"
+  },
+  "stable": {
+   "version": [
+    2,
+    2,
+    0
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "c50b3168dc40ba646f137e8f090a2272f611d135",
+   "sha256": "0wmp0sssmz22x4ha7nb1l455cd1wg4hfinqzcg7haj3d3d2b6f7d"
+  }
+ },
  {
   "ename": "ob-elixir",
   "commit": "287e4758f6f1df0152d68577abd91478c4a3f4ab",
@@ -88515,11 +88837,11 @@
   "repo": "sunflowerseastar/ob-llm",
   "unstable": {
    "version": [
-    20250630,
-    303
+    20251208,
+    18
    ],
-   "commit": "f667dbce7fb30c8acac06a03e60447663616da12",
-   "sha256": "096f92wn66zpvl7mpqk9c9v7vpnq2h367jrmf3870d00ck1myckr"
+   "commit": "16237613f3ce1fd909544ef8acc402674c482ed0",
+   "sha256": "0ks6irdif1n7jfkv3yil4pj848pi1smcfc1i01qr1m9071s6ya1m"
   },
   "stable": {
    "version": [
@@ -89369,11 +89691,11 @@
   "repo": "tarides/ocaml-eglot",
   "unstable": {
    "version": [
-    20251114,
-    737
+    20251219,
+    1518
    ],
-   "commit": "588e3a51433a9d8acd66dc4ecb3f1b9aee222cf1",
-   "sha256": "0z90hc08yv7ihpqdkslw5ay84q08zc1w5jxsq0gxambs1g25akw8"
+   "commit": "ca06dee696552d72eb968a3cb385a88663ff56dc",
+   "sha256": "0ixhb45rgidj0h9b6grp42lihfaak7y41nv81hs8bf66ds3nb5xw"
   },
   "stable": {
    "version": [
@@ -89838,11 +90160,11 @@
   "repo": "captainflasmr/ollama-buddy",
   "unstable": {
    "version": [
-    20250723,
-    759
+    20251211,
+    1257
    ],
-   "commit": "829bfc32aa3cb28b6f2b60f151cfe1b0b2f761f0",
-   "sha256": "17jrpmj5wnafwsbvwrdfds9c92nflcf5sipd37ci4gsjckd83wvq"
+   "commit": "3e5e38c2263f2ece0c276d79778fed01448b5446",
+   "sha256": "12day7zx2bvh3y51hz3dh3bhcwfxrncmyxrbsk1p37z5jlm4khcr"
   },
   "stable": {
    "version": [
@@ -90754,14 +91076,14 @@
   "repo": "rksm/org-ai",
   "unstable": {
    "version": [
-    20250418,
-    2323
+    20251203,
+    1121
    ],
    "deps": [
     "websocket"
    ],
-   "commit": "cc4a4eb778e4689573ebd2d472b8164f4477e8b8",
-   "sha256": "00pwgpw2yaxi9rwcs36iv569db506phiw9fby912fh1nav44nh89"
+   "commit": "28a974c3bf55dc5e6b364707fcb2f0e75550d1c1",
+   "sha256": "0h749sf86qqxl8y66g8n9k5i4ndw7wpybzxnl9k42z4dak4jb073"
   },
   "stable": {
    "version": [
@@ -91118,28 +91440,28 @@
   "repo": "will-abb/org-aws-iam-role",
   "unstable": {
    "version": [
-    20251026,
-    2308
+    20251130,
+    2226
    ],
    "deps": [
     "async",
     "promise"
    ],
-   "commit": "9c246fe5c716e8515524bd7c1dfd6dcd64114375",
-   "sha256": "00wm2slpwhcwizqj739w7s0x092432mxays0r6cz72dnwzf3lbw5"
+   "commit": "f5dd83600fa1501e27d5b98beb41272cb3aa9021",
+   "sha256": "1h1yaamn0h0xai0jpirrjvjw13dxk1x3qfd5w4mmhl11mm4x71jn"
   },
   "stable": {
    "version": [
     1,
-    4,
-    1
+    6,
+    4
    ],
    "deps": [
     "async",
     "promise"
    ],
-   "commit": "9c246fe5c716e8515524bd7c1dfd6dcd64114375",
-   "sha256": "00wm2slpwhcwizqj739w7s0x092432mxays0r6cz72dnwzf3lbw5"
+   "commit": "f5dd83600fa1501e27d5b98beb41272cb3aa9021",
+   "sha256": "1h1yaamn0h0xai0jpirrjvjw13dxk1x3qfd5w4mmhl11mm4x71jn"
   }
  },
  {
@@ -91531,26 +91853,26 @@
   "repo": "swflint/org-cite-overlay",
   "unstable": {
    "version": [
-    20241014,
-    238
+    20251130,
+    300
    ],
    "deps": [
     "citeproc"
    ],
-   "commit": "1dc51ff85aedb1097fd4131d08cf964d2c8bdddd",
-   "sha256": "0ai7kf4riihph2hsxknb6cqigd3g1n5gmsm8cix1aj2z43bxf4sk"
+   "commit": "452f467f044866b169314d6b691e22f95c94e2b5",
+   "sha256": "01payrd42n1qa1j6s2p5h48plq2y9n1bsmbk1h79a2k2jz78jlk3"
   },
   "stable": {
    "version": [
     1,
     1,
-    0
+    1
    ],
    "deps": [
     "citeproc"
    ],
-   "commit": "67f375562d3bba1d31c780edcbf5a9a979c71d69",
-   "sha256": "0axwvzwxhyh6k4bs0arz55acbnng3p54ynzw8gwmpba61wxlw17q"
+   "commit": "452f467f044866b169314d6b691e22f95c94e2b5",
+   "sha256": "01payrd42n1qa1j6s2p5h48plq2y9n1bsmbk1h79a2k2jz78jlk3"
   }
  },
  {
@@ -91561,8 +91883,8 @@
   "repo": "swflint/org-cite-overlay",
   "unstable": {
    "version": [
-    20241014,
-    238
+    20251130,
+    300
    ],
    "deps": [
     "citeproc",
@@ -91570,14 +91892,14 @@
     "universal-sidecar",
     "universal-sidecar-citeproc"
    ],
-   "commit": "1dc51ff85aedb1097fd4131d08cf964d2c8bdddd",
-   "sha256": "0ai7kf4riihph2hsxknb6cqigd3g1n5gmsm8cix1aj2z43bxf4sk"
+   "commit": "452f467f044866b169314d6b691e22f95c94e2b5",
+   "sha256": "01payrd42n1qa1j6s2p5h48plq2y9n1bsmbk1h79a2k2jz78jlk3"
   },
   "stable": {
    "version": [
     1,
     1,
-    0
+    1
    ],
    "deps": [
     "citeproc",
@@ -91585,8 +91907,8 @@
     "universal-sidecar",
     "universal-sidecar-citeproc"
    ],
-   "commit": "67f375562d3bba1d31c780edcbf5a9a979c71d69",
-   "sha256": "0axwvzwxhyh6k4bs0arz55acbnng3p54ynzw8gwmpba61wxlw17q"
+   "commit": "452f467f044866b169314d6b691e22f95c94e2b5",
+   "sha256": "01payrd42n1qa1j6s2p5h48plq2y9n1bsmbk1h79a2k2jz78jlk3"
   }
  },
  {
@@ -91855,15 +92177,15 @@
   "repo": "emacsomancer/org-daily-reflection",
   "unstable": {
    "version": [
-    20251129,
-    33
+    20251208,
+    558
    ],
    "deps": [
     "compat",
     "org"
    ],
-   "commit": "42a8da2a20c4ac31248072ce17803c0a579d11f6",
-   "sha256": "0ybs1mnmq893g23zxj511bs1w0ii39c71wf0np7yqavlyrp0m2h3"
+   "commit": "d72170fd1cf9b605a13a80b9aa2d5301d6232033",
+   "sha256": "1wc2syy24902n8lncqljw4wlgk8q0n961gqv65ig7y6vwf4ng5qk"
   }
  },
  {
@@ -93092,15 +93414,15 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20251108,
-    1403
+    20251211,
+    429
    ],
    "deps": [
     "nerd-icons",
     "qrencode"
    ],
-   "commit": "a9ac59ca6eaade6a3394f1f27a45ef661735f92a",
-   "sha256": "0nscyh3cy8lb0fk6fshna03iymz2hakqs0bh5c04s1y9cgr2whgp"
+   "commit": "4083d40165f6f2b4564e09d051001315de24dcb7",
+   "sha256": "0lav5547v3427xdhx4z3xapp301y8ps8k32dy9dyp1kxnz7mqh4w"
   },
   "stable": {
    "version": [
@@ -93185,11 +93507,11 @@
   "repo": "Anoncheg1/emacs-org-links",
   "unstable": {
    "version": [
-    20251007,
-    1800
+    20251218,
+    1721
    ],
-   "commit": "77c13e3dc936c164a46ff4c479b22a2ec12403b6",
-   "sha256": "15656phinm25smk88j519dq5c9bfpvddp13pwphgjibw5n9scs44"
+   "commit": "bc174233f9c11c74cdd15a678d91427ff58715ad",
+   "sha256": "06bmpl60s9sb6k7snqihi9nfcyj1mzpr3jpjxkkd14cp72r5wisb"
   },
   "stable": {
    "version": [
@@ -93313,15 +93635,15 @@
   "repo": "meedstrom/org-mem",
   "unstable": {
    "version": [
-    20251107,
-    2038
+    20251108,
+    841
    ],
    "deps": [
     "el-job",
     "llama"
    ],
-   "commit": "531a6b571ba0dcfa77a1997fb2b216a020ca6563",
-   "sha256": "0ga21yxyy2yr9bplgdqfhf8sc67ynjvzacl8l2j1i1rjj9a3h3g4"
+   "commit": "0a33650ccb79c9bd49d7598fbb8f09beb2153350",
+   "sha256": "0jrisa0w6khiv2mndhyrr0yjsg191yix4gpj2g57nvp80l3xbnbl"
   },
   "stable": {
    "version": [
@@ -93345,11 +93667,11 @@
   "repo": "org-mime/org-mime",
   "unstable": {
    "version": [
-    20251129,
-    111
+    20251201,
+    245
    ],
-   "commit": "bdca3b962d618728c36444415d64b73e70bdba15",
-   "sha256": "0zqpalax4i67x7mzs9x7hxd81hgq0cva1b7kag4mg1c46z6zm4ki"
+   "commit": "ffaad784a8597ee52842a578c01bd347d3e0281d",
+   "sha256": "1jbcv7mh5w2bnxrwsynv1gyfwyansfvzxampmnywvmrgs1656sky"
   },
   "stable": {
    "version": [
@@ -93440,27 +93762,27 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20251013,
-    934
+    20251219,
+    1424
    ],
    "deps": [
     "compat",
     "org"
    ],
-   "commit": "8829e48aabd289f970d39875f40915526f3423f2",
-   "sha256": "1vyfv56cgpp5x3sanq6qsxhd6cgjf2n9awcgy1giary1kad455bl"
+   "commit": "55b5bbeb1eb9483d0cb43f4803615c380bf3b1ed",
+   "sha256": "0s5sh1hiwmnpyj5jvy93wi1aqf85dznz7rr9kbm77zcfsyqhnly2"
   },
   "stable": {
    "version": [
     1,
-    10
+    11
    ],
    "deps": [
     "compat",
     "org"
    ],
-   "commit": "8829e48aabd289f970d39875f40915526f3423f2",
-   "sha256": "1vyfv56cgpp5x3sanq6qsxhd6cgjf2n9awcgy1giary1kad455bl"
+   "commit": "55b5bbeb1eb9483d0cb43f4803615c380bf3b1ed",
+   "sha256": "0s5sh1hiwmnpyj5jvy93wi1aqf85dznz7rr9kbm77zcfsyqhnly2"
   }
  },
  {
@@ -93676,30 +93998,30 @@
   "repo": "meedstrom/org-node",
   "unstable": {
    "version": [
-    20251128,
-    1323
+    20251218,
+    306
    ],
    "deps": [
     "llama",
     "magit-section",
     "org-mem"
    ],
-   "commit": "56c5adb3b421894aec8ccc6d7fa9b4b3385a4ac9",
-   "sha256": "10c71yhbhjm21fq3wqln5ldrag84mri435xxwhcgzz3krhyxmijf"
+   "commit": "3956804cc0cc19fba0d98b2eb9b76056feda77ae",
+   "sha256": "08nxg96hkn8k4ikzvx0whx8x955mrl85dh493mq90m73sffi9scg"
   },
   "stable": {
    "version": [
     3,
-    9,
-    9
+    12,
+    1
    ],
    "deps": [
     "llama",
     "magit-section",
     "org-mem"
    ],
-   "commit": "56c5adb3b421894aec8ccc6d7fa9b4b3385a4ac9",
-   "sha256": "10c71yhbhjm21fq3wqln5ldrag84mri435xxwhcgzz3krhyxmijf"
+   "commit": "1bbcd8d644e4044befa4609b87b34737f24a410b",
+   "sha256": "1g6lasaz3vjknfr2y05dz7k28rb3bia8ni112031xs38db9jamq5"
   }
  },
  {
@@ -94388,28 +94710,28 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20250821,
-    1332
+    20251222,
+    1526
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "ca0d49878760d7d6a044857f7be2f2ee91e166e5",
-   "sha256": "07hi41mi1bgf0mldh6rxhji8hddqk6b1gk92p2832wiv1v408687"
+   "commit": "80bee1b270b142e3d9fd0b6ab94e42ba388a7b74",
+   "sha256": "19w33kxqgiwj3yjd1q5zxcm34hcmvcb7wjbaz1ks0yydwfjjgbgj"
   },
   "stable": {
    "version": [
     3,
-    36,
-    0
+    37,
+    1
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "da7e1feba964cd5542515c1ca354a407e70bd06a",
-   "sha256": "1xq650vcyh4z4qlsgx96wf7xdlh06hvz93i1icybm8vi1lmm2nm3"
+   "commit": "9485d2e1693d5d8bcb4806fdc7923496554f18e7",
+   "sha256": "1rnc240ibxgl103c50xc7aiigcqfhlqwwvzp658n4q8f1qr77y8v"
   }
  },
  {
@@ -94567,8 +94889,8 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20251123,
-    1710
+    20251206,
+    1422
    ],
    "deps": [
     "avy",
@@ -94581,8 +94903,8 @@
     "request",
     "transient"
    ],
-   "commit": "5275e58bca7e36c588e519c1b3ebe1e6b28a0654",
-   "sha256": "17npml1j3cyy10aycvb85m9izp48rvg22l6gmaq99r2p9zn5w4py"
+   "commit": "dc2481d430906fe2552f9318f4405242e6d37396",
+   "sha256": "0q3fkqzdk52y6cnl5p6igrczr8v9l0jc1rp7pp27isjq8mjyvkgs"
   },
   "stable": {
    "version": [
@@ -94822,19 +95144,18 @@
   "repo": "ahmed-shariff/org-roam-ql",
   "unstable": {
    "version": [
-    20251116,
-    829
+    20251217,
+    2009
    ],
    "deps": [
     "dash",
     "magit-section",
     "org-roam",
-    "org-super-agenda",
     "s",
     "transient"
    ],
-   "commit": "b1b91d6e1847807268f1cf24c92bec56863e8877",
-   "sha256": "1zas6vjzrym5996015v1mq4c3yxhdg4jzhqyhzk1xkzpsj825im9"
+   "commit": "420ce9b5a28c8e9c9583cb88142e83d905e06c96",
+   "sha256": "0wiabpv2yly08inwabkd52dvd2ag9nvdk5ifxrdp7kqqw4nramz2"
   },
   "stable": {
    "version": [
@@ -95163,8 +95484,8 @@
   "repo": "tanrax/org-social.el",
   "unstable": {
    "version": [
-    20251124,
-    950
+    20251218,
+    930
    ],
    "deps": [
     "emojify",
@@ -95172,14 +95493,13 @@
     "request",
     "seq"
    ],
-   "commit": "bdc0e7918abd9f9977e522d8a97acde2a1dd33f3",
-   "sha256": "06d8z4jvrxwi3r0wh5wdrlrsxksplwyg1iiiwbfgajx9d84y0md6"
+   "commit": "b8d9e0586a8cfdfaa610f830ad8da77fb45afaf8",
+   "sha256": "0iqyv6fbqnnxd2lk1inj9jryk8bkp7mpha5awb961yf9yxsd8kha"
   },
   "stable": {
    "version": [
     2,
-    7,
-    1
+    8
    ],
    "deps": [
     "emojify",
@@ -95187,8 +95507,8 @@
     "request",
     "seq"
    ],
-   "commit": "bdc0e7918abd9f9977e522d8a97acde2a1dd33f3",
-   "sha256": "06d8z4jvrxwi3r0wh5wdrlrsxksplwyg1iiiwbfgajx9d84y0md6"
+   "commit": "08dbb4ac30c8260deaecc7d14d732aa80624be20",
+   "sha256": "051k9l5w78xzs2j6md89fdablj13lvn62cn1r6cqirp2dd1nnlva"
   }
  },
  {
@@ -95272,15 +95592,15 @@
   "repo": "bohonghuang/org-srs",
   "unstable": {
    "version": [
-    20251116,
-    1631
+    20251217,
+    1414
    ],
    "deps": [
     "fsrs",
     "org"
    ],
-   "commit": "dcfcddd769be3fb2f4bd08cf78bd56f15b183085",
-   "sha256": "1ninqrwslvpwkbs4a7yzlwilz7hhimwv91xxsa33sxvgdmpmcmrn"
+   "commit": "6b66dce1b8729558b9e7d7e775e51e05c4e398ec",
+   "sha256": "04ypgpfypq2lxrxdcsjgav9kfp74y3q9pn6vhj09j6zaf98m11r7"
   }
  },
  {
@@ -95610,14 +95930,14 @@
   "url": "https://repo.or.cz/org-tag-beautify.git",
   "unstable": {
    "version": [
-    20251107,
-    1152
+    20251202,
+    947
    ],
    "deps": [
     "nerd-icons"
    ],
-   "commit": "9f9f9decde736c41cc1455c0c98a5ec4b7c8b3b6",
-   "sha256": "1jk8da77xcancwsrkrvcwwndfqbwailddf95jag4shh0980xvvfb"
+   "commit": "20c750de61540c144155c1dbe1cae00313215fa1",
+   "sha256": "1sq2m3d2gabmhm44w7mas906njhqgy6b0k1fa83kz8wf7as7q88p"
   }
  },
  {
@@ -96203,11 +96523,11 @@
   "repo": "amno1/org-view-mode",
   "unstable": {
    "version": [
-    20240218,
-    1930
+    20251211,
+    720
    ],
-   "commit": "0d48e9c7e81d973f33e97d364e4ea77576d53f46",
-   "sha256": "1nrdq9x0xgv581dddg5crfyy7znzfk9n63x97favr7nqiz5cnnli"
+   "commit": "8082b9e9841d1a2e947ab7bebbdf0c49c4b64cdf",
+   "sha256": "1db7gqz5l5sfcac4s7n5fbf3f6xxax9iskn0rgrq50xqjpp1l32c"
   }
  },
  {
@@ -96711,6 +97031,42 @@
    "sha256": "1w5g75mqigfjcwywhdlv6dqpj173wzkagaxsq38kx1j4p7i0sl2p"
   }
  },
+ {
+  "ename": "orgit-file",
+  "commit": "181f60c428e5f6f4e41bde8814f303733456c270",
+  "sha256": "1blkrsl6aarmraz2ip4zp81xkqv5bz3chl1sniviyavg0s18a0f3",
+  "fetcher": "github",
+  "repo": "gggion/orgit-file",
+  "unstable": {
+   "version": [
+    20251222,
+    1309
+   ],
+   "deps": [
+    "compat",
+    "magit",
+    "org",
+    "orgit"
+   ],
+   "commit": "08f7a16f3cc3d6a85ad4cad89d4c31b3b1c9346d",
+   "sha256": "0wwpq5lj9mklmcf79gff020cv01ppfkdk9lxzqw5f0wkfzm9r7ng"
+  },
+  "stable": {
+   "version": [
+    0,
+    4,
+    0
+   ],
+   "deps": [
+    "compat",
+    "magit",
+    "org",
+    "orgit"
+   ],
+   "commit": "08f7a16f3cc3d6a85ad4cad89d4c31b3b1c9346d",
+   "sha256": "0wwpq5lj9mklmcf79gff020cv01ppfkdk9lxzqw5f0wkfzm9r7ng"
+  }
+ },
  {
   "ename": "orgit-forge",
   "commit": "d180f7bb9d937d574726326b788f3721266e31a8",
@@ -96927,11 +97283,11 @@
   "repo": "tbanel/orgaggregate",
   "unstable": {
    "version": [
-    20251123,
-    324
+    20251216,
+    1352
    ],
-   "commit": "ba29730e6687b5c23fde7406c0ed845b08dc8035",
-   "sha256": "09gk6041izzyl4sn1i8rnjzfzrf0pyjh5k9cmjplf2b3i1ds59nq"
+   "commit": "710bcf8705aaf94ff749f41eead9d7a774a7d788",
+   "sha256": "0fkh8i4wv8yb1qciypd50mp347na46c32k94lgy7sawvlk7zh2hk"
   }
  },
  {
@@ -96972,11 +97328,11 @@
   "repo": "tbanel/orgtbljoin",
   "unstable": {
    "version": [
-    20251102,
-    1248
+    20251216,
+    931
    ],
-   "commit": "7eb59d5967fa104b206f8248d79873ce1ec496e9",
-   "sha256": "1r21n3ks5a7ywb2gblyf8zvg09d8prz9wygdx0ndshyz46m49i10"
+   "commit": "efc557bdb2dd4edeeabb473476d0dc2b207ea28d",
+   "sha256": "1882ckz78gaki4qsizyqak66bhi00grsy93p4gzmm0djqb25zjs7"
   }
  },
  {
@@ -97135,25 +97491,25 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20251116,
-    1456
+    20251221,
+    1844
    ],
    "deps": [
     "compat"
    ],
-   "commit": "21d3f00d1de77688da604e5fe176710b61c1f062",
-   "sha256": "0avn589jp98nwj4i6wpbkxzxqzgffjdwpj942xsns65aj5sqirnp"
+   "commit": "5cd646e6e5bffe53acccf3fc06cf74eb5227a9da",
+   "sha256": "0bwjqzk8s2jfmyqcsfq6j67l3cjq748mvk8dz9l3b40a7y95qwhg"
   },
   "stable": {
    "version": [
     1,
-    9
+    12
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7641bf620bf20b71908702e91c0a5e82a103b196",
-   "sha256": "0qsxhjn192gb896qd3gfk28p16gagv6pwrdssh1b6cvl4qv3m202"
+   "commit": "5cd646e6e5bffe53acccf3fc06cf74eb5227a9da",
+   "sha256": "0bwjqzk8s2jfmyqcsfq6j67l3cjq748mvk8dz9l3b40a7y95qwhg"
   }
  },
  {
@@ -98094,14 +98450,14 @@
   "repo": "kaushalmodi/ox-hugo",
   "unstable": {
    "version": [
-    20250814,
-    1439
+    20251206,
+    1738
    ],
    "deps": [
     "tomelr"
    ],
-   "commit": "6499e35bb04bec2629e51305ffb8a30ae988f92a",
-   "sha256": "1pvglqqq6jnwqq64m9sxfmjprfg5sb8ds4l97qz109wnrhhazgj5"
+   "commit": "b7dc44dc28911b9d8e3055a18deac16c3b560b03",
+   "sha256": "13wawginjihay5fwk1rrcf0rrpf9ssg8bjlbs79r3x3lxafxr20b"
   },
   "stable": {
    "version": [
@@ -98762,14 +99118,14 @@
   "repo": "jmpunkt/ox-typst",
   "unstable": {
    "version": [
-    20251112,
-    1800
+    20251130,
+    1244
    ],
    "deps": [
     "org"
    ],
-   "commit": "d75218627ca8441254b1c562c35673cbd96509ff",
-   "sha256": "12ysw60p72jbyj6z2mc5zia8s3n5bf2s5ylxd5d3gkn925p9qz0d"
+   "commit": "ac8893c79fa85a92a9251a695776971526ba8d76",
+   "sha256": "0fkvkipik2lr97d4ix1zah8qnb48nk44755clmf6yv3xaa2fzxnh"
   }
  },
  {
@@ -98985,11 +99341,11 @@
   "repo": "0xhenrique/pache-dark-theme",
   "unstable": {
    "version": [
-    20250330,
-    1714
+    20251222,
+    925
    ],
-   "commit": "fd6ead16c9f33bebd2cd6fea70c5350d0dd2a6bc",
-   "sha256": "08bylpwzn7bbzslhzh0qkcgxi0yh31j3rbm6sbdca6pd49cwnfjx"
+   "commit": "73f2209c35f2d49fc4292564c9c4305fc16eec5b",
+   "sha256": "0w3vaqh2lj0si7zrqvkpvdgvd94yb5c2n0dx20ls2f3cqfgm6glc"
   }
  },
  {
@@ -99054,14 +99410,14 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20251121,
-    1702
+    20251205,
+    1541
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f6e92ebc2e2503ba9a2ace6d889ce24223045fc6",
-   "sha256": "08spy6d8jf0q2wjhqp4y97w386bzgmifq427664ixa0y7nz674hq"
+   "commit": "bc2764a38de2790dd55a91bc14a5a3165f4ada72",
+   "sha256": "1b5kpzxa42z03d3id8sjpljvkj0s4349k1214qs9z73px12yv8j3"
   },
   "stable": {
    "version": [
@@ -99096,14 +99452,14 @@
   "repo": "purcell/package-lint",
   "unstable": {
    "version": [
-    20250828,
-    1506
+    20251205,
+    1720
    ],
    "deps": [
     "let-alist"
    ],
-   "commit": "f990665a1b4ca9eadbfcdb0b2a22fbb819e78ef4",
-   "sha256": "0gkbflngwmig398p44niwf43cx3gjzck9k9ybfci73c8d9kdfqcr"
+   "commit": "1c37329703a507fa357302cf6fc29d4f2fe631a8",
+   "sha256": "1c5icb7j8jc5d38svpfbxm4m4pdlb3xq4b9m2234wiwf2a128dkz"
   },
   "stable": {
    "version": [
@@ -99796,14 +100152,14 @@
   "repo": "justinbarclay/parinfer-rust-mode",
   "unstable": {
    "version": [
-    20250303,
-    2113
+    20251209,
+    617
    ],
    "deps": [
     "track-changes"
    ],
-   "commit": "d5578ec0b2e907cb1a2600057f524135c4553050",
-   "sha256": "0yrydplbkdhk04gi8jk10w4303sq6byqyvzrj35sfr6726xaw5ww"
+   "commit": "40b4b9f226f115b8eec245ac8f97e43d1bfafa0f",
+   "sha256": "1yjxms5qnz79vxwyna5xh2wpyfaqdn0lasij4w32qhgpyw6c6l0f"
   },
   "stable": {
    "version": [
@@ -99895,11 +100251,11 @@
   "repo": "joostkremers/parsebib",
   "unstable": {
    "version": [
-    20250922,
-    1100
+    20251125,
+    1320
    ],
-   "commit": "4a9df6f1b4f37bbf4f8712eac99c8a25698f1c0e",
-   "sha256": "10qz1d1rj52p3naz8srxxsagi2hl97nfphjyggkn42nx3prpisr6"
+   "commit": "b3990a18984284f0809e6e095196936e65fda2eb",
+   "sha256": "10xdyx6mn25hsyswix0c3bpc07gr2s1vrvdjvd9k9b7dqrfjh167"
   },
   "stable": {
    "version": [
@@ -100330,14 +100686,14 @@
   "repo": "mester/pasvortilo",
   "unstable": {
    "version": [
-    20250803,
-    1944
+    20251210,
+    2125
    ],
    "deps": [
     "transient"
    ],
-   "commit": "04167f479ab38d6de61544abd84d409747b6f802",
-   "sha256": "1nxaxjr6p6i5l4cx2jhph2z10xzb862hpidjiskgj8x32iw345nb"
+   "commit": "a38d016d00164ab319173aa47f2d7f6a7dd1aaf3",
+   "sha256": "1g2szm1vqjj2nv07bxijnb9bklqx5rr1zqi1w940bs53mi3m82kl"
   }
  },
  {
@@ -100988,11 +101344,11 @@
   "repo": "mpwang/perfect-margin",
   "unstable": {
    "version": [
-    20250421,
-    2011
+    20251209,
+    2114
    ],
-   "commit": "43d2b02c5ae23f7165cc42be7656174a8f9298ba",
-   "sha256": "1fcnsjnlp89svbnlqwy8d82r74mqkr8cbir4lh9h1gxvallfjxxs"
+   "commit": "d38a2ff6b89dde81da03e8f4a83c0cad2baade0e",
+   "sha256": "0da994fvk3hgqbkkspsdjaqcbg5h92fjhrcbwp9wnnqd3g4lqy95"
   }
  },
  {
@@ -101411,16 +101767,16 @@
   "repo": "wyuenho/emacs-pet",
   "unstable": {
    "version": [
-    20250803,
-    1832
+    20251217,
+    2147
    ],
    "deps": [
     "f",
     "map",
     "seq"
    ],
-   "commit": "6b62cf5f7e968c8137d8818b58638b2f0e64d02b",
-   "sha256": "01rll2sg5sbhhg1csw0i91kj1hdym4kga198jh1f83q1myspzing"
+   "commit": "222f1da892462d7bea5c7a7bbcb6b5a5f4cb2158",
+   "sha256": "0rm2a1cs4gv30968sap84jm0r5m4mmyi9rbwmdwklfb53698x3v9"
   },
   "stable": {
    "version": [
@@ -102321,11 +102677,11 @@
   "repo": "themkat/pink-bliss-uwu",
   "unstable": {
    "version": [
-    20250927,
-    1515
+    20251211,
+    1304
    ],
-   "commit": "c57272fd37d2d36e91870b0553de6dc51b1e8ca2",
-   "sha256": "0xkr6n3fhk4s9db5wwzki4g72zxvrx2wsmyfz9sjfvzd532lyg8x"
+   "commit": "be3ceccb6fc035ca9dbfff4a54e653b8621f949a",
+   "sha256": "133hpn0c0chs5r9a7a33l0i6jykvhdi3qa02iqnxylai65wr5jbw"
   }
  },
  {
@@ -103819,11 +104175,11 @@
   "repo": "polymode/polymode",
   "unstable": {
    "version": [
-    20250617,
-    1033
+    20251217,
+    1327
    ],
-   "commit": "25ba9463a443f0e904147138f226284e437248d3",
-   "sha256": "0cpx4c4db76yiwwmyhlf5mlwwzddlf5n3cxsm29p9jvwpcw6n0xg"
+   "commit": "a48648fe2b2e7ca7675ae88ddc2d197c25914eb9",
+   "sha256": "0giv0s0vj2yx49mrkfyg06v9xsl8fnvmvmgn7ghk7dxcnpdqq5wf"
   },
   "stable": {
    "version": [
@@ -104176,21 +104532,21 @@
  },
  {
   "ename": "popup-kill-ring",
-  "commit": "0b745b067e5d68467b89e0dbade7a9a76de2946c",
-  "sha256": "1jfw669xi2983jj3hiw5lyhc0rc0318qrmqx03f7m4ylg70dgxip",
+  "commit": "83bfae0e6c0de8435359368192f7a73723197a77",
+  "sha256": "04wvh37aqqc0cp80skpzhckwij8awwcj8r3aqpv26015vj2gcl75",
   "fetcher": "github",
-  "repo": "waymondo/popup-kill-ring",
+  "repo": "doomchild/popup-kill-ring",
   "unstable": {
    "version": [
-    20131020,
-    1854
+    20251130,
+    2000
    ],
    "deps": [
     "popup",
     "pos-tip"
    ],
-   "commit": "dc50b62ae8b7c2675dde96bb410d9bf0e8643f6a",
-   "sha256": "0bpnsc4agy6mcnc79d9a6gi79jiiqrhf3a55pw0p4z16m86vwyqr"
+   "commit": "4558409b105ae5f6089081c238139f53cc3ae84f",
+   "sha256": "0yp4irzgfs1lssi8lzxgfqjvv1f138bclbf14lqs4c4pmwyhaqg7"
   }
  },
  {
@@ -106281,10 +106637,10 @@
   "stable": {
    "version": [
     33,
-    1
+    2
    ],
-   "commit": "a8d85ffbc7158660b4247f732371d1b07780510e",
-   "sha256": "1543zr09jvr986y2b5p02mxr5l3vqppb6z4krcch4dzz98pb0vi1"
+   "commit": "7ccf2060af4cd13c44a8659d0999be6c7a98fcc1",
+   "sha256": "08qwz574h9l2q7bj63v43y1lpidsmb5cv2z71dwlv52mmw2rc2sa"
   }
  },
  {
@@ -106872,11 +107228,11 @@
   "repo": "smoeding/puppet-ts-mode",
   "unstable": {
    "version": [
-    20250503,
-    1625
+    20251212,
+    1319
    ],
-   "commit": "8a4a9609bf8a4615c562ab837ade587bb75fef2f",
-   "sha256": "0lz7qjmifip26bcpjn0vg1nr3rdzn54sn1dakzh0dmqa0rwrbfgz"
+   "commit": "7ef01e46e66b7b02c702bbd0523d63a8d567a474",
+   "sha256": "06dcgv6rd0hyvqzi4y9yh7f1mxb6xha04m00alc4h3fq5626gcb2"
   }
  },
  {
@@ -107012,11 +107368,11 @@
   "repo": "ideasman42/emacs-py-autopep8",
   "unstable": {
    "version": [
-    20251126,
-    1135
+    20251215,
+    1113
    ],
-   "commit": "4582cf1e1f4e0df68572275dd8107fee422dce37",
-   "sha256": "1k2pgpi4b3b4iin19zx14c1chn5hqd7qv0akl9phwzlczgkwfv6m"
+   "commit": "262e0a55bdc486bdea03839d16fb05d975ab2750",
+   "sha256": "1m0n61shn1553wccd226q86spzrprwac38d9c9px27cxj8bcggdc"
   },
   "stable": {
    "version": [
@@ -107917,11 +108273,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20251108,
-    1323
+    20251215,
+    1157
    ],
-   "commit": "048e90ded3a2aa02a0b3535ff28cd88e3f40c1d9",
-   "sha256": "0fcv554qiv0qnnhwdnxy0dka7s2s2c60qvj4q07b0qy924i1vl54"
+   "commit": "5719f9a18c4813303df6c8102ac25fce8e4536d0",
+   "sha256": "1dzl5fiaz9cbis92avflfynq6lnb8c5iwg0w727jkz3jxxp7zgrr"
   },
   "stable": {
    "version": [
@@ -108040,16 +108396,16 @@
   "repo": "wavexx/python-x.el",
   "unstable": {
    "version": [
-    20250304,
-    1139
+    20251219,
+    1134
    ],
    "deps": [
-    "cl-lib",
+    "compat",
     "folding",
     "python"
    ],
-   "commit": "331e96403e4ad4f45607c7c555f97b0906e442a3",
-   "sha256": "0hk79p6l2yajzcfz7knhbiw5hjyz17k979f91g36iy6az4kz5yby"
+   "commit": "27aefe146c9d4ca1088843053367fbab4f61f418",
+   "sha256": "1lji3j9f52xkj2bczb1pp6gkpbw41chz058zmrb6ipckmpij6n6r"
   },
   "stable": {
    "version": [
@@ -108160,11 +108516,11 @@
   "repo": "psaris/q-mode",
   "unstable": {
    "version": [
-    20251115,
-    2320
+    20251220,
+    1731
    ],
-   "commit": "b42778533328a01d84572ccbdf96a4049ae15935",
-   "sha256": "0i9lpcc2yzhr32gxzlh26dh4ndfaarx7j7wbj7n0nkhx37kix33v"
+   "commit": "626743cb7da52e23f10290e579a31f10f68d1295",
+   "sha256": "00pg8pmmri8nhjpw2pj9qw6pgp8z8pgcmqap239sdxcjihm50gi2"
   }
  },
  {
@@ -108513,20 +108869,20 @@
   "repo": "jamescherti/quick-sdcv.el",
   "unstable": {
    "version": [
-    20250923,
-    1446
+    20251202,
+    1728
    ],
-   "commit": "376d69a914b75091ace06e5b18d777942e66312f",
-   "sha256": "1dilw0j2njq3rgnvv95ly82ayrl33vmq0dalw6crbiia4lni4asc"
+   "commit": "43385cddb1e0cad978ac007079f33a788cc5457a",
+   "sha256": "1r881b5j207376zj73z9y54r8v0hjizh0lz8wckfsz2dhyqa00ri"
   },
   "stable": {
    "version": [
     1,
     0,
-    3
+    4
    ],
-   "commit": "376d69a914b75091ace06e5b18d777942e66312f",
-   "sha256": "1dilw0j2njq3rgnvv95ly82ayrl33vmq0dalw6crbiia4lni4asc"
+   "commit": "43385cddb1e0cad978ac007079f33a788cc5457a",
+   "sha256": "1r881b5j207376zj73z9y54r8v0hjizh0lz8wckfsz2dhyqa00ri"
   }
  },
  {
@@ -108772,14 +109128,14 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20251101,
-    1518
+    20251220,
+    1436
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c2758f6c0405490aef178e256432be05686a144a",
-   "sha256": "1dlk1s6diygxw5ls92l8pm80mdf4a9c6m7p1zp4if557ym9y8n6q"
+   "commit": "577af47246e1ce9fe5c17847eefe0e9513ca7049",
+   "sha256": "10nybls7gmdfl29f7gc6cx3dddhgvrkhnv45rda58spixwijdl2l"
   }
  },
  {
@@ -108929,14 +109285,14 @@
   "url": "https://repo.or.cz/emacs-rainbow-fart.git",
   "unstable": {
    "version": [
-    20230619,
-    515
+    20251212,
+    1420
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "5e174a2b09f8326e4bd61d4d392ed32a6b45e3ab",
-   "sha256": "0k18w3qrp49ha2af8j3aap06w58m14cxg8h3zc15pcnwiywvrg5s"
+   "commit": "3fe606cc2fa7cb6713e5e65e0adb7cd7a5ec4ea7",
+   "sha256": "0bpf12xfgzighvamxjyy0vpq13bicby0zv9h7xfa3j2vzbwb04qx"
   }
  },
  {
@@ -109302,21 +109658,6 @@
    "sha256": "0skjg3l3ss8nlrpnpjjflmf7wjib4jfarkmx4438nc6vm6553fmn"
   }
  },
- {
-  "ename": "rcirc-alert",
-  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
-  "sha256": "03ysdgfki2yn4cn85kmxrhrrlrzjd9s26p93zh46llghgwa12qrd",
-  "fetcher": "github",
-  "repo": "csantosb/rcirc-alert",
-  "unstable": {
-   "version": [
-    20141127,
-    1047
-   ],
-   "commit": "0adf8ff9c47023fec578f678424be62b0f49057f",
-   "sha256": "0xdyrp0zs2v2glpfwlajmj97wygwi0y492zbp6rp3caa5bj3j4z2"
-  }
- },
  {
   "ename": "rcirc-alertify",
   "commit": "d1559b0e19e571c83c25ac7104e269ebc42d8f14",
@@ -109530,20 +109871,20 @@
   "repo": "xenodium/ready-player",
   "unstable": {
    "version": [
-    20251106,
-    732
+    20251205,
+    1320
    ],
-   "commit": "94b181041b4e053fd5aee2c987b754e7a01aff2d",
-   "sha256": "0gn5qqln54v8avwadr6jmifwahygls44c0zvynlslimndnlbk2zv"
+   "commit": "f1a422c855748d0af0c61964f8a92ad81c445470",
+   "sha256": "19l72avwy7q8vc2im0q9i5f0hhhqf397xyf1dnz2lmd6rvy90kay"
   },
   "stable": {
    "version": [
     0,
-    32,
-    3
+    33,
+    1
    ],
-   "commit": "94b181041b4e053fd5aee2c987b754e7a01aff2d",
-   "sha256": "0gn5qqln54v8avwadr6jmifwahygls44c0zvynlslimndnlbk2zv"
+   "commit": "f1a422c855748d0af0c61964f8a92ad81c445470",
+   "sha256": "19l72avwy7q8vc2im0q9i5f0hhhqf397xyf1dnz2lmd6rvy90kay"
   }
  },
  {
@@ -109569,6 +109910,21 @@
    "sha256": "1ka5q2q18hgh7wl5yn04489121bq4nx369rz8nb7dr5l14cas0xm"
   }
  },
+ {
+  "ename": "real-mono-themes",
+  "commit": "72db2edec9ffe905abeba0cb5c6b3300a5f279a1",
+  "sha256": "00dfab0xwsqa5qadclrsjj7jzbndj0v9m7isnsazhzxyklyxgxxa",
+  "fetcher": "github",
+  "repo": "NestorLiao/real-mono-theme",
+  "unstable": {
+   "version": [
+    20251126,
+    803
+   ],
+   "commit": "45d68036bce5c3d95fcfdb4f02fca5fddb70e3db",
+   "sha256": "0cfi37rlb7qvvg6kkhyng78lqkwi19838pk4q7s7yhjxbm0y2vpa"
+  }
+ },
  {
   "ename": "realgud",
   "commit": "fd34d2accd92d1473b743e2eee1309d329209cd0",
@@ -110053,11 +110409,11 @@
   "repo": "ideasman42/emacs-recomplete",
   "unstable": {
    "version": [
-    20251126,
-    518
+    20251214,
+    1150
    ],
-   "commit": "5ee6942e8f900e2709454f8f0c44ea615c92a435",
-   "sha256": "0bipfd2z4qvq3hbg0qjb19jzynmja6paqsjm2b7hvk5jnbmybdlf"
+   "commit": "be53d7b0c5734c90e45252ba24d5913ee178a925",
+   "sha256": "03qf3wmz64598k7b7fj3pqdkw6jcf1dapagibdbshikvfa95zcyc"
   }
  },
  {
@@ -111203,14 +111559,14 @@
   "repo": "emacsorphanage/restclient",
   "unstable": {
    "version": [
-    20251021,
-    1041
+    20251209,
+    2022
    ],
    "deps": [
     "compat"
    ],
-   "commit": "426507f8f7029347fbbc78ce3b963df718abc3ce",
-   "sha256": "0kgww5wczff2pfl60mh8xld3z6gw88knfw40kqsx1qzy82zzdxgp"
+   "commit": "1800a4e367c250051617d0b8c16a7cbd7f47da69",
+   "sha256": "02yphcli11j0p6144rwh7l5whx4ahxm3y15nz0b7r3y04fm25w6g"
   }
  },
  {
@@ -111516,11 +111872,11 @@
   "repo": "ideasman42/emacs-revert-buffer-all",
   "unstable": {
    "version": [
-    20250913,
-    2251
+    20251214,
+    1120
    ],
-   "commit": "8bcd18498cae5a61e832bc0f2be997198456d6f1",
-   "sha256": "1g5rrgbjf6hb0v057d90lb4093x2vj0fdb3h3m0cdfv8sv86q7xk"
+   "commit": "e00fc97fe469265b31a9790f40f1e8b749380b01",
+   "sha256": "0jlfka4b8pi85cpvdmgaxxc8mqml505j3yi252hfkwl5hjilgmq6"
   }
  },
  {
@@ -112401,10 +112757,10 @@
  },
  {
   "ename": "roseline-theme",
-  "commit": "5b4f894550eaf41d04bb2884f34d8da2901e90d2",
-  "sha256": "001zqxqcyzd6hnn145w4d6b1parvjpypggpgj2lq9b2sp0c7cjpd",
+  "commit": "ed003ab9ae6be92e4a606a99ec05bf925e1b9a83",
+  "sha256": "0vqcxmw8rkmhspa26firi87bjn0jmvz9nwzjjg7q0xrsqwhqk972",
   "fetcher": "github",
-  "repo": "madara123pain/unique-emacs-theme-pack",
+  "repo": "Umer-Arif/unique-emacs-theme-pack",
   "unstable": {
    "version": [
     20250305,
@@ -112444,6 +112800,21 @@
    "sha256": "1m19hjgh9s21qknb1278pf6gw77a747siy04qdznj4519j12wjjg"
   }
  },
+ {
+  "ename": "royal-hemlock-theme",
+  "commit": "f9f084a48fb6d8e78b486366c4c5b060ef71e8d4",
+  "sha256": "19xpvji1kgv1h89n5ksar4d42bpsjnc2i034q22cnxg6mcl4r3dj",
+  "fetcher": "github",
+  "repo": "vs-123/royal-hemlock-theme",
+  "unstable": {
+   "version": [
+    20251222,
+    933
+   ],
+   "commit": "e31295dc931b13004548b5e6acec2d13511115b9",
+   "sha256": "1h0ygwv8q9s5mjcfzj20i6rzhlrvnb6ba4h9jd5wacrbgj71grrl"
+  }
+ },
  {
   "ename": "rpm-spec-mode",
   "commit": "08bb83cba3a1ce2e2c13ea1ba408aa147e31abb4",
@@ -113055,11 +113426,11 @@
   "repo": "ideasman42/emacs-run-stuff",
   "unstable": {
    "version": [
-    20250923,
-    2315
+    20251209,
+    1448
    ],
-   "commit": "fea43ee2ac733607c120eb04fd798fa803555c4e",
-   "sha256": "0nmpyax69yw63a5rgwfvfap2a9z2yp6bmimss7j3c0lqwmxkswsw"
+   "commit": "0873d04a8b18785bb8b1c9e49ac1ee6cea660d73",
+   "sha256": "06d7ja9rrkfn5chlyg7xsfbq97zn8m9337apiafm3i2hpvqq63ck"
   }
  },
  {
@@ -113108,11 +113479,11 @@
   "repo": "Anoncheg/emacs-russian-calendar",
   "unstable": {
    "version": [
-    20251026,
-    1548
+    20251201,
+    1323
    ],
-   "commit": "95c7d95476f793f11033923b3e2c1b0c98d10f8b",
-   "sha256": "0h3iz6gzhp46yfrsdcqmfwdwlcfvgwrdsa17lz8bm53bphywha4q"
+   "commit": "4b250e6aeb37470a030ebddf92f9a65184f67f03",
+   "sha256": "0xcksm64fqg9bmkjp9h83rrvjnycbcyi1nqa6sk55zpyjq3gj7sb"
   },
   "stable": {
    "version": [
@@ -114281,11 +114652,11 @@
   "repo": "ideasman42/emacs-scroll-on-drag",
   "unstable": {
    "version": [
-    20250913,
-    2251
+    20251215,
+    1143
    ],
-   "commit": "2df06478dc0aee0d4c5f7f4dac340e66cef34d10",
-   "sha256": "0mxcga0dbcb8q6bqqd62vp3pxyawm60zk1z7g2dl4rbbsg63m9hy"
+   "commit": "86f335ff594aed225423d581bbe5690534c1dd12",
+   "sha256": "1lvksi2yivizqw833glic4sipyc1mm5is24i6z4l91i326krr6y2"
   }
  },
  {
@@ -114296,11 +114667,11 @@
   "repo": "ideasman42/emacs-scroll-on-jump",
   "unstable": {
    "version": [
-    20251126,
-    514
+    20251213,
+    1140
    ],
-   "commit": "ffb6fbfda84a80ce1f42bf2b2259e1e663e1d582",
-   "sha256": "00q1mcc0fdj5vhra2kzs9l6z7nx0ml2rggh4n10mw7ksd74bs75j"
+   "commit": "4dd1cd66f36072e2a124afc5d32286f2db39a4a3",
+   "sha256": "1y43ward556r55rpw80d8fspcwb65p72cc27xl53piy6rsjgcggk"
   }
  },
  {
@@ -114741,14 +115112,11 @@
   "repo": "captainflasmr/selected-window-accent-mode",
   "unstable": {
    "version": [
-    20250423,
-    700
-   ],
-   "deps": [
-    "transient"
+    20251205,
+    1215
    ],
-   "commit": "44e43b9706bf0cc09f54f36859b060df53ae5278",
-   "sha256": "07s5flk5501nwrr77q4d7k7dcwwb5mvapwfphv8ikkhba5yk0d7j"
+   "commit": "cfdcf242e2967c131ac01da6565d70a367e10320",
+   "sha256": "1bkic3qasw8ps45qbj12qyzw7hi97vy2hci9cgqaw6qkyhjv4r6v"
   },
   "stable": {
    "version": [
@@ -114874,14 +115242,14 @@
   "repo": "jerryxgh/semantic-thrift",
   "unstable": {
    "version": [
-    20240415,
-    1206
+    20251221,
+    1454
    ],
    "deps": [
     "thrift"
    ],
-   "commit": "a2ff23acc72f7955a485e08e2819d4892d5e6dca",
-   "sha256": "0d5qb2s6hcsn6937p3fj4kayyyfn5i9fms117gh5x1iirkis9cg8"
+   "commit": "102f1bfa25347bf41a393e28102e94b58e7d50f6",
+   "sha256": "0a1pscknj78ki87krmzkcsv01zs43zg3g7fgk95gvn9va56l6xln"
   }
  },
  {
@@ -114926,15 +115294,15 @@
   "repo": "emacsmirror/semi",
   "unstable": {
    "version": [
-    20251025,
-    2336
+    20251207,
+    1834
    ],
    "deps": [
     "apel",
     "flim"
    ],
-   "commit": "21f790d89f0c60d8bc7ae4eabd3091472a0c2931",
-   "sha256": "0lhmmhami4pmk1znxms1aa545y85js95s88l0qmk8cnl650nymz9"
+   "commit": "9904bd849a6243646f4db65d623f2b38b05d79bd",
+   "sha256": "067c8nha3hnlsabw6vq6qh5z4cgdpwp9p847g3sy2fg3rhdfgw9j"
   }
  },
  {
@@ -115125,11 +115493,11 @@
   "repo": "brannala/sequed",
   "unstable": {
    "version": [
-    20220115,
-    743
+    20251219,
+    1858
    ],
-   "commit": "c886981c46d199e1522f18c3fc15198ab8c9a02f",
-   "sha256": "1illfhlz5r6r9b0dx0mn8zfi7hklcl34za10mnpz63bs2c13vrbq"
+   "commit": "d8b76c47db7de52118ab9217dac7d3308d4df9cc",
+   "sha256": "0hgh93qyb5wg4xjx6kdj75171hf1mz0la2b684x0f87vvzzz8ij5"
   }
  },
  {
@@ -115718,20 +116086,20 @@
   "repo": "xenodium/shell-maker",
   "unstable": {
    "version": [
-    20251112,
-    1702
+    20251211,
+    958
    ],
-   "commit": "a83134afe5404b4c82e871389ab4ab0a01104d53",
-   "sha256": "0jqjqvylkd2hixpi8c9w9z207nff77h6q2p15q8fsfgff9b32ag4"
+   "commit": "63f178f925b535668eb68257016a01dca9d1cf30",
+   "sha256": "13hw8qx8mxd89q7my18xbpg6v4nn2zbdffypv9vqy66sc5vz4fwj"
   },
   "stable": {
    "version": [
     0,
     84,
-    1
+    4
    ],
-   "commit": "3d2b6d911792d4428da5bc4033cd479ba4e10b46",
-   "sha256": "1g0lwv2g5b0cjqsr61jaw902j93wi61qznwl6yybs4hgjj3vjzgg"
+   "commit": "63f178f925b535668eb68257016a01dca9d1cf30",
+   "sha256": "13hw8qx8mxd89q7my18xbpg6v4nn2zbdffypv9vqy66sc5vz4fwj"
   }
  },
  {
@@ -116051,11 +116419,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20250806,
-    224
+    20251201,
+    711
    ],
-   "commit": "7945f3bbd52288e671bfb4d0bee30d908ae0289b",
-   "sha256": "1mwjis4ds60c06lfjz8nfnz3nmdmhkr2yzrjph4v49cp98rwc6rx"
+   "commit": "50975789096b096af24d13c10b52bc2b6cbd3074",
+   "sha256": "1i3xizrvfhxg01k5iy3x3a100w0mfx48nz9sb86w25jp4jkzwvxa"
   }
  },
  {
@@ -116520,11 +116888,11 @@
   "repo": "ideasman42/emacs-sidecar-locals",
   "unstable": {
    "version": [
-    20251126,
-    347
+    20251209,
+    1502
    ],
-   "commit": "33c52d010227613d3c730fbbb89806d05688ac23",
-   "sha256": "0b5pbjvy8zdpg4kv8jri2s3zi5j8xa6cb0z4fag31n1c4vrf55gz"
+   "commit": "0a370c10b07782c891bda2f9c65d5661050281fd",
+   "sha256": "0dn6w513fxz6m26k0cqik3d3aaqq3ja3fq125idcb5isiv47j68z"
   }
  },
  {
@@ -116597,16 +116965,16 @@
   "repo": "emacs-sideline/sideline-eglot",
   "unstable": {
    "version": [
-    20250210,
-    2010
+    20251214,
+    646
    ],
    "deps": [
     "eglot",
     "ht",
     "sideline"
    ],
-   "commit": "bc6e30805c4b5dcd8d1b0cefe2d9367f1739dbaa",
-   "sha256": "04l343agbs9q3bh9d1vryyjbfd8ip59390lm16w81dkn31hx0qh0"
+   "commit": "1ca026df95ab463581c52f2eb516d788402bf734",
+   "sha256": "1vlhf01sbvx7z55fhbyvzh138ssi00xmn9336xwsqdz75ckagg35"
   },
   "stable": {
    "version": [
@@ -117187,11 +117555,11 @@
   "repo": "laishulu/emacs-smart-input-source",
   "unstable": {
    "version": [
-    20250426,
-    1916
+    20251208,
+    853
    ],
-   "commit": "a438a90209289fd12156285c06ce98e13e2f5834",
-   "sha256": "1mwc510kf2s91cm11w0qvk9k2r6l0sv5v0cxax18ji6hgdzq3lwk"
+   "commit": "515e1dbe0180f33c292660b4b70d02d47153be5b",
+   "sha256": "1gd9zribaif3kdaja2csbhc1a05vh6bjxqfm4qlk4bvw88ldqv0b"
   }
  },
  {
@@ -117472,8 +117840,8 @@
   "repo": "emacs-slack/emacs-slack",
   "unstable": {
    "version": [
-    20251120,
-    2352
+    20251216,
+    2218
    ],
    "deps": [
     "alert",
@@ -117485,8 +117853,8 @@
     "ts",
     "websocket"
    ],
-   "commit": "f4bae8aa3ef954c0270a1d1ee534696c146cc3d8",
-   "sha256": "1khwrlms953y219fp62gi4l9bj0yv74bwjcxhdgby06f6hp14gsz"
+   "commit": "8a649a4ad9558c7dc1c5773871c1de9107b475f3",
+   "sha256": "1ki2379ga41dxspagvq94sbpds9krp74bba6w2rgva2bfcghzdb9"
   }
  },
  {
@@ -117544,25 +117912,25 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20251122,
-    1352
+    20251220,
+    0
    ],
    "deps": [
     "macrostep"
    ],
-   "commit": "0f0b0835b4229b3ced8af7ad4fa7561500578864",
-   "sha256": "1dys91d5fszpdpghnixdb4zpqfljq3izzswb0zicbc5gcxli1jwb"
+   "commit": "9b59a6dcf1c1210463b5a68ff3db21f8af62233d",
+   "sha256": "0cg71pd33iac88rf62ysif6gz7h90n8v07541hiwhhhspwkginjw"
   },
   "stable": {
    "version": [
     2,
-    31
+    32
    ],
    "deps": [
     "macrostep"
    ],
-   "commit": "a71e133aa7d3c132bb3a00cedaeee3f76b5f17ab",
-   "sha256": "0rqjw2c5hzmrmvbf37l6fdx6pria6d360nvqka47qc74s4pw1hyi"
+   "commit": "2fd4c2f08bf335872b8fff046f25b05179fb8571",
+   "sha256": "1qqjda4vyrgk2sigjnr6f2148sazmb3qi52ixqa5qbszcydpbwyg"
   }
  },
  {
@@ -117722,8 +118090,8 @@
   "repo": "agnes-li/slothbar",
   "unstable": {
    "version": [
-    20250707,
-    137
+    20251124,
+    353
    ],
    "deps": [
     "all-the-icons",
@@ -117738,8 +118106,8 @@
     "volume",
     "xelb"
    ],
-   "commit": "f8066074a93dd6e2be54c4a5e503df9f78178a3e",
-   "sha256": "07ygh76mjmxpsqbska9r4yg0yhjhf82n89qkg7w5yk0ficyap4nl"
+   "commit": "52010da65a4688b2b2f16427f81dfeedf4443077",
+   "sha256": "0g31a46j3d782sbppmv5yrbzxch8fc4wjp3g1dp7x8v2ggm9mn9x"
   },
   "stable": {
    "version": [
@@ -117861,11 +118229,11 @@
   "repo": "joaotavora/sly",
   "unstable": {
    "version": [
-    20251125,
-    31
+    20251212,
+    0
    ],
-   "commit": "6a303bae74537f9955fe08e0e28d6da2b2b4ee4e",
-   "sha256": "0nlrjhbv91w7hl5s7zz3lqh6c4w90wnwkgwhnfkhzr5jfiwpl9lr"
+   "commit": "b01993cf1d6626d541998a77dd802483c9687789",
+   "sha256": "0hjskkxcg8g05al3xhsgpdzixya1ihdygmpb351z3qxbl93bj2xv"
   },
   "stable": {
    "version": [
@@ -118853,16 +119221,16 @@
   "repo": "danielfm/smudge",
   "unstable": {
    "version": [
-    20250806,
-    1826
+    20251222,
+    1613
    ],
    "deps": [
     "oauth2",
     "request",
     "simple-httpd"
    ],
-   "commit": "422e2b78e7d56ab77815c38d01d2f22ea2472965",
-   "sha256": "16ihsjcbms3k0pdwc1f3gpx4d92l3na2g0d2j10slw8j8pd9435c"
+   "commit": "3a0657580feab7dd4dd4ed0ddc84edc12e410a93",
+   "sha256": "12shi4lrr7ay21mh5nyfi1ix7ziahzsaraylmplzg6fh1gm9n3bw"
   }
  },
  {
@@ -119270,10 +119638,10 @@
  },
  {
   "ename": "solarized-gruvbox-theme",
-  "commit": "5b4f894550eaf41d04bb2884f34d8da2901e90d2",
-  "sha256": "1955iaf25kszra63mnw3wf6dcky9ziza1yqpq7p0ngmmfyyl8lvq",
+  "commit": "ed003ab9ae6be92e4a606a99ec05bf925e1b9a83",
+  "sha256": "1a03pbfsay4nsy2sfw7sjj6vq3z231s4x19f3n5wx51fxw1h8lpl",
   "fetcher": "github",
-  "repo": "madara123pain/unique-emacs-theme-pack",
+  "repo": "Umer-Arif/unique-emacs-theme-pack",
   "unstable": {
    "version": [
     20250305,
@@ -119937,11 +120305,11 @@
   "repo": "nashamri/spacemacs-theme",
   "unstable": {
    "version": [
-    20251015,
-    1823
+    20251221,
+    1656
    ],
-   "commit": "f4757d701aa64bc3e1a5963c8a4f52cfd135cfed",
-   "sha256": "0mwnl3yl8209b7cghklk7j9cilviqhzk213csl84871z8rr1irc8"
+   "commit": "5635d6bbc76e6f06b99fa5dac6e6fd6675459ca6",
+   "sha256": "0mbz0j605hw82a13ky2shqr2va0ddzrvzdpp4lbgpfiinm5f8a6m"
   },
   "stable": {
    "version": [
@@ -120027,6 +120395,30 @@
    "sha256": "1gmmmkzxxlpz2ml6qk24vndlrbyl55r5cba76jn342zrxvb357ny"
   }
  },
+ {
+  "ename": "sparkweather",
+  "commit": "790f760365c9162dd15c861cacc1eff524ce45cb",
+  "sha256": "0j8z5lyiyyc2ap8b808zi5kh5jz24qic2d1ir664nffl0fk03yi5",
+  "fetcher": "github",
+  "repo": "aglet/sparkweather",
+  "unstable": {
+   "version": [
+    20251218,
+    1343
+   ],
+   "commit": "88af2ea78f7a6d6c48fb24a298de24a36d88c94f",
+   "sha256": "0l4p9gkzfk10wj10qsvj22wz0rphsvjmqyvb7jp4brc3s8pzbwg0"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    2
+   ],
+   "commit": "99b096e4c4c4181d45d8fb77faf8698249287ac8",
+   "sha256": "0cs4k1rwwzwv8si5bf6k45wybgqvgflq4ihdr3f1pqw26djwbrwv"
+  }
+ },
  {
   "ename": "sparql-mode",
   "commit": "c3d729130a41903bb01465d0f01c34fbc508b56e",
@@ -120080,11 +120472,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20251129,
-    59
+    20251204,
+    102
    ],
-   "commit": "7fd1c3143cc2393a8fda0c351a5edbd47a599b2e",
-   "sha256": "0f2149gj8gzbr5zlll8nfgsqhhglykr2y2zdvck38p9rvg5hlw26"
+   "commit": "ceda651cb18106404d7d8abfe10f2aa149ed19be",
+   "sha256": "0nfqwl2q5sbzv6xvkv4acifrif058ih3ssrpif9nvjzy4s2y4r6h"
   }
  },
  {
@@ -120145,26 +120537,25 @@
   "repo": "dakra/speed-type",
   "unstable": {
    "version": [
-    20251126,
-    1925
+    20251221,
+    2156
    ],
    "deps": [
     "compat"
    ],
-   "commit": "1ddeb0b8c63cc0ab267ac6a1e3010c053c1fa5f0",
-   "sha256": "0s36b95wpfkfghdvwda4xhsdc4akc3l99qzif83lx0lmvipahnd7"
+   "commit": "f6a42cbd356250e7a257662e3f43c00d1fa8fed9",
+   "sha256": "0bnn4a0fpjh94xykifqy2j82rgapvmlvs0vllq0xcskjbvibmdc8"
   },
   "stable": {
    "version": [
     1,
-    4
+    5
    ],
    "deps": [
-    "compat",
-    "dash"
+    "compat"
    ],
-   "commit": "d38e1cee6f6760ee0e624e2f8146dea85850f4f3",
-   "sha256": "1rw3lgm65jxcs7vbj0055ays4wv23mk2kj3xivnqmhnm030vk868"
+   "commit": "f6a42cbd356250e7a257662e3f43c00d1fa8fed9",
+   "sha256": "0bnn4a0fpjh94xykifqy2j82rgapvmlvs0vllq0xcskjbvibmdc8"
   }
  },
  {
@@ -120324,10 +120715,10 @@
  },
  {
   "ename": "spider-man-theme",
-  "commit": "5b4f894550eaf41d04bb2884f34d8da2901e90d2",
-  "sha256": "0wd8c7frakblg3bbj6nz7xgivnirhz2hyngrxgw56m5rax03jjsv",
+  "commit": "ed003ab9ae6be92e4a606a99ec05bf925e1b9a83",
+  "sha256": "1mmbf0kwm35rjgn74i63gkqfz9qy6lkx2hfzm3nc8dimksm9r0xk",
   "fetcher": "github",
-  "repo": "madara123pain/unique-emacs-theme-pack",
+  "repo": "Umer-Arif/unique-emacs-theme-pack",
   "unstable": {
    "version": [
     20250305,
@@ -120874,11 +121265,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20251031,
-    411
+    20251208,
+    51
    ],
-   "commit": "645433927961dcd911320ef01d9f57e2068d63af",
-   "sha256": "12cahv09b0idf9v6jrx6bqzwmbx7j95nc3fci3ykwj7j3asf8z3m"
+   "commit": "fbba26c984217f874bd1568bc988fb70bfebd312",
+   "sha256": "11m01bwc77zw37yrz7imhra1i0sazp8bjhxys4zvg8i33gsyhnlc"
   },
   "stable": {
    "version": [
@@ -121192,11 +121583,11 @@
   "repo": "SFTtech/starlit-emacs",
   "unstable": {
    "version": [
-    20241130,
-    2124
+    20251221,
+    2342
    ],
-   "commit": "5427867db973d91bccb35a75f819591610a81024",
-   "sha256": "178q0j2g6ql3ng0gfgdp5nn546a49aw0yc0440sga6mf1az65nkk"
+   "commit": "fe825da76006ba92ed5752f3d573c49014ab8107",
+   "sha256": "0ia15x557aw64aqp5acjfbhlzz7lg13h26k93kq8br4m67nxqrr5"
   }
  },
  {
@@ -121748,6 +122139,21 @@
    "sha256": "0k80f1xqwcyaqjcwry54d61in6j8h81kysx6h2z956jj170gxpd2"
   }
  },
+ {
+  "ename": "structurizr",
+  "commit": "86528fe9acbadf6b826c01700941e3cf66361faf",
+  "sha256": "04da8and8c2zkr48akhbw728wgb2j931chpp9i8mwxfqwdyqk42h",
+  "fetcher": "github",
+  "repo": "papadakis-k/structurizr.el",
+  "unstable": {
+   "version": [
+    20251124,
+    1900
+   ],
+   "commit": "8ecf03c0cd911d72cae049bb01cf9142d6be02d8",
+   "sha256": "189isf37wwigz3l4d05k6wak2xjh1zvyhcnwv22h0ip5876216il"
+  }
+ },
  {
   "ename": "stumpwm-mode",
   "commit": "270e13913999312a4e8ae16cfb0bb8aad0068043",
@@ -122111,32 +122517,30 @@
   "repo": "kiyoka/Sumibi",
   "unstable": {
    "version": [
-    20251123,
-    324
+    20251206,
+    718
    ],
    "deps": [
     "deferred",
-    "mozc",
     "popup",
     "unicode-escape"
    ],
-   "commit": "b360b7ad9b6cc9b935cdc5a73ddb40e5b3aae7dc",
-   "sha256": "11v2s2jbfzc8q7b7ky9543b732qpccrbvg10k1n9i1j410kq1zlb"
+   "commit": "47ecde2e815e4540bbb110bee1c0d5c50569f6f8",
+   "sha256": "0h61h6975as0zbj1953vdi1sdd40hn2s81wwdmkpl8lyyvyhij60"
   },
   "stable": {
    "version": [
     4,
-    1,
+    2,
     0
    ],
    "deps": [
     "deferred",
-    "mozc",
     "popup",
     "unicode-escape"
    ],
-   "commit": "b360b7ad9b6cc9b935cdc5a73ddb40e5b3aae7dc",
-   "sha256": "11v2s2jbfzc8q7b7ky9543b732qpccrbvg10k1n9i1j410kq1zlb"
+   "commit": "47ecde2e815e4540bbb110bee1c0d5c50569f6f8",
+   "sha256": "0h61h6975as0zbj1953vdi1sdd40hn2s81wwdmkpl8lyyvyhij60"
   }
  },
  {
@@ -123562,11 +123966,11 @@
   "repo": "mkleehammer/tab-jump-out",
   "unstable": {
    "version": [
-    20240210,
-    418
+    20251215,
+    247
    ],
-   "commit": "ff4d9b679566e4cab9bebc59123f681fb35f6cbf",
-   "sha256": "09vbdzi1kgd1z92fkhi6g1wisj1r0mvr30l2sq6a0kswc3f99yrf"
+   "commit": "6287177b67cec1dc5c938841ce8f97c86f48ef5e",
+   "sha256": "0c3kcmqipvfnrdnrl65mzkjf5qfa5ybl9byln1vslq52gcd9pc25"
   }
  },
  {
@@ -124072,11 +124476,11 @@
   "repo": "pierre-rouleau/tab-based-indent",
   "unstable": {
    "version": [
-    20251125,
-    1304
+    20251201,
+    2003
    ],
-   "commit": "5e83d2ff760c79363f5bc3045fdfe59038f9eb32",
-   "sha256": "065f40jq9akvlspb3w0lcc65zrz5l9ff4rh26maywid5jd3pfwjn"
+   "commit": "473e3bd7e13f7d5868688e3dc274b96e705c279f",
+   "sha256": "1yqcm44qji9lqrby596p54aik5mpvrzqqgsrxmmjcixl5hf085s8"
   }
  },
  {
@@ -124128,11 +124532,11 @@
   "repo": "kanchoku/tc",
   "unstable": {
    "version": [
-    20251019,
-    735
+    20251202,
+    751
    ],
-   "commit": "f7d81efa7a2a481e58d8fc0a404473654f7a96a1",
-   "sha256": "1d814m1llwpq5khvvcnqn9b4fn7f5cg9ahqmfs1m3rdfrdk5cm67"
+   "commit": "4b7ed91922f3af55c56a986f6776cad153762254",
+   "sha256": "1kczirhq05v9cl6cfksfp2zk4x7cbpd90bz32f8nmx9m16va3bk2"
   }
  },
  {
@@ -124345,25 +124749,25 @@
   "repo": "minad/tempel",
   "unstable": {
    "version": [
-    20251125,
-    1751
+    20251130,
+    847
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f89a57ac413892c03a46f36e62b219434ba6f850",
-   "sha256": "0xc6llzhixh8b5x6n94isqbrq94dzz61a9vrl1wn4lhxqjzbf5ji"
+   "commit": "506a8d570c145f4df63a18921e34bac6bef3ebe0",
+   "sha256": "1d4flcfnszvl2nyxqav3ha42lx5mhj93f8r4l0gc4n3ir8x5y9f5"
   },
   "stable": {
    "version": [
     1,
-    8
+    9
    ],
    "deps": [
     "compat"
    ],
-   "commit": "56b6e6e3e95054876cfb96b1f3a460824baec8c6",
-   "sha256": "02772vhw5pr60fs879cg82l3g7xn4lxy6frhknk8d5ah80pwzfca"
+   "commit": "506a8d570c145f4df63a18921e34bac6bef3ebe0",
+   "sha256": "1d4flcfnszvl2nyxqav3ha42lx5mhj93f8r4l0gc4n3ir8x5y9f5"
   }
  },
  {
@@ -124826,20 +125230,19 @@
   "repo": "milanglacier/termint.el",
   "unstable": {
    "version": [
-    20251004,
-    424
+    20251216,
+    434
    ],
-   "commit": "7f908bfe9bbaeb624b44285bebff6b52e0ccebcc",
-   "sha256": "0lq0rn2rzz50znrk0fr36f1b2isz1shygc5xfgi30gxrbxh3a85w"
+   "commit": "d70d34745499d30490c7b31d014cb544ce086533",
+   "sha256": "04rq4a8jwacz05bh3qnpin7mmvlyy43wdh1vxq5yzpcazdd0skhj"
   },
   "stable": {
    "version": [
     0,
-    1,
-    1
+    2
    ],
-   "commit": "7d265907a960f7e0fab84a107185228860351f54",
-   "sha256": "1q8c1w7c332cfi8frk2vib8v63sl349nzdj4iay1a9gxhkdgxpbl"
+   "commit": "b69db24ddbcd4b5973b3ae8e7f8b3c12dd0546b3",
+   "sha256": "1d98n5jqfiilp7pz9fkqd6vy7lx4i1xdgps7f90ach3grv2dwm49"
   }
  },
  {
@@ -125617,21 +126020,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20251124,
-    952
+    20251214,
+    2308
    ],
-   "commit": "d08a6910d620c8560d2a9af574937d11bfb92388",
-   "sha256": "1qcpnxm1g6s5bl9bg1zr1l281s699whak8ii4mxv9rqxmq5yiccw"
+   "commit": "a7aff05c9260c8a68d635d5f5f6583c8f73cfd7f",
+   "sha256": "171i8wsd9my6bicfs1ycsxv51nkvxafd6n34h8ldb5w4nnyga9kf"
   },
   "stable": {
    "version": [
     2025,
-    11,
-    24,
+    12,
+    15,
     0
    ],
-   "commit": "d08a6910d620c8560d2a9af574937d11bfb92388",
-   "sha256": "1qcpnxm1g6s5bl9bg1zr1l281s699whak8ii4mxv9rqxmq5yiccw"
+   "commit": "a7aff05c9260c8a68d635d5f5f6583c8f73cfd7f",
+   "sha256": "171i8wsd9my6bicfs1ycsxv51nkvxafd6n34h8ldb5w4nnyga9kf"
   }
  },
  {
@@ -125681,15 +126084,28 @@
   "repo": "polhuang/ticktick.el",
   "unstable": {
    "version": [
-    20251119,
-    45
+    20251205,
+    1345
    ],
    "deps": [
     "request",
     "simple-httpd"
    ],
-   "commit": "860de3af35da55f0e0866b4589dbf1fa877501f0",
-   "sha256": "0kydlf0324a4mlfbhp8i2sc4sh4ji1ankvwqkdmy4dpj6v2zss65"
+   "commit": "83692995ff14cf61b97ec7f68693c214c56b566b",
+   "sha256": "1jqqj7km1dbq0kncjddbcyzkmzfs3fbi270vfxd4i73fxxwdq1c5"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    1
+   ],
+   "deps": [
+    "request",
+    "simple-httpd"
+   ],
+   "commit": "83692995ff14cf61b97ec7f68693c214c56b566b",
+   "sha256": "1jqqj7km1dbq0kncjddbcyzkmzfs3fbi270vfxd4i73fxxwdq1c5"
   }
  },
  {
@@ -125924,11 +126340,11 @@
   "repo": "karthink/timeout",
   "unstable": {
    "version": [
-    20250911,
-    2339
+    20251210,
+    758
    ],
-   "commit": "6d31046c5b1817271a52ab810e5bc635fe7ab3b4",
-   "sha256": "16hzgdm5pq5qwg7w64w1q8kkwv1r9967bpcashcnm7pcwgk7bavk"
+   "commit": "a5e661de4d3c1d5ac25c449011fe99059fc55920",
+   "sha256": "1lp57mfsvngx20sxvq0v0hmxqy705glya93yffk5q4r5vn946dx8"
   },
   "stable": {
    "version": [
@@ -127307,16 +127723,16 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20251120,
-    1950
+    20251215,
+    2209
    ],
    "deps": [
     "compat",
     "cond-let",
     "seq"
    ],
-   "commit": "453376f2f1a0beab45da06c84a9e57692afc0607",
-   "sha256": "1d50y6ymz34h913zhq4sx9x6l6a5qr43p5sndlkgw8h35555y3i4"
+   "commit": "066b985b19afbcc8f2f344cebb8d2f4c626b1bdc",
+   "sha256": "09kd615qs5zwkhz45ivi00zlaxwbvy7vxswfif183kglwmq1lrp6"
   },
   "stable": {
    "version": [
@@ -127606,15 +128022,15 @@
   "repo": "tarsius/tray",
   "unstable": {
    "version": [
-    20251111,
-    1731
+    20251130,
+    2326
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "1e35ea126c486ff0b64ac2aa025ed13ac8f2e754",
-   "sha256": "0hav2nwsrka0wgbjsm288h71sjsra3cvhdy07hqb2xb19zcp8vvz"
+   "commit": "e9133190502b5923859f590abf6e18e198b878ef",
+   "sha256": "1raiwnkxh245ia074sdmp2svfdl0ih3qy6635z6hmfd1a4iic0f5"
   },
   "stable": {
    "version": [
@@ -127785,26 +128201,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20251123,
-    909
+    20251221,
+    1520
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "74a1ab3f99701459fb65db9db4b528834fce8f45",
-   "sha256": "0s5f7grijv7p8z92g7bq8md0qd238g4z6j89xjrk4jd25rb3zv0g"
+   "commit": "b9910d9a67cd4012fb63c2797692941366a00d2b",
+   "sha256": "1qz95ycxivp8p9lxzmrxb2c41wl9filjsxb6lgzhnbhnrqxv3a2g"
   },
   "stable": {
    "version": [
     0,
     12,
-    319
+    331
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "74a1ab3f99701459fb65db9db4b528834fce8f45",
-   "sha256": "0s5f7grijv7p8z92g7bq8md0qd238g4z6j89xjrk4jd25rb3zv0g"
+   "commit": "b9910d9a67cd4012fb63c2797692941366a00d2b",
+   "sha256": "1qz95ycxivp8p9lxzmrxb2c41wl9filjsxb6lgzhnbhnrqxv3a2g"
   }
  },
  {
@@ -129424,20 +129840,19 @@
   "repo": "jdtsmith/ultra-scroll",
   "unstable": {
    "version": [
-    20251109,
-    1439
+    20251216,
+    59
    ],
-   "commit": "19fd73e0ee71558c7770d8daecdbe1793d54c9ae",
-   "sha256": "0gmjn5976ivisi9mrwdvy50387k2c25aw5pzlwb56b7z0rdbn2zi"
+   "commit": "21c568b1a26e597714ad65b40f246dd6e9f71fdd",
+   "sha256": "041jfjfck7lkf3zcbm3gkz8v0w8r3bbw0incvriskbl2iws0ap9i"
   },
   "stable": {
    "version": [
     0,
-    4,
-    2
+    5
    ],
-   "commit": "077d1e32a604fc4244edbf4ff6ec0f37c738b585",
-   "sha256": "0k1xqkxq89mz8dvzbfpks3jnrcmbd0hcz8a0hib1m3ka55hpczqz"
+   "commit": "21c568b1a26e597714ad65b40f246dd6e9f71fdd",
+   "sha256": "041jfjfck7lkf3zcbm3gkz8v0w8r3bbw0incvriskbl2iws0ap9i"
   }
  },
  {
@@ -129599,11 +130014,11 @@
   "repo": "ideasman42/emacs-undo-fu-session",
   "unstable": {
    "version": [
-    20251126,
-    1143
+    20251210,
+    2129
    ],
-   "commit": "d3067c0063d067d79061c10031b7033874d17368",
-   "sha256": "0n7hpxl90zj5r2ms5mfm751536wdpyzvk24z038mjdxkbdrin8xq"
+   "commit": "6b9ac96b6932a4ae10737caffd39a84d4e11d683",
+   "sha256": "0m5h314qbs72wiyhyd4nlwwh8m6l8y8kf8kld7s21a4wh7zcvrw8"
   }
  },
  {
@@ -129996,14 +130411,14 @@
   "repo": "tbanel/uniline",
   "unstable": {
    "version": [
-    20251123,
-    1415
+    20251213,
+    1143
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "111930d8c4965e3447deb1d0b5e027d064d81798",
-   "sha256": "0c7mn6np0szv9xlm1ki7akimpxdd2hjy1axl5gf2s7l68wnzrhvs"
+   "commit": "0002d5bd96bbbf721ac57c7ecdeaa632d477d083",
+   "sha256": "14yskfazwlxwyxv1xiwsjd68rqhvwvrwfb0clpisgqyfbdvna6p3"
   }
  },
  {
@@ -130051,6 +130466,30 @@
    "sha256": "1snbvhvx2csw1f314dbdwny8yvfq834plpkzx0vl4k3wddmr3a66"
   }
  },
+ {
+  "ename": "unison-ts-mode",
+  "commit": "be699559aa24bcabd1e46b987e75f33e26eed531",
+  "sha256": "0gr1aj9pffw566fc9awfi6i90shpmxqcggq7ailhlaqfd8ykvgli",
+  "fetcher": "github",
+  "repo": "fmguerreiro/unison-ts-mode",
+  "unstable": {
+   "version": [
+    20251209,
+    856
+   ],
+   "commit": "f8d291e8be9b2a3259d59e2d469660465a3d5deb",
+   "sha256": "184j5c3c2akqbwxk0j1aql5xyrwr14ml5ilnas65ybi80q9hnplm"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    3
+   ],
+   "commit": "f8d291e8be9b2a3259d59e2d469660465a3d5deb",
+   "sha256": "184j5c3c2akqbwxk0j1aql5xyrwr14ml5ilnas65ybi80q9hnplm"
+  }
+ },
  {
   "ename": "unisonlang-mode",
   "commit": "5811216040e25a78c8eef9f9d90176173229eb4e",
@@ -130353,25 +130792,25 @@
   "repo": "mekeor/unspecified-theme",
   "unstable": {
    "version": [
-    20240620,
-    2310
+    20251203,
+    2130
    ],
    "deps": [
     "most-faces"
    ],
-   "commit": "822f461bb04b4f8751bc2431140197a077d6c4a6",
-   "sha256": "1haa2ikg71q3irf7vsm1kbxvkn24hkmws33ci2c5lm39f81rz7f0"
+   "commit": "f403d8f304d319729466fe019a74402d526ab0ee",
+   "sha256": "0cafm2vmm8225wf6212ylbcf4c8qnc539j4fl3459jqzs9pbg0n3"
   },
   "stable": {
    "version": [
     0,
-    3
+    4
    ],
    "deps": [
     "most-faces"
    ],
-   "commit": "822f461bb04b4f8751bc2431140197a077d6c4a6",
-   "sha256": "1haa2ikg71q3irf7vsm1kbxvkn24hkmws33ci2c5lm39f81rz7f0"
+   "commit": "f403d8f304d319729466fe019a74402d526ab0ee",
+   "sha256": "0cafm2vmm8225wf6212ylbcf4c8qnc539j4fl3459jqzs9pbg0n3"
   }
  },
  {
@@ -130712,11 +131151,11 @@
   "repo": "ideasman42/emacs-utimeclock",
   "unstable": {
    "version": [
-    20251126,
-    346
+    20251215,
+    1027
    ],
-   "commit": "ae0659efff1ef369deba01019240b19b238d36a7",
-   "sha256": "1lh9bjcg3hmhg4s8xbnwwj5pdvxmdv31qxsiqyl7z7ydm0zlzjj7"
+   "commit": "f0a1bb2aa2050d3772b25216c9939160aa56be4c",
+   "sha256": "0ply422yrkn8r1vzsgnz1kxib4vvqd1v817qb4hy2cvxz2d0g612"
   }
  },
  {
@@ -131526,11 +131965,11 @@
   "repo": "federicotdn/verb",
   "unstable": {
    "version": [
-    20251026,
-    1520
+    20251216,
+    1822
    ],
-   "commit": "600a9bdf82aad7d88c93ba929a7eb94c6a7c0034",
-   "sha256": "0pkjbqpl90viprlncpg9828dwk3gj2qpqz3ag7rkm6qi1yxmb712"
+   "commit": "ec93e0b18f3b65f6f9517e4001ff1c0c643b32cd",
+   "sha256": "0jiaqqfg5maxw0y0v7vjihr6x5qvfj1x9542hqzn8gyywq0ii3qy"
   },
   "stable": {
    "version": [
@@ -131955,17 +132394,17 @@
  },
  {
   "ename": "viking-mode",
-  "commit": "35763febad20f29320d459394f810668db6c3353",
-  "sha256": "12z9807ya0gsgx7h3zdvpx7jksjjrglz3qqyz65wj71sibjfry4m",
-  "fetcher": "github",
-  "repo": "TLINDEN/viking-mode",
+  "commit": "1313ff637b89103e237dd371f4d2dee24545e055",
+  "sha256": "1xsdjg65cgl7a9yq7zll25w874xnxiw24jigk0phbwfrqakplckq",
+  "fetcher": "codeberg",
+  "repo": "scip/viking-mode",
   "unstable": {
    "version": [
-    20160705,
-    2027
+    20251218,
+    802
    ],
-   "commit": "c76aa265d13ad91d6890d242e142d05e31f0340b",
-   "sha256": "1944p3kbskzj4d9w9prbi7z59lrn087v3gphbhwjplz6mvwbl8g6"
+   "commit": "de712eb6e7bb3958055868d73fe3dca1d639016b",
+   "sha256": "0ss0k6sjdvv15wz8cj4qpqjxikwdi6iny8r23lazw7x6fcbh7zw4"
   }
  },
  {
@@ -132021,11 +132460,11 @@
   "repo": "jamescherti/vim-tab-bar.el",
   "unstable": {
    "version": [
-    20251103,
-    1435
+    20251222,
+    1240
    ],
-   "commit": "443d30204c63111190759721d87812cd13bb8a7b",
-   "sha256": "0f5354rr1h33w0hnqla4pjbrbbvwnfv1g07yq2az9mffss17xacm"
+   "commit": "ec31b75a972e4ab112fcf43faf90f312dc8b42a7",
+   "sha256": "1ckivlzpiaaxcy9w68p98gbhd8qajyi8lmkwr3wrqq6aal7x5gwn"
   },
   "stable": {
    "version": [
@@ -132493,11 +132932,11 @@
   "repo": "emacs-vs/vs-dark-theme",
   "unstable": {
    "version": [
-    20251111,
-    322
+    20251222,
+    912
    ],
-   "commit": "3618c438b8eba8f89cba760b546c3d0f69c9d167",
-   "sha256": "04550skwv41n57wgb88pjdj3vvz6k7iwc8my4ci4pln1x4vdxj21"
+   "commit": "f2ce0e490b7fd939aea3700a67247fa934209396",
+   "sha256": "1lzfj8h26q2jd1syg90idrvrpml86mklqaw29y7z2syvx09vf5dj"
   },
   "stable": {
    "version": [
@@ -132516,11 +132955,11 @@
   "repo": "emacs-vs/vs-light-theme",
   "unstable": {
    "version": [
-    20251111,
-    322
+    20251222,
+    912
    ],
-   "commit": "5df4eb5df7ed6a93c4e55bc622a7ad39424bc996",
-   "sha256": "0bjgzfb7k1wbhsxx8b9nbl8rcxvsbsb3d25nv4ssi316w6d5bjma"
+   "commit": "64bf2ddc6235a299ca84651e732df355e35c9f59",
+   "sha256": "0sbqfbp13sk1arx2hr5xslcpkg9bf04p5y5b3pqsdm6mqsckjgir"
   },
   "stable": {
    "version": [
@@ -132789,22 +133228,22 @@
   "repo": "d12frosted/vulpea",
   "unstable": {
    "version": [
-    20250207,
-    1910
+    20251220,
+    1845
    ],
    "deps": [
     "dash",
+    "emacsql",
     "org",
-    "org-roam",
     "s"
    ],
-   "commit": "15d5451cd51a88cc4241391466ad4a6d5eb61951",
-   "sha256": "1npgw0akgj2liga8ii9xxfb9gv9zfvwj8zf8saih3bpaw4bginj7"
+   "commit": "ba602ce38e3c24b47ead0fb8b915e5950c77be4b",
+   "sha256": "0y0gdgc2d4p1gb1081qbl4wl2a0m20a6db5i0mhpnjqshq7z88g5"
   },
   "stable": {
    "version": [
     0,
-    3,
+    4,
     0
    ],
    "deps": [
@@ -132813,8 +133252,8 @@
     "org-roam",
     "s"
    ],
-   "commit": "505ac5e627105b0d05504e10b7796e5499256eaf",
-   "sha256": "0bkcmisaf8rgg65kmzikplpss53m2ijw783n9s3kmbh215h63m58"
+   "commit": "15d5451cd51a88cc4241391466ad4a6d5eb61951",
+   "sha256": "1npgw0akgj2liga8ii9xxfb9gv9zfvwj8zf8saih3bpaw4bginj7"
   }
  },
  {
@@ -132904,11 +133343,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20250503,
-    2349
+    20251201,
+    129
    ],
-   "commit": "fc0f30f96a69bae4d4c92f42bceafb8ccf2a72ec",
-   "sha256": "0imb71q2kv41l8l5kqv16anm2hir447aj5ys1irzq2ygk5h7b01g"
+   "commit": "87cacb2a0e59db00b8deb3f40a2a9f8141f3217b",
+   "sha256": "1maw0dqyl5gflmvxp9n5xi870pq6m8gl1fxw06021qpjvwhkzzlv"
   }
  },
  {
@@ -133517,11 +133956,11 @@
   "repo": "fxbois/web-mode",
   "unstable": {
    "version": [
-    20250827,
-    1315
+    20251214,
+    1728
    ],
-   "commit": "1eb0abb1a9bffbb33db7bbfc6efe5b48bf416d57",
-   "sha256": "19bvi12cm8yyjp545hm9fn2n57k7b0lrvqypd3gij2p8s041cm6r"
+   "commit": "1e7694aee87722f9e51b6e39c35d175d83a1fb2c",
+   "sha256": "1b0m0lwai3qiz5mac321slxb0pbvaqi2yg89nni4869j9b2xmz3s"
   },
   "stable": {
    "version": [
@@ -134200,6 +134639,21 @@
    "sha256": "0g96zxli3jcl8f5fwk4kishgjdlvcaq1rsvj7gyfycnmq08aiszy"
   }
  },
+ {
+  "ename": "whisper",
+  "commit": "ac426e00ed9105f66a3594d6f7c3cda0dd11d53a",
+  "sha256": "1faikxdx9sxdym07mv99xsfgg3g4y79cmc8fqy2bdjywfjsl6cm8",
+  "fetcher": "github",
+  "repo": "emacselements/whisper",
+  "unstable": {
+   "version": [
+    20251219,
+    342
+   ],
+   "commit": "e956feabced9c9081779dd89ff366e25e4d64fd9",
+   "sha256": "16bhz5cyilpb8p92kvsg2c4xk2giq49hnkwybychyjpqqbjh2b3f"
+  }
+ },
  {
   "ename": "whitaker",
   "commit": "4b5d717e2eaf35ce33b26be049a39f2f75a7de72",
@@ -134488,6 +134942,36 @@
    "sha256": "0vb9br9n237m59dq76m6adad8p3vbs30y6lbs6i07369j2qaw7l7"
   }
  },
+ {
+  "ename": "wiktionary-bro",
+  "commit": "370e468ebf6ae69794e350ba608b8b282e00223b",
+  "sha256": "0f5ca7bglffj6ar64iff8pn7xdw334ylz64vw7r62x3civbgcgb1",
+  "fetcher": "github",
+  "repo": "agzam/wiktionary-bro.el",
+  "unstable": {
+   "version": [
+    20251218,
+    2021
+   ],
+   "deps": [
+    "request"
+   ],
+   "commit": "def5f3cb1486077cb090da48d77f790b858e7886",
+   "sha256": "1iijq66awixa8wr6rm44kxsgl55dggqvdgp3b41wm6j1w6vb1cic"
+  },
+  "stable": {
+   "version": [
+    1,
+    1,
+    2
+   ],
+   "deps": [
+    "request"
+   ],
+   "commit": "081449dce747524fa91a657c0972f824af1f4eb4",
+   "sha256": "105m8lbb86c48gc1jqpqimx7qvz3lfil0mxwzkrw17phv6j4nv4l"
+  }
+ },
  {
   "ename": "wildcharm-light-theme",
   "commit": "5fb70dcc30a855be2d69bdece7a32c212a148162",
@@ -137014,14 +137498,14 @@
   "repo": "AndreaCrotti/yasnippet-snippets",
   "unstable": {
    "version": [
-    20251010,
-    1018
+    20251215,
+    1231
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "182a43cb937d98847448c17466eed224d8893930",
-   "sha256": "15c4c90ckymybsj09ngnjccpvvw8kqz8h0bcp3fcxwqqhfghzqyf"
+   "commit": "606ee926df6839243098de6d71332a697518cb86",
+   "sha256": "04b88xdrwgwqq9crn2qy24a5x24iw9vpf90j8zhjz51b8xikq24z"
   },
   "stable": {
    "version": [
@@ -137222,26 +137706,26 @@
   "url": "https://git.thanosapollo.org/yeetube",
   "unstable": {
    "version": [
-    20251028,
-    1659
+    20251219,
+    2333
    ],
    "deps": [
     "compat"
    ],
-   "commit": "02bc06de12e1ff4786a15ec9aa17d6c568c8e42a",
-   "sha256": "1hnh5hwbm3g3q3mrlfa6zm7dn26l88hv5bqk244rwh8v61y8lha5"
+   "commit": "b1093c75ab1729efbfd5bb92864ad8eab734eec6",
+   "sha256": "1srmf38zfc8qni40dlmlkdk12kvdgvk2qx507qzfvq3rlwawpzps"
   },
   "stable": {
    "version": [
     2,
     1,
-    8
+    10
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b8877e61b58dfabcc30044680d0975b3c6b12052",
-   "sha256": "1gii2y4cvw795039kdky1mdmgpfrfm4s48ld7z4gv7bvb0fs9hpq"
+   "commit": "e179f00b065188b5c50af7e307fc262a6efea7ff",
+   "sha256": "0krd2x0vyysqsgb7r3ca2qc7cl1s929gm52j5rihnqw0yfjpwgpv"
   }
  },
  {
@@ -138080,20 +138564,20 @@
  },
  {
   "ename": "zig-mode",
-  "commit": "6440f81aed1fcddcaf7afeedb74520e605211986",
-  "sha256": "1kg1x0l65nqqpzn5np41ya9khr1yqcg5ki7z3jw0g4wxdbz7lrbx",
-  "fetcher": "github",
+  "commit": "b4e2a647bb6a8b8c778fd352bc13bec30b1aae02",
+  "sha256": "02brfr7rj4sry9ns3qb5fs6m7r584mdmwj91g7kcmiwf5vqyaasi",
+  "fetcher": "codeberg",
   "repo": "ziglang/zig-mode",
   "unstable": {
    "version": [
-    20250915,
-    1207
+    20251128,
+    256
    ],
    "deps": [
     "reformatter"
    ],
-   "commit": "8c1f0bd07e88a443e16e6ffd3abd1d3e76e10f35",
-   "sha256": "0ywgb5sf7afyayp0zwkmr7li9kmgry91kmxdq805cpzyv0ng25m7"
+   "commit": "20e395f940afe1e19e965050b0284ec418d6a9d5",
+   "sha256": "1nsm7z246sd48dvz6x10z9psshs87nk7n3mcpvgx4w32h2q3hiq7"
   }
  },
  {
@@ -138104,11 +138588,11 @@
   "repo": "meow_king/zig-ts-mode",
   "unstable": {
    "version": [
-    20250308,
-    216
+    20251221,
+    1517
    ],
-   "commit": "3898b70d6f72da688e086323fa2922f1542d1318",
-   "sha256": "1lw7iwc422dj9zcd5bpi2n24zgssjvqc9hgnay4iv3ah0ayvraf6"
+   "commit": "e0fcb1b115ad334513caa6975f15eb54bca239db",
+   "sha256": "0qsp4l2v35h2akyl4ylmq1k61anf6mir13rikjv14343q3cj3k15"
   }
  },
  {
@@ -138211,6 +138695,37 @@
    "sha256": "0449zsahyzvjlhv27lkj33ybnq86j47paww779zd0qhq550hdnjs"
   }
  },
+ {
+  "ename": "zk-consult",
+  "commit": "dd32c7e96cfd5da9acb5914bc6646b88a5060fca",
+  "sha256": "0i3ml1zr482jh3dk6l7pgp7ixn4bn1dk8165xm0bpjg7mxci2lri",
+  "fetcher": "github",
+  "repo": "localauthor/zk",
+  "unstable": {
+   "version": [
+    20251215,
+    1140
+   ],
+   "deps": [
+    "consult",
+    "zk"
+   ],
+   "commit": "5b7fcbdd7bcfd0903e3844d0b4b28826bfb7ef5d",
+   "sha256": "0rp5q6x93r10lrhrrlrdyg2q5amylsvjgjnkb0mgdwfyh8i9fw78"
+  },
+  "stable": {
+   "version": [
+    0,
+    7
+   ],
+   "deps": [
+    "consult",
+    "zk"
+   ],
+   "commit": "599be69ae1c1283935f98f9aca4ccda47063d82c",
+   "sha256": "0449zsahyzvjlhv27lkj33ybnq86j47paww779zd0qhq550hdnjs"
+  }
+ },
  {
   "ename": "zk-desktop",
   "commit": "70f0f206ab06b3587cb04aa3b11bfbb933d335e9",
@@ -138660,15 +139175,15 @@
   "repo": "egh/zotxt-emacs",
   "unstable": {
    "version": [
-    20241231,
-    1929
+    20250820,
+    438
    ],
    "deps": [
     "deferred",
     "request"
    ],
-   "commit": "4057a310d0fc6034f3825ee584f8ea6f81dd6251",
-   "sha256": "1fmm0n1ck7xrgxy6jnyyfhw3vz4i9f82gjx87vv74mscb3v8l8mm"
+   "commit": "b433f46b518574d5fe25f38c9c3afed542122d8b",
+   "sha256": "0lrbf3j5m9k2nb9id9brsvc1wqbl0rja3ny8zmld320ch9g5f49y"
   },
   "stable": {
    "version": [
