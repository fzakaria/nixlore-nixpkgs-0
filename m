From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] melpaPackages, melpaStablePackages: update on 2026-08-08 (from emacs-overlay)
Date: Sat, 08 Aug 2026 14:36:02 +0000
Message-ID: <550502.patch.cdc1ab1d1abc@nixpkgs.nixlore.dev>
In-Reply-To: <550502@nixpkgs.nixlore.dev>
References: <550502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550502/commits/cdc1ab1d1abcfcdb49b2f6323a82eaad9d05bd9d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emacs-overlay commit: 77dea4962acf3d4b365a87deacf1c05ed328805a
---
 .../elisp-packages/recipes-archive-melpa.json | 2843 +++++++++--------
 1 file changed, 1571 insertions(+), 1272 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 74789be8df6c..c841ddfd320f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1479,14 +1479,14 @@
   "repo": "mrkkrp/ace-popup-menu",
   "unstable": {
    "version": [
-    20230606,
-    1445
+    20260802,
+    938
    ],
    "deps": [
     "avy-menu"
    ],
-   "commit": "a8b970d1b59efbe7e1e29ed16d71af257a22699f",
-   "sha256": "0flgadpkn23i7vs7lycjkqjddrhh8aa3iq0c39h0z20qjk2jj33v"
+   "commit": "b86a26be8edc8b0e71f971f2201cfff71084e983",
+   "sha256": "04p8mxjccqpfpgmciw73myjkrq3yw932c9kkwrn1ycnvhlm9mph0"
   },
   "stable": {
    "version": [
@@ -1599,20 +1599,20 @@
   "repo": "xenodium/acp.el",
   "unstable": {
    "version": [
-    20260719,
-    342
+    20260803,
+    2034
    ],
-   "commit": "a29cb161ac95f1819f34481a98666707661c5cf8",
-   "sha256": "0mbhra3nnvfwja3bamhcg8nfgrh4l19sv5cvir452xhab0y9rs7a"
+   "commit": "7d5c16ebcf2af86aa0f14ad9ae0ce45df4e8c8a5",
+   "sha256": "19bwir0mg159ypdqva6pm118ynk15dqr4p5cxz1pgwm6532k0d3y"
   },
   "stable": {
    "version": [
     0,
-    12,
-    2
+    13,
+    1
    ],
-   "commit": "c8ee1d7f70105fba8efa964ca63f38ca94a1e759",
-   "sha256": "1zxns3y4wgfq7mndyvia3yhmc1qzlk9f7rw3khlyl1sxr0rnim42"
+   "commit": "a29cb161ac95f1819f34481a98666707661c5cf8",
+   "sha256": "0mbhra3nnvfwja3bamhcg8nfgrh4l19sv5cvir452xhab0y9rs7a"
   }
  },
  {
@@ -2152,14 +2152,14 @@
   "repo": "Marx-A00/agent-recall",
   "unstable": {
    "version": [
-    20260710,
-    1707
+    20260730,
+    1820
    ],
    "deps": [
     "agent-shell"
    ],
-   "commit": "166f421bce4a6550507e0bd2b896956d0d9d4a94",
-   "sha256": "1pyzipf18sjlcrgkzldgfb8dvk0j1m9g88v28r5iha99hbglg4pk"
+   "commit": "c7d2cb68cff163f58895515cc781bb6f9414868a",
+   "sha256": "1xvlz0z31801wq0bclykzw6scl03y8rs3gyfxhsvy1b5hfginp5d"
   },
   "stable": {
    "version": [
@@ -2182,28 +2182,28 @@
   "repo": "xenodium/agent-shell",
   "unstable": {
    "version": [
-    20260719,
-    1729
+    20260807,
+    941
    ],
    "deps": [
     "acp",
     "shell-maker"
    ],
-   "commit": "d5675782a24e6e6ea850d5015e6b7cacf305854c",
-   "sha256": "1l6pv6zr5630lygaf7lmbaic2pbjxbf5n873c8lzg60cfswfydnz"
+   "commit": "5b8e2e3abf591ecad557f3bcf780bb05150fc0ec",
+   "sha256": "0bqbjr7xrf9hxisz51vid76yh2akv1xfhqblw4hmmfjg3brra9rd"
   },
   "stable": {
    "version": [
     0,
-    62,
-    1
+    70,
+    2
    ],
    "deps": [
     "acp",
     "shell-maker"
    ],
-   "commit": "4a4b98b008ce9dba2edf22dc3a265abd1679ab0d",
-   "sha256": "0i46dw0a1djr8yx239x51i3cqd11zqs1lcrdzi87r8gvy82bd7wk"
+   "commit": "5b8e2e3abf591ecad557f3bcf780bb05150fc0ec",
+   "sha256": "0bqbjr7xrf9hxisz51vid76yh2akv1xfhqblw4hmmfjg3brra9rd"
   }
  },
  {
@@ -2383,15 +2383,15 @@
   "repo": "tninja/ai-code-interface.el",
   "unstable": {
    "version": [
-    20260719,
-    2236
+    20260807,
+    1511
    ],
    "deps": [
     "magit",
     "transient"
    ],
-   "commit": "0a7839ccc93f9769a27aa382da581518bcbf7390",
-   "sha256": "14dfcwv0zb4hv15az1vwg6xvznxli8hfyjhl3s9g3f2l3qp5rqxf"
+   "commit": "adb438b0b5597624ad3dc46b73c20aef4f52d8c9",
+   "sha256": "04cqpwlfb2zhk5jbjzjmrpkzb3ym1pdg959b8zrcljaml1b5fwx5"
   },
   "stable": {
    "version": [
@@ -2450,29 +2450,29 @@
   "repo": "MatthewZMD/aidermacs",
   "unstable": {
    "version": [
-    20260719,
-    1435
+    20260804,
+    612
    ],
    "deps": [
     "compat",
     "markdown-mode",
     "transient"
    ],
-   "commit": "c548c5cf0d4a427a9c59d6e384ac1d96c285adbe",
-   "sha256": "0rk8h2vjzkrwzmqsrw2pf3hikbj10v5n6z7jjjjil8pqj146whjy"
+   "commit": "2fc993932d2df9270c3f85f8215f73600b78145c",
+   "sha256": "0gj8dzc8nxwnl9p5sv6fxd8kg0jix2jq8qfk7aa49bfxrmi7wc8q"
   },
   "stable": {
    "version": [
     1,
-    8
+    11
    ],
    "deps": [
     "compat",
     "markdown-mode",
     "transient"
    ],
-   "commit": "7496878820661a950ef1b28ce8814177b3010825",
-   "sha256": "0rn0va9k69bf5021w4b8g76m5lsvp2h8ch5ch4kb0060xmdnc2gb"
+   "commit": "0c39e657246c38a3abf11a8615095e4d5b11bab5",
+   "sha256": "0hrjpwhqgl5q8bp8snyyiikg53077rzz4sl61jl4b3ly1jbjdvdj"
   }
  },
  {
@@ -4188,11 +4188,11 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20260619,
-    1935
+    20260803,
+    1927
    ],
-   "commit": "14a0bb4454fb2cc3b5b377619288b742ce117da5",
-   "sha256": "0yp74vmwiav15igwcmgjngzylixw11ayrhyj3wg97w07sqxivlcr"
+   "commit": "0d64f2c99d886bf7aa1a64a2aa73d52bb8e8f912",
+   "sha256": "1jd269gy8zzig0rmqrbiw0phx2iqgnywr2700wczql8xnfqs89q4"
   },
   "stable": {
    "version": [
@@ -4958,11 +4958,11 @@
   "repo": "jwiegley/emacs-async",
   "unstable": {
    "version": [
-    20260318,
-    1803
+    20260729,
+    1431
    ],
-   "commit": "5faab28916603bb324d9faba057021ce028ca847",
-   "sha256": "06dgjq9ray9j5hcbm0dsrz8isbsn6yjxij01wcb65nk6npgf4ahc"
+   "commit": "4fdcb061a166e0d6ccc27d3829a28e04415ae825",
+   "sha256": "1mcc8qqn53wj2rqywhv7j5vcax8vvfzpfnhh6gxp75pb32qw1q0s"
   },
   "stable": {
    "version": [
@@ -5284,16 +5284,16 @@
   "repo": "jyp/attrap",
   "unstable": {
    "version": [
-    20260304,
-    1504
+    20260806,
+    1537
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "ad1d9443fcd93e32f2aefadc5af2646701664581",
-   "sha256": "1dnr1gv6y0lsbxvnh6bxmb3z3hnh1240abjpjdr2yabaars7w85m"
+   "commit": "22d68a9f8270c5e7d1ab02e01d84f3e45a630a49",
+   "sha256": "1vmbvb4y39x6zyg4fyn2w0brzjs65vlxhmania3cnahrq1qvd6nq"
   },
   "stable": {
    "version": [
@@ -6011,11 +6011,11 @@
   "repo": "mina86/auto-dim-other-buffers.el",
   "unstable": {
    "version": [
-    20260624,
-    950
+    20260731,
+    1220
    ],
-   "commit": "cf0263073470190b85f6013066856126aac67d19",
-   "sha256": "047zvky0m51c31y6ai7g2y2y4zndrx3fv9ymvv1nlk595qc4rg4r"
+   "commit": "640a32f6ccdd9d93279342882be2389e1d3abd01",
+   "sha256": "0cwj97yphh9mnach26m6sg830wf880k3hy17b9dx73r236dlz23n"
   }
  },
  {
@@ -6298,11 +6298,11 @@
   "repo": "wowhxj/auto-space-mode",
   "unstable": {
    "version": [
-    20260204,
-    255
+    20260806,
+    638
    ],
-   "commit": "38cd6bc259522250c1df88f24d0a3cc3727fb982",
-   "sha256": "0cz4m7nlspc24cm3dv7w98vkw7rlxa3g6vjx6c2hz5as7ri7aw2g"
+   "commit": "9c474bc294d77ca6af7fcb248919765d96d3bb5f",
+   "sha256": "0vy432bgkjb4xx789hr7rns8pnlg2wic2gp4ybfd78p0q30q8p51"
   }
  },
  {
@@ -6739,14 +6739,14 @@
   "repo": "mrkkrp/avy-menu",
   "unstable": {
    "version": [
-    20230606,
-    1519
+    20260802,
+    951
    ],
    "deps": [
     "avy"
    ],
-   "commit": "e79d892afd974105a6b24e8985fef0c9a1b10b4c",
-   "sha256": "0kkdxmvza3qp7bw50c3cqpdhnajgz6xhzrbhlxq5j01i4j67myqz"
+   "commit": "881a7018e2de41bc98ac011e4b345a1750dc1e95",
+   "sha256": "1hdr1d6dldimcnj7wqnrkcifzb92gw7b9jz6vrrcdsj3hnl9h628"
   },
   "stable": {
    "version": [
@@ -7367,11 +7367,11 @@
   "repo": "tinted-theming/base16-emacs",
   "unstable": {
    "version": [
-    20260719,
-    235
+    20260802,
+    238
    ],
-   "commit": "0fa7a37a5140cc64f44ef404309b8961d2e46562",
-   "sha256": "1ahay37adsv3givhcpc1jzl054sw9n8rslk3m786fjvqn4zn5h92"
+   "commit": "53a8b553b364964ffb97c5f84de34f01e4d5b2eb",
+   "sha256": "1pl3rkihqw4yrj6swa5jxv2sy1y2zidqg8f897nsmz2zw0vz6gvk"
   },
   "stable": {
    "version": [
@@ -7538,20 +7538,20 @@
   "repo": "bbatsov/batppuccin-emacs",
   "unstable": {
    "version": [
-    20260703,
-    608
+    20260729,
+    1522
    ],
-   "commit": "5fc17c1c403bed4b7728ee0afbb4563749fd381d",
-   "sha256": "1gg69xxdalb5ylh2h7kii0ncp5ffj2501f0vzpmcwz31w47510w1"
+   "commit": "5fc5b4bca7b7775ec047d003394615830f04d993",
+   "sha256": "05n4mc3ilamirbg5mzvkgg1xgqpxsmd1211r30v5amjrgsf47hbk"
   },
   "stable": {
    "version": [
     1,
-    0,
+    1,
     0
    ],
-   "commit": "cc5241879121b30f395327659a3224a91b104a9a",
-   "sha256": "11pgjcg2llkkfjl016i4y2gd17sx3l4x9naks808rkfk9r0an3mm"
+   "commit": "41a0b7c6c57530eb04add1cc892845303c14a294",
+   "sha256": "18dnn3qpwck0i089gkmyh2600qfqgd15hz0811214crk9xxbcans"
   }
  },
  {
@@ -7631,11 +7631,20 @@
   "repo": "bazelbuild/emacs-bazel-mode",
   "unstable": {
    "version": [
-    20260416,
-    2100
+    20260807,
+    500
    ],
-   "commit": "da1b5bb6fae06b3c9805116114da5acfe5e62817",
-   "sha256": "1wr10qva61xqas93ijaf2h0n4nin7g39g96y174njd10p2p9g7zp"
+   "commit": "da00930b754e7a45ebaa8d1ea6e50c7dd134bb1f",
+   "sha256": "01lffpg16i4qgjy2rqf1nxlz70difpf3xv6ma0yy2pv6r7f42di0"
+  },
+  "stable": {
+   "version": [
+    0,
+    0,
+    3
+   ],
+   "commit": "2a418b499cb7b294e2c5616d37fa1d03ad8889c9",
+   "sha256": "1jf5mzcabv3gwg3lzzf6wgn3mi4mr1y3i2p9cjz7cx5dfyiixmx6"
   }
  },
  {
@@ -8025,28 +8034,28 @@
   "repo": "pastor/ben.el",
   "unstable": {
    "version": [
-    20260626,
-    1926
+    20260803,
+    928
    ],
    "deps": [
     "inheritenv",
     "seq"
    ],
-   "commit": "247054fe5da00ee4aee4607da0075935541017a9",
-   "sha256": "1rzs21l032awcpyq7alh2xy7ibkzqlhmph9jx8rbs6ml8wzyc0l6"
+   "commit": "d98b5be60d52d00a4808c25762cd0b51b516bb59",
+   "sha256": "17pcdzdlsah3103y2q3hikv28hcvb0jny5zg5lv364dx1ilva8bq"
   },
   "stable": {
    "version": [
     0,
     12,
-    13
+    14
    ],
    "deps": [
     "inheritenv",
     "seq"
    ],
-   "commit": "247054fe5da00ee4aee4607da0075935541017a9",
-   "sha256": "1rzs21l032awcpyq7alh2xy7ibkzqlhmph9jx8rbs6ml8wzyc0l6"
+   "commit": "d98b5be60d52d00a4808c25762cd0b51b516bb59",
+   "sha256": "17pcdzdlsah3103y2q3hikv28hcvb0jny5zg5lv364dx1ilva8bq"
   }
  },
  {
@@ -8320,20 +8329,20 @@
   "repo": "kristjoc/bible-gateway",
   "unstable": {
    "version": [
-    20260601,
-    825
+    20260803,
+    1931
    ],
-   "commit": "2df8d0500aa842fbb60109e863a70c705dfe998d",
-   "sha256": "1d8wxk169gpv5h24fwav2532njl6hgl39pxk14rvljkw72bi6h9p"
+   "commit": "6deb9b868c0ffa1e346952de6bf18f51580794a3",
+   "sha256": "1gmlc192bb3rz4p5d1ma4bsnri4c506l9v0i7hhrmpay2czm19zw"
   },
   "stable": {
    "version": [
     1,
-    6,
-    7
+    7,
+    0
    ],
-   "commit": "2df8d0500aa842fbb60109e863a70c705dfe998d",
-   "sha256": "1d8wxk169gpv5h24fwav2532njl6hgl39pxk14rvljkw72bi6h9p"
+   "commit": "6deb9b868c0ffa1e346952de6bf18f51580794a3",
+   "sha256": "1gmlc192bb3rz4p5d1ma4bsnri4c506l9v0i7hhrmpay2czm19zw"
   }
  },
  {
@@ -8501,15 +8510,15 @@
   "repo": "mclear-tools/bibtex-capf",
   "unstable": {
    "version": [
-    20240122,
-    1558
+    20260726,
+    1818
    ],
    "deps": [
     "org",
     "parsebib"
    ],
-   "commit": "31826efefcbbdebdb700a06b5070df0f06ce2291",
-   "sha256": "1l0qww9ipvfv7x90hq9dzibargz104gqvvwaz9k3a1mx36v5d36m"
+   "commit": "a8312160b0cd568f1ce6d0328e33ae890a5d5b9e",
+   "sha256": "1k3lb7njljdmjf22dnjglk885w03dgqxh5vidqp67nnr92gvh2l3"
   }
  },
  {
@@ -9702,8 +9711,8 @@
   "repo": "boogie-org/boogie-friends",
   "unstable": {
    "version": [
-    20250310,
-    1610
+    20260804,
+    2236
    ],
    "deps": [
     "cl-lib",
@@ -9712,8 +9721,8 @@
     "flycheck",
     "yasnippet"
    ],
-   "commit": "54905dab2944e7e808aa9445727646d7a3855174",
-   "sha256": "1lkdhwmdkfwmlywblxk23m4170cqcah49xy5xdl9kc5dsi9lm66g"
+   "commit": "39bacece3b6a3ee5169b4b76751cf73aaccaa7a9",
+   "sha256": "188w841c8bb0w34xls9qqnf3bzp5wfqj9ncmg6r4d3qzh7xz3fd4"
   }
  },
  {
@@ -9826,28 +9835,28 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20260701,
-    1437
+    20260731,
+    2251
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "a844569c8ef24408ba0df31d5cd58be9d955efce",
-   "sha256": "1sywja538dm77p4jmd83hvymmj98hqzpvmnsg3zigrjyd0ywr28y"
+   "commit": "af234cc3b741eda11016a666c03ab238e8763bf2",
+   "sha256": "15gayajcf91winj1x62kwrghxsvdl1p92gdpnyqi2bkvkh6ji4i0"
   },
   "stable": {
    "version": [
     4,
     5,
-    2
+    3
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "a844569c8ef24408ba0df31d5cd58be9d955efce",
-   "sha256": "1sywja538dm77p4jmd83hvymmj98hqzpvmnsg3zigrjyd0ywr28y"
+   "commit": "af234cc3b741eda11016a666c03ab238e8763bf2",
+   "sha256": "15gayajcf91winj1x62kwrghxsvdl1p92gdpnyqi2bkvkh6ji4i0"
   }
  },
  {
@@ -10282,15 +10291,29 @@
   "repo": "dmgerman/browsel",
   "unstable": {
    "version": [
-    20260629,
-    542
+    20260726,
+    1635
    ],
    "deps": [
     "org",
+    "vertico",
     "websocket"
    ],
-   "commit": "805a4162762c3a1e60ebb791007c788bde0d0be0",
-   "sha256": "0n6bb6pj9giynxkxxkr6zw6h16i4sjb9a9kh1665kp8lisk2wkdj"
+   "commit": "c96e3b8b0a28b6e0d9e2d79a51a07a0700966b1c",
+   "sha256": "1dhgq3sfqc8q1dpf6p7dsz1dvg3dkqfzxiyj6zcqpmlqjk7qklyy"
+  },
+  "stable": {
+   "version": [
+    0,
+    94
+   ],
+   "deps": [
+    "org",
+    "vertico",
+    "websocket"
+   ],
+   "commit": "c96e3b8b0a28b6e0d9e2d79a51a07a0700966b1c",
+   "sha256": "1dhgq3sfqc8q1dpf6p7dsz1dvg3dkqfzxiyj6zcqpmlqjk7qklyy"
   }
  },
  {
@@ -10494,11 +10517,11 @@
   "repo": "jamescherti/buffer-guardian.el",
   "unstable": {
    "version": [
-    20260715,
-    1805
+    20260722,
+    2138
    ],
-   "commit": "e56fe46b8588dd851406e5d5264644898730ea20",
-   "sha256": "10a48yfn0x55mv56aiwpza9pchlxb8532psg0rfjzhdq3psx4rmi"
+   "commit": "1f2ce13b9d6706a29eaa9fae5bfb176ce6466798",
+   "sha256": "04c5lbinz47dh0zs79hr4265pr1wcn1wwx18v2kb8dxx9wm2mq4y"
   },
   "stable": {
    "version": [
@@ -10651,11 +10674,11 @@
   "repo": "jamescherti/buffer-terminator.el",
   "unstable": {
    "version": [
-    20260715,
-    1822
+    20260722,
+    2117
    ],
-   "commit": "68dbf7e34babe0467886132c641c54372d369acb",
-   "sha256": "100gypdg3v9w3pmv4ryy8fjv6k79mff8r2zjx0ayx7j4q2mcm3az"
+   "commit": "c69a568cd4668466b3fde1e8a21f3637ab6e7f84",
+   "sha256": "1sr3f0cixw58bhbqcjwnbiy674dg0lzg7sfr07hkvls10530srym"
   },
   "stable": {
    "version": [
@@ -11938,25 +11961,25 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20260519,
-    1021
+    20260804,
+    2303
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c99911b08831c26179145686b4beffa96f1f8a68",
-   "sha256": "1qnqn27jay3gffqj5vm1bfsd8qaqx7jixja2y2i9f0r7hlh399ny"
+   "commit": "96c26eb54ef27c404554272489b8f9d78f113a2b",
+   "sha256": "11f6wglrib0hzs2ypz650hfh4zbbcanyw3kh1kkwk75kz8qdaayl"
   },
   "stable": {
    "version": [
     2,
-    7
+    8
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c99911b08831c26179145686b4beffa96f1f8a68",
-   "sha256": "1qnqn27jay3gffqj5vm1bfsd8qaqx7jixja2y2i9f0r7hlh399ny"
+   "commit": "5a3aa3058eb47bd10ae72c8919921e3fb40952a5",
+   "sha256": "0sv9n9zb2pzm5kqcmpl9imn06xacczdcxjj2ndpfm7wgv89ypgrf"
   }
  },
  {
@@ -12909,16 +12932,16 @@
   "repo": "worr/cfn-mode",
   "unstable": {
    "version": [
-    20260705,
-    807
+    20260802,
+    806
    ],
    "deps": [
     "f",
     "s",
     "yaml-mode"
    ],
-   "commit": "407094bd072103d43fddb3e186077d65f4f62f26",
-   "sha256": "0igcfj6c89mbvw5wpfhqihfwjxi851k89dagj3mfchdwrbfn7xvs"
+   "commit": "46776788b43391ae6a2d6223360d1f144d2bcd69",
+   "sha256": "0l83pf26an1zvry1dgs9h02ggk1yq3fs1knif5g9pn6fkqsxnv8z"
   },
   "stable": {
    "version": [
@@ -13128,14 +13151,14 @@
   "repo": "mrkkrp/char-menu",
   "unstable": {
    "version": [
-    20210321,
-    1657
+    20260802,
+    939
    ],
    "deps": [
     "avy-menu"
    ],
-   "commit": "d77c4d64fc8acc386a0fb9727d346c838e75f011",
-   "sha256": "11hls33r3lq46griyvpfnwkgwfwa4adfjzd03hcx2dn5ji0x0yxb"
+   "commit": "106dfd07ceb84f826ae339230c63897f3590cd3d",
+   "sha256": "01x41qd613s200191z98sld7ah7x0kk2aa6lgkgra1gfc6xkhvlb"
   },
   "stable": {
    "version": [
@@ -13182,15 +13205,15 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20260221,
-    2246
+    20260725,
+    1136
    ],
    "deps": [
     "shell-maker",
     "transient"
    ],
-   "commit": "cbad6ffc9cbde1962a7317cf6d1d4d50ac1c1ac2",
-   "sha256": "12frn5h8j94nn47586r5b0kn0rflvxbxwcbaak36fbc551vsnb71"
+   "commit": "49827c8d0746a2f3e1bc68f5f3d73363b7db3db6",
+   "sha256": "0cbwd0s8i2z1gy05gzyxag8a3zl7jlxdl2y04dnl1psgs0s847xp"
   },
   "stable": {
    "version": [
@@ -13870,8 +13893,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20260718,
-    1302
+    20260807,
+    1133
    ],
    "deps": [
     "clojure-mode",
@@ -13883,14 +13906,14 @@
     "spinner",
     "transient"
    ],
-   "commit": "03bffb62b7c30250979a9b4512c210f165dc36c9",
-   "sha256": "1251fs6namlghmgy581mw7lijv9fnwn68pfah6pjgn8vmqdzk041"
+   "commit": "501e1686962ce2613f7478b2a3a0f63c546b812e",
+   "sha256": "0ivpp3laykcs98z3b9vy9hxm4fy24fvlpks4zkx83kkz7ppwaq6d"
   },
   "stable": {
    "version": [
     2,
     0,
-    0
+    1
    ],
    "deps": [
     "clojure-mode",
@@ -13902,8 +13925,8 @@
     "spinner",
     "transient"
    ],
-   "commit": "39c70c0f5f7985704c14e3254ca8a1fbd15d1088",
-   "sha256": "18i5ajdns4mhh7d8jnrg1c1im7cwmk8yq3myz4m8lbxmka7gv6g7"
+   "commit": "c17d11494b35502079caeac2fe7c39173349ce10",
+   "sha256": "0v8wf84mj1y0i1jikywf5ram7b8ymx61kmdv41pggprabfy4gpcq"
   }
  },
  {
@@ -14642,20 +14665,20 @@
   "repo": "parenworks/clatter.el",
   "unstable": {
    "version": [
-    20260720,
-    457
+    20260805,
+    1931
    ],
-   "commit": "9b81c45c423755333929dbe4e2e204ae0246c016",
-   "sha256": "0qpwslixsbyypc8z67yjnhxz3a2v5yg66q1jii26knkqjg216x32"
+   "commit": "7e9bd24362702b72f005d4ba4db7686b4729b5d2",
+   "sha256": "1l2bpj73l3f3y2i5ww8az56v3c8npypc5g8f0kvdqc9i6ibik3rm"
   },
   "stable": {
    "version": [
     0,
-    6,
+    7,
     0
    ],
-   "commit": "6b1c8466d283b052e2dbba44e6df06f5fe0c16df",
-   "sha256": "1baq6i5nsqd4qzp8zdb5zl199jipnjhfwk88nq11pd3v5xskl2my"
+   "commit": "1c4f76a6645df5636070ce0d481648dd31d7409c",
+   "sha256": "0wr5kw66a4dlgr0zlrpikc1rril0dki2wy4vgagcwvyycknr4r38"
   }
  },
  {
@@ -14666,8 +14689,8 @@
   "repo": "yuya373/claude-code-emacs",
   "unstable": {
    "version": [
-    20260526,
-    1329
+    20260731,
+    1230
    ],
    "deps": [
     "markdown-mode",
@@ -14675,14 +14698,14 @@
     "transient",
     "vterm"
    ],
-   "commit": "4d460e2fa56e6919a9fc4f9b985592a983f9f724",
-   "sha256": "076xb0193bjav8g03l6sjlb4pgwhnkbvri69lj3lcn8mqj2swxcz"
+   "commit": "77b3edc129f947859e500a363ce767d0555e57e1",
+   "sha256": "04jag5vf8ma5z438cihmxyzxhsnawqw5i90h1pawbr7nkkk08nxn"
   },
   "stable": {
    "version": [
     0,
     9,
-    1
+    2
    ],
    "deps": [
     "markdown-mode",
@@ -14690,8 +14713,8 @@
     "transient",
     "vterm"
    ],
-   "commit": "4d460e2fa56e6919a9fc4f9b985592a983f9f724",
-   "sha256": "076xb0193bjav8g03l6sjlb4pgwhnkbvri69lj3lcn8mqj2swxcz"
+   "commit": "77b3edc129f947859e500a363ce767d0555e57e1",
+   "sha256": "04jag5vf8ma5z438cihmxyzxhsnawqw5i90h1pawbr7nkkk08nxn"
   }
  },
  {
@@ -14754,14 +14777,14 @@
   "repo": "martianh/clause.el",
   "unstable": {
    "version": [
-    20241020,
-    1144
+    20260805,
+    1228
    ],
    "deps": [
     "mark-thing-at"
    ],
-   "commit": "e51261495d88e80709443817af3159633c9a2d7b",
-   "sha256": "0b2rc8s1x1gc1xr8v1p63nnza6f30iwzjd2nrf6wpg8nkbf9a9ix"
+   "commit": "7d8e89125f5a0d27f1490eb39bb4443133eaae6c",
+   "sha256": "0ydfqffx81dhcxfcqdr64zzl24qg6y020pw66lvz2dj9gzcc2zrz"
   }
  },
  {
@@ -14823,11 +14846,11 @@
   "repo": "NicholasBHubbard/clean-kill-ring.el",
   "unstable": {
    "version": [
-    20260306,
-    2122
+    20260724,
+    1848
    ],
-   "commit": "23ce71747f7440eff6368ed045133c3ae694b6fb",
-   "sha256": "0jric8ff8w8bc2g26sqzhmwrwlzv1dg9jqpgp4db8nm9vlzbv9q0"
+   "commit": "dc5d622a23dfcf6c00634fd74ae37fd3bdc36f2e",
+   "sha256": "1lc3sra2xycqlw9anny6nil8cfm6yhv1b4wlx7rnbpv2h2z5y5wn"
   }
  },
  {
@@ -15678,26 +15701,26 @@
   "repo": "LuciusChen/clutch",
   "unstable": {
    "version": [
-    20260719,
-    1018
+    20260808,
+    826
    ],
    "deps": [
     "transient"
    ],
-   "commit": "f64414e20c58a6b92255fd3f634785b0855ea8f5",
-   "sha256": "0akgrdhrbmwjwl7g4zlym5blpja3q9p55mygcck17xxqrl40z4fw"
+   "commit": "9c622e9eef271d8a0ad37ce69c189eda6c770722",
+   "sha256": "0k3ykgsdad30x2pkgky9pi6qzycgm1sjfqxmh1bcm0ah08cdd34h"
   },
   "stable": {
    "version": [
     0,
-    2,
-    4
+    4,
+    0
    ],
    "deps": [
     "transient"
    ],
-   "commit": "a4dfac80ebbf54df48f6fbf7936da0d6f1b6f321",
-   "sha256": "1cyjawbrfphdqcrwg10nrhcvmr45hlhjr3v1g8k0ypcgmfa7cmjs"
+   "commit": "d26c7d330e6aa43094651e2af62dc11015d32882",
+   "sha256": "0mncmgvbf2k9yhwvhr3pkjd7w2dsjac4v1lf3an7vgscdiyadacc"
   }
  },
  {
@@ -15801,20 +15824,20 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20260709,
-    1724
+    20260731,
+    1301
    ],
-   "commit": "44125a9e977c834f06ac1e5fe8db55355261ef87",
-   "sha256": "1b356mjzcsdj9im4404h2y51gfphqxg83s6cmgrlnmm3bycj71bg"
+   "commit": "c162d6852d09a82cf87ff0cda6a23abc775dfdb6",
+   "sha256": "04brqzh9q9jg1gx1141m8z5fgipnsprgndqgdw74xysq0lj77bx3"
   },
   "stable": {
    "version": [
     4,
     4,
-    0
+    2
    ],
-   "commit": "44125a9e977c834f06ac1e5fe8db55355261ef87",
-   "sha256": "1b356mjzcsdj9im4404h2y51gfphqxg83s6cmgrlnmm3bycj71bg"
+   "commit": "c162d6852d09a82cf87ff0cda6a23abc775dfdb6",
+   "sha256": "04brqzh9q9jg1gx1141m8z5fgipnsprgndqgdw74xysq0lj77bx3"
   }
  },
  {
@@ -16002,8 +16025,8 @@
   "repo": "ag91/code-compass",
   "unstable": {
    "version": [
-    20260520,
-    1418
+    20260724,
+    1822
    ],
    "deps": [
     "async",
@@ -16011,8 +16034,8 @@
     "s",
     "simple-httpd"
    ],
-   "commit": "f5b96ab2f0866ab3dcae170a9953d7eb0ef52dbf",
-   "sha256": "1fxg7hkgv9lmjjbakg2i7wfi4xdj7bm1wnnb8aav16zwx45vighw"
+   "commit": "9004c885ac20e10237c97b66b5dd4e61f4e8a1e1",
+   "sha256": "1p3limz93k61rqwn0iycxdfb47ciz41m11jvf01kyfm667cn8fp0"
   }
  },
  {
@@ -16655,11 +16678,11 @@
   "url": "https://git.andros.dev/andros/comet-trail.el",
   "unstable": {
    "version": [
-    20260413,
-    747
+    20260729,
+    1212
    ],
-   "commit": "6bb17b3672d421f2456bf69f76138ef5b0f48647",
-   "sha256": "14ni1d417cs1ig53h5nnbsvclv4a92s684fwqbyli3hpaq2banf6"
+   "commit": "5456810234d7236be8fb8b17a9ac7b270d6f4718",
+   "sha256": "0bf9jsldfrirb107972gw6aqy7kz4rhnpgjbwa76xnqgakgac97r"
   }
  },
  {
@@ -16985,23 +17008,26 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20260718,
-    1243
+    20260721,
+    100
    ],
    "deps": [
     "posframe"
    ],
-   "commit": "24a4a6b129546a1ce2fcb3e3c5948259dff00685",
-   "sha256": "0qjqk4zh3fk1m7rhkj4sp6wdrsk3ki6jwdc5fly3gng3fjlc5lz1"
+   "commit": "1cc907ac9e46ae4209eb5a341131787e0c678406",
+   "sha256": "0fx6wr3lwn9x0b2g1b9vld5hxizl6xzqsgvgxdwmdmykz8n4aqad"
   },
   "stable": {
    "version": [
     1,
-    0,
-    2
+    1,
+    0
+   ],
+   "deps": [
+    "posframe"
    ],
-   "commit": "393940f76aec1f2500441d4e0b97f783acbb536b",
-   "sha256": "18w57gwk6ymhp6xafrd1vmq9xwd42crfws1byj83g5lbr1yv0rs8"
+   "commit": "1cc907ac9e46ae4209eb5a341131787e0c678406",
+   "sha256": "0fx6wr3lwn9x0b2g1b9vld5hxizl6xzqsgvgxdwmdmykz8n4aqad"
   }
  },
  {
@@ -18910,11 +18936,11 @@
   "repo": "jamescherti/compile-angel.el",
   "unstable": {
    "version": [
-    20260710,
-    1459
+    20260722,
+    1659
    ],
-   "commit": "fc469061a294a2a9888736d9b9c4ff9b9e6971ce",
-   "sha256": "0xcq3pbw52fbk54xk1hdq24wbcg87yl8zk3j02xhi65dqih8qj3m"
+   "commit": "fa7905817ac6437b96a654dd6fe3278817ed803b",
+   "sha256": "10z9s3q0bwaa76jrv7j52nbyqhqv21fzqkg1y72xwn6psk18rydd"
   },
   "stable": {
    "version": [
@@ -19231,8 +19257,8 @@
   "repo": "necaris/conda.el",
   "unstable": {
    "version": [
-    20251201,
-    2104
+    20260808,
+    51
    ],
    "deps": [
     "dash",
@@ -19240,8 +19266,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "82b9f77a7f7d5c6ea91e06c5bd54d8a43a75f977",
-   "sha256": "0d2kbr6kvacyd6skdgwm14z7hy7xdqlz6mvjzsfa1pfn84yigvd8"
+   "commit": "58b43d5020b8a7cc55065031bae9d0a5020528e0",
+   "sha256": "1kp5il10w02yqnv7a0y2vpbn005ybka39zldyspj7fgy4vf5mpw2"
   },
   "stable": {
    "version": [
@@ -19469,25 +19495,25 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20260716,
-    1105
+    20260805,
+    1130
    ],
    "deps": [
     "compat"
    ],
-   "commit": "8c6787edc690097ccfcf2255fecf623a8ab29c7e",
-   "sha256": "0pl4fxggmjjfmad9qwvpsjjihz86j6gcigb1xylml9q9rrnh3yf7"
+   "commit": "3ddec5493bce5445f099537be50b7a4f79c68321",
+   "sha256": "01j8xfpai31im4knjz3hvm9bydrrl5rmvg7npwal0jgfhfdfg14y"
   },
   "stable": {
    "version": [
     3,
-    6
+    7
    ],
    "deps": [
     "compat"
    ],
-   "commit": "9bb68cf3941eb618fff18bd7626164951c70eb8a",
-   "sha256": "02ain9sqvivhhy1fbxv7ayl6mshaiz484y2gcifvml1wjrnygwr2"
+   "commit": "3ddec5493bce5445f099537be50b7a4f79c68321",
+   "sha256": "01j8xfpai31im4knjz3hvm9bydrrl5rmvg7npwal0jgfhfdfg14y"
   }
  },
  {
@@ -19772,8 +19798,8 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20260625,
-    257
+    20260801,
+    1654
    ],
    "deps": [
     "consult",
@@ -19781,13 +19807,13 @@
     "ox-gfm",
     "yaml"
    ],
-   "commit": "7042619362cd47314d3d0f706fa9cac5bf07950c",
-   "sha256": "0xa7z2zhz44i2fhgiag3a96jkhz71z294qfnphqjxw96cqcq3mb7"
+   "commit": "c8707e86d36ea4ec38e177ca8fa0313a5374a0a9",
+   "sha256": "0vmbs5434il02zrsz3fiq7hknkkf5k9a88ianrn5sr4mg2xmh7qm"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "consult",
@@ -19795,8 +19821,8 @@
     "ox-gfm",
     "yaml"
    ],
-   "commit": "2b625a0331c9a92c67fef8ea2e694b28d5006421",
-   "sha256": "1p9lcjrzwxgscxpy0x992g8sxy6h3mcin1vffxf6nx28akwz13in"
+   "commit": "c8707e86d36ea4ec38e177ca8fa0313a5374a0a9",
+   "sha256": "0vmbs5434il02zrsz3fiq7hknkkf5k9a88ianrn5sr4mg2xmh7qm"
   }
  },
  {
@@ -19807,8 +19833,8 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20260623,
-    1820
+    20260801,
+    1654
    ],
    "deps": [
     "consult",
@@ -19816,13 +19842,13 @@
     "embark-consult",
     "which-key"
    ],
-   "commit": "7b0fba0dc81a446c95cd39fa2a6adcd39501df9d",
-   "sha256": "18bmk52z2fx23mnbg8c8cv78fp68l958j2zkhk7wxcip7zzjnr7q"
+   "commit": "c8707e86d36ea4ec38e177ca8fa0313a5374a0a9",
+   "sha256": "0vmbs5434il02zrsz3fiq7hknkkf5k9a88ianrn5sr4mg2xmh7qm"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "consult",
@@ -19830,8 +19856,8 @@
     "embark-consult",
     "which-key"
    ],
-   "commit": "2b625a0331c9a92c67fef8ea2e694b28d5006421",
-   "sha256": "1p9lcjrzwxgscxpy0x992g8sxy6h3mcin1vffxf6nx28akwz13in"
+   "commit": "c8707e86d36ea4ec38e177ca8fa0313a5374a0a9",
+   "sha256": "0vmbs5434il02zrsz3fiq7hknkkf5k9a88ianrn5sr4mg2xmh7qm"
   }
  },
  {
@@ -19842,29 +19868,29 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250906,
-    1805
+    20260801,
+    1654
    ],
    "deps": [
     "consult",
     "consult-gh",
     "forge"
    ],
-   "commit": "2b625a0331c9a92c67fef8ea2e694b28d5006421",
-   "sha256": "1p9lcjrzwxgscxpy0x992g8sxy6h3mcin1vffxf6nx28akwz13in"
+   "commit": "c8707e86d36ea4ec38e177ca8fa0313a5374a0a9",
+   "sha256": "0vmbs5434il02zrsz3fiq7hknkkf5k9a88ianrn5sr4mg2xmh7qm"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "consult",
     "consult-gh",
     "forge"
    ],
-   "commit": "2b625a0331c9a92c67fef8ea2e694b28d5006421",
-   "sha256": "1p9lcjrzwxgscxpy0x992g8sxy6h3mcin1vffxf6nx28akwz13in"
+   "commit": "c8707e86d36ea4ec38e177ca8fa0313a5374a0a9",
+   "sha256": "0vmbs5434il02zrsz3fiq7hknkkf5k9a88ianrn5sr4mg2xmh7qm"
   }
  },
  {
@@ -19875,27 +19901,27 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250915,
-    2241
+    20260801,
+    1654
    ],
    "deps": [
     "consult-gh",
     "nerd-icons"
    ],
-   "commit": "feba9c563f3919401c89dd4008d23ae0896c47ce",
-   "sha256": "123nyka78j2851rbyyrhak0jvhzjy833ccqgy7gpc0qa2lbrld1r"
+   "commit": "c8707e86d36ea4ec38e177ca8fa0313a5374a0a9",
+   "sha256": "0vmbs5434il02zrsz3fiq7hknkkf5k9a88ianrn5sr4mg2xmh7qm"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "consult-gh",
     "nerd-icons"
    ],
-   "commit": "2b625a0331c9a92c67fef8ea2e694b28d5006421",
-   "sha256": "1p9lcjrzwxgscxpy0x992g8sxy6h3mcin1vffxf6nx28akwz13in"
+   "commit": "c8707e86d36ea4ec38e177ca8fa0313a5374a0a9",
+   "sha256": "0vmbs5434il02zrsz3fiq7hknkkf5k9a88ianrn5sr4mg2xmh7qm"
   }
  },
  {
@@ -19906,29 +19932,29 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20260623,
-    1742
+    20260801,
+    1654
    ],
    "deps": [
     "consult",
     "consult-gh",
     "pr-review"
    ],
-   "commit": "a9e9144fd9d0a689d26818eeb8eb108cd4696718",
-   "sha256": "1jd2ky32l51vd89lxgk95dl9q8yh4mghdyfx7y11pzmjrw9nbljp"
+   "commit": "c8707e86d36ea4ec38e177ca8fa0313a5374a0a9",
+   "sha256": "0vmbs5434il02zrsz3fiq7hknkkf5k9a88ianrn5sr4mg2xmh7qm"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "consult",
     "consult-gh",
     "pr-review"
    ],
-   "commit": "2b625a0331c9a92c67fef8ea2e694b28d5006421",
-   "sha256": "1p9lcjrzwxgscxpy0x992g8sxy6h3mcin1vffxf6nx28akwz13in"
+   "commit": "c8707e86d36ea4ec38e177ca8fa0313a5374a0a9",
+   "sha256": "0vmbs5434il02zrsz3fiq7hknkkf5k9a88ianrn5sr4mg2xmh7qm"
   }
  },
  {
@@ -20107,16 +20133,25 @@
   "repo": "mclear-tools/consult-notes",
   "unstable": {
    "version": [
-    20260706,
-    1837
+    20260731,
+    1506
    ],
    "deps": [
-    "consult",
-    "dash",
-    "s"
+    "consult"
+   ],
+   "commit": "4a9b7e2990fa9c9be0df482c2342d24bf9ddc32a",
+   "sha256": "0ir6bvkr0fcclh8srrz5mqr1h52xjb6clb3l1032ihy3yb0pv985"
+  },
+  "stable": {
+   "version": [
+    0,
+    9
+   ],
+   "deps": [
+    "consult"
    ],
-   "commit": "1e095562c5d8245e9f85c043cbaa9aa4dc0b9ded",
-   "sha256": "1f5jl777akjpx0ays16wy1hiv684x33v0c4g0mzlxmb9zify65d9"
+   "commit": "4a9b7e2990fa9c9be0df482c2342d24bf9ddc32a",
+   "sha256": "0ir6bvkr0fcclh8srrz5mqr1h52xjb6clb3l1032ihy3yb0pv985"
   }
  },
  {
@@ -20460,7 +20495,7 @@
    "deps": [
     "transient"
    ],
-   "commit": "51fa7a434a234d64c70054dd8d99ca4792bb7ee1",
+   "commit": "1d873e6fe4c1651e3d47df7fde5932f88dfa2879",
    "sha256": "1zgk58myqh8b4nnx8r8bj77cqsdrfswwsw8yi493f0cqwasgc9vy"
   },
   "stable": {
@@ -20472,7 +20507,7 @@
    "deps": [
     "transient"
    ],
-   "commit": "55483a68c18e4c5960bfb89c0ea95265a89db0ab",
+   "commit": "36fa56896fa9982f26715bd7c59a1eebc6c00756",
    "sha256": "19pps2wjzlv1ghl6nlrl9fndz8ankfyxmvkgwcl87ba7bhbm4d67"
   }
  },
@@ -20745,14 +20780,14 @@
   "repo": "emacs-php/emacs-auto-deployment",
   "unstable": {
    "version": [
-    20230402,
-    1829
+    20260728,
+    802
    ],
    "deps": [
     "compat"
    ],
-   "commit": "370b1586feb2690d3c72185bd4f17c31ce03673a",
-   "sha256": "0zidyfvjzi5ymbi4cfkqkvrhnf4c7nmxfy9qwqs0bz36l4adla5x"
+   "commit": "5c9b80897ecaad2c4f47a2a473b88c25ee7885e2",
+   "sha256": "090a7mzdgjs57c2lxmffhwxxhdnvgvizhvdsdnbwaxn71xijza5s"
   },
   "stable": {
    "version": [
@@ -20857,25 +20892,25 @@
   "repo": "minad/corfu",
   "unstable": {
    "version": [
-    20260719,
-    2241
+    20260802,
+    2028
    ],
    "deps": [
     "compat"
    ],
-   "commit": "991224fc0387f005f4ffa896b35eca70b54c651a",
-   "sha256": "0bmbljl6xz7ml312sisy6j9sl9lsfzh7g6hk15fda4464lfx8jcl"
+   "commit": "4b440fb30ff2fff4291af676b59da7ab22130a45",
+   "sha256": "1jfjdlr5bdrcwb620rfryg1ki05vjljps0qlr5fx6fa6qblgwgfy"
   },
   "stable": {
    "version": [
     2,
-    10
+    12
    ],
    "deps": [
     "compat"
    ],
-   "commit": "4a9c67da16eb64cadaa4bfcc16713188145c83da",
-   "sha256": "1qw0xzlxr6fh9iiszqnl4hfjm2h0rd08warhanq99q34nz4iviny"
+   "commit": "f6306d8c5ba540e75c208c8069b3b677de48a183",
+   "sha256": "01dm0y45rx96ya33scv8ww9qcp4chx87cfjs03jldkpj7gylchjv"
   }
  },
  {
@@ -22886,11 +22921,11 @@
   "repo": "Anoncheg1/emacs-cui",
   "unstable": {
    "version": [
-    20260715,
-    1931
+    20260805,
+    1734
    ],
-   "commit": "f68f1261f4618fee1d061b22a3a4155589b52259",
-   "sha256": "1spzw7c2x47axlj52a10wvzvcx0x485bsw515i78h4ggi1kf4ri6"
+   "commit": "4d82b4ee9f837d449c6e13852477c261e91dad02",
+   "sha256": "1hmynxn1phhfl87ivla2iijqdh26k83nmv9lxf77w884fqwlcv51"
   },
   "stable": {
    "version": [
@@ -23226,11 +23261,11 @@
   "repo": "mrkkrp/cyphejor",
   "unstable": {
    "version": [
-    20250401,
-    1135
+    20260802,
+    938
    ],
-   "commit": "78bc40555e05f85d5fc2f7a110bee98b614d4cb7",
-   "sha256": "0sb0kymca8ccjnwbyvb3891m6mfnsl7x5ikny2ikyhpifgv97yly"
+   "commit": "d18322bb02686aaf6f0da63debcec8e66523d65d",
+   "sha256": "1cy1cdd6sf7r834vwazx29ci58b5r4h6ai5al99fcdpxmc58rw45"
   },
   "stable": {
    "version": [
@@ -25839,14 +25874,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20260627,
-    208
+    20260723,
+    238
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "2d7d0714d9637f54af672987c65b6973b31e56a2",
-   "sha256": "1w6vqdcqwrbaxm70j6klhnmn3i2h4rx8b2g1ymj1dsclabw6i3rl"
+   "commit": "91fcd4fa42fef895a754e80c4435ae6314be7822",
+   "sha256": "0b1h9i7j6q4iix5a58phfpk2qnnpxnq5p4d1irlksg7jx37h535h"
   },
   "stable": {
    "version": [
@@ -27177,28 +27212,26 @@
   "repo": "jojojames/dired-sidebar",
   "unstable": {
    "version": [
-    20260619,
-    56
+    20260806,
+    2140
    ],
    "deps": [
-    "compat",
-    "dired-subtree"
+    "compat"
    ],
-   "commit": "1852a0b17bf2619607f6b4dfc437e279ba04e93c",
-   "sha256": "0br2a2nccbbmp5mgj4b0q28k0gaq10w1mrsyabfk9va9dqb8iscn"
+   "commit": "af43b8164191a6afb656a524c48010eb9e372c5d",
+   "sha256": "08ykwak81mnszsc1fhnwixh6pa97pxk0n0jh25w4rph2aabzril0"
   },
   "stable": {
    "version": [
+    2,
     0,
-    4,
     1
    ],
    "deps": [
-    "compat",
-    "dired-subtree"
+    "compat"
    ],
-   "commit": "19cdf0b9ed634efb7ae7047861fbcbd9dc0ee2e9",
-   "sha256": "1jsyrj6mam68klb5ygjks98a4npx85d1xx5viwss2c11zk52699r"
+   "commit": "8159b8a8134c9b6d65e3b3b22c54e034ae54db0b",
+   "sha256": "1bmibx88z62ikvl64j4qs5cm1fl3zf5273badhwkpvchx53klmi3"
   }
  },
  {
@@ -27551,14 +27584,14 @@
   "repo": "alexluigit/dirvish",
   "unstable": {
    "version": [
-    20260716,
-    729
+    20260725,
+    1520
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5152c80a32de3965a3e131a9314514af4aa8aa1e",
-   "sha256": "0v6l4vxxb5fvqgbrwlzwj7kc1m492vmxp231555hcw589qk3av5y"
+   "commit": "bf164ee21e128837ede59be03836a9900c4a41be",
+   "sha256": "1qavnsxkx1n7vwq1r1qk08l7p8qpq8iv3r5xgjbd0g31ldj4r1fn"
   },
   "stable": {
    "version": [
@@ -28324,8 +28357,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20260709,
-    1426
+    20260803,
+    930
    ],
    "deps": [
     "aio",
@@ -28334,8 +28367,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "f32940100035438934d626adb99cfc63036de490",
-   "sha256": "07wsf9p7dy7qws7jdksra3xh6lwlkh0dxmjskmbzd6wz86c2vx1i"
+   "commit": "8a51aee19a7931bc16aa63cf076b109cdd6a1c62",
+   "sha256": "07rvl9pi7g7srsbw8ki1cnvmiazmyklw0brjivf8kwf2hy3pb3av"
   },
   "stable": {
    "version": [
@@ -28755,16 +28788,16 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20260708,
-    823
+    20260805,
+    643
    ],
    "deps": [
     "compat",
     "nerd-icons",
     "shrink-path"
    ],
-   "commit": "017854c6484dd6a38e4b039dad04ce6dbec02f08",
-   "sha256": "0mvyi6r1599fsz6hfgbvq1i8z569xsh9iwwzz8pwd15c9v8i71v6"
+   "commit": "2d6828870bce42c3de6feebe1e70d9edc46515a6",
+   "sha256": "0jnfnvwcvwmxm0xjqqdn73xyl3mms07y1xcww746pgywyjp3krmq"
   },
   "stable": {
    "version": [
@@ -28819,14 +28852,14 @@
   "repo": "doomemacs/themes",
   "unstable": {
    "version": [
-    20260117,
-    2323
+    20260807,
+    136
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "53645a905dfb3055db52f5d418d5ef612027e062",
-   "sha256": "1pqmk6mi1nk3axkb0zfcy7x8vqz5984km0vqp6mmh0sd2ysc4rdl"
+   "commit": "a9b7144a4b6fe03be144b1610e0a6840e2b24d41",
+   "sha256": "1wzpc5l98fcdlljm0s4a30l2lis88x8fx53i5q0dg4is5imb4m9b"
   },
   "stable": {
    "version": [
@@ -29127,14 +29160,14 @@
   "url": "https://salsa.debian.org/emacsen-team/dpkg-dev-el.git",
   "unstable": {
    "version": [
-    20260713,
-    1140
+    20260727,
+    749
    ],
    "deps": [
     "debian-el"
    ],
-   "commit": "74ccc3b0a227a2e71b2c69af4da09e28ae944972",
-   "sha256": "1a43p1jm5yn7v03pby62bl0dichcbqyidpa1fvksfhz3ry8289cc"
+   "commit": "11a92e9ecaaf68deff5cf4e7f5b3867318d10693",
+   "sha256": "1x8lm5z40p6xf1i6d9a7phjjw3fdva21slmkzcxrgxmx638b2n4i"
   },
   "stable": {
    "version": [
@@ -29180,11 +29213,11 @@
   "repo": "dracula/emacs",
   "unstable": {
    "version": [
-    20260701,
-    2051
+    20260719,
+    2050
    ],
-   "commit": "1acd97258258415f6a43c332475fbdcd7ceb9274",
-   "sha256": "17crkxrfn1cmkjvl5hnfnl6g86z1ipjd7i4qm30r7q2gxh0yh64y"
+   "commit": "df2be56b03fcbbafcc211013ff93ba50e34a4397",
+   "sha256": "0vljvvbzhldpx74xh8vg9zic90fxdjvcl5599ikyz63hv02ci0am"
   },
   "stable": {
    "version": [
@@ -29627,15 +29660,15 @@
   "repo": "zenspider/dumber-jump",
   "unstable": {
    "version": [
-    20241028,
-    1822
+    20260722,
+    720
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "37ca96bd065ac6869549e17dec98940edfc59f5a",
-   "sha256": "1y9gqy1nyhhlfk5aihp97fzzp1mq81h7mz20ayz9h3s2cm6qmq4v"
+   "commit": "65684e70c0349709fb745df5f4993425e0d571b2",
+   "sha256": "1sp3xwijq54yxmmfikxcdncqc2lf7ngf3dqymhga6ywr3cd8nygc"
   }
  },
  {
@@ -29661,20 +29694,20 @@
   "repo": "ocaml/dune",
   "unstable": {
    "version": [
-    20260621,
-    2057
+    20260803,
+    1048
    ],
-   "commit": "47f64de764078db6edb2698958b5270a17bffb05",
-   "sha256": "1j0nqvr4njj8z8fcfhxq7c2fid4hc4c46vcx2077sj6iqd8kd02f"
+   "commit": "ce734ac25ffb06994a4530426bb06ee8cda19e50",
+   "sha256": "01ja7pis284n3dxh4fqkhpym4dxfwfk11dbpyw9vljg56swsjva8"
   },
   "stable": {
    "version": [
     3,
     24,
-    0
+    2
    ],
-   "commit": "47f64de764078db6edb2698958b5270a17bffb05",
-   "sha256": "1j0nqvr4njj8z8fcfhxq7c2fid4hc4c46vcx2077sj6iqd8kd02f"
+   "commit": "ce734ac25ffb06994a4530426bb06ee8cda19e50",
+   "sha256": "01ja7pis284n3dxh4fqkhpym4dxfwfk11dbpyw9vljg56swsjva8"
   }
  },
  {
@@ -30680,20 +30713,20 @@
   "repo": "jamescherti/easysession.el",
   "unstable": {
    "version": [
-    20260715,
-    1819
+    20260807,
+    2229
    ],
-   "commit": "a722fad8a087b7036657dc22015d0fffbd63d893",
-   "sha256": "1yafwq7cqkxawd3f2jsvbj2z6vz29ypq2bmas37q8babby4knk1n"
+   "commit": "83a15da810f88d095b9e21619b70b6d801b0aac0",
+   "sha256": "0sgb29hq4ilnrllqcncfl3wc2v1hy7y3hdjwaq91ld4z1yw85njx"
   },
   "stable": {
    "version": [
     1,
     2,
-    5
+    6
    ],
-   "commit": "8a195693ccc144f48d7dedf50e136be9a76b437c",
-   "sha256": "0yakk0n7n7m9x847pbva2qf700aygyls1qpwcc1xxd53n87aigcm"
+   "commit": "83a15da810f88d095b9e21619b70b6d801b0aac0",
+   "sha256": "0sgb29hq4ilnrllqcncfl3wc2v1hy7y3hdjwaq91ld4z1yw85njx"
   }
  },
  {
@@ -30867,8 +30900,8 @@
   "repo": "editor-code-assistant/eca-emacs",
   "unstable": {
    "version": [
-    20260716,
-    1447
+    20260805,
+    1842
    ],
    "deps": [
     "compat",
@@ -30877,14 +30910,14 @@
     "markdown-mode",
     "s"
    ],
-   "commit": "005fbd8872ca23437e2c5e72f0f9c605bbc7360d",
-   "sha256": "1kzk07bkqdd8054441p30xj4aihh6a8b8d4q7pn1aqgk2iprld66"
+   "commit": "b96182186db24506f4343c772abb6cedb89abc46",
+   "sha256": "0ajsw5dl4fz59ncwyi86nx7fr9993llj00mxdlifc36lynmzcz2q"
   },
   "stable": {
    "version": [
     0,
-    9,
-    1
+    10,
+    0
    ],
    "deps": [
     "compat",
@@ -30893,8 +30926,8 @@
     "markdown-mode",
     "s"
    ],
-   "commit": "0e1c7b4e924d7d7d99720342e60483b6dda187a3",
-   "sha256": "053qqrwlrnaa306kq8fz9s2dlaavgd71frxikkyq7ph6gnj2p6wf"
+   "commit": "0d11063a9ba2d78961b9c7f1862ba82dc724d234",
+   "sha256": "0fjvwakl4zkl2yqi5m08dc4gxy93i870hr7lrzdaq7s8bwbiwxxx"
   }
  },
  {
@@ -30928,11 +30961,11 @@
   "repo": "benzanol/echo-bar.el",
   "unstable": {
    "version": [
-    20240601,
-    1744
+    20260723,
+    1521
    ],
-   "commit": "80f5a8bbd8ac848d4a69796c9568b4a55958e974",
-   "sha256": "1mpq8ha42lffzzwy0ib8vbb2dp9fgqnh112wfa1a6b3vh21wnxm8"
+   "commit": "25348c0220b58eea196ae79cab22e934817fdc89",
+   "sha256": "117bvdaf1r6wza30vjiarpqmx6ag8hknx5j2jjvg15i3s5d8isx8"
   }
  },
  {
@@ -31691,20 +31724,20 @@
   "repo": "egison/egison",
   "unstable": {
    "version": [
-    20260217,
-    1013
+    20260720,
+    1006
    ],
-   "commit": "448dc7ee9db1e2778261f295715fcb64496ba19e",
-   "sha256": "1jgv77v6wkbc8ixmifvwlc6izn9rkr8nnca7g9cbzzp4npys2d5n"
+   "commit": "cbd50c069e9b0791268a2a6bf136ea17f7f995fb",
+   "sha256": "1iyd25vfy6f9hwki6gs6diwrrxpchqiir4blcv6m36i95vibch2j"
   },
   "stable": {
    "version": [
     5,
-    0,
+    1,
     0
    ],
-   "commit": "3a5b520c6b5bc4a78523573d06e3be887e02d1dd",
-   "sha256": "04rk39z345wm8byrg0kk02d5l2i6vvjnmaa3h817kns1d3gsdk9s"
+   "commit": "cbd50c069e9b0791268a2a6bf136ea17f7f995fb",
+   "sha256": "1iyd25vfy6f9hwki6gs6diwrrxpchqiir4blcv6m36i95vibch2j"
   }
  },
  {
@@ -31993,11 +32026,11 @@
   "url": "https://forge.tedomum.net/hjuvi/eide.git",
   "unstable": {
    "version": [
-    20260319,
-    2023
+    20260723,
+    2036
    ],
-   "commit": "2e7abd954ffa496b3ed0029e60bd0e2ff49125ec",
-   "sha256": "08v0l663a5y43zcfdsjx8jjh62gbb66wmyfxddkpsm1iyhbsidfy"
+   "commit": "74448bb8c2e3674c3b9d332b250cd27a34850b67",
+   "sha256": "1mgch05nbkviy0205zsqp721xd0rdqdz881wicxh1wlicngpmnpb"
   },
   "stable": {
    "version": [
@@ -32130,16 +32163,16 @@
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20260707,
-    412
+    20260803,
+    155
    ],
    "deps": [
     "llm",
     "triples",
     "vui"
    ],
-   "commit": "f1401f4189143dcfce5cd7d68231462d7a8873ec",
-   "sha256": "0xr95r48i057pjkiai4dyr6wchv7ciq0h4g2rn1qrj88zcmxhx91"
+   "commit": "1cf54ac295fcf7bb74c93398ebbe4e1c5174a028",
+   "sha256": "0ppp10rhhd91zgf3h4brkbr628cswvpqzciarq2pvy73iizscb82"
   },
   "stable": {
    "version": [
@@ -33270,26 +33303,26 @@
   "repo": "emacs-elfeed/elfeed",
   "unstable": {
    "version": [
-    20260714,
-    920
+    20260805,
+    830
    ],
    "deps": [
     "compat"
    ],
-   "commit": "e18cbb8cc4bb08e1512571449623f5f03f43f94c",
-   "sha256": "1kbhzzf614dd8pz1s90vpqfx75dpv016z474i7l2rsq0an6xxb3s"
+   "commit": "2970e5d1aa2a6f5c4cb607e0b835b91a6bffec4f",
+   "sha256": "02clfww8kkrryr6lw7qk98mc2chhksqx2yz626liyybdmbxqdqnn"
   },
   "stable": {
    "version": [
     4,
     1,
-    0
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d08bb8e3d1e57f1b3941abcd8d141ac59315a5e4",
-   "sha256": "0r207pxip8s7h4lcmrbd98p1psrs5211byvj5501n8qdcdwn199s"
+   "commit": "fdf477f99fe1e152f7fbcb098fae1de00fa09efb",
+   "sha256": "0kbxpfg7v6aqakqn810czrk0hq12f004achy5iyghc6bx939gk11"
   }
  },
  {
@@ -33782,11 +33815,11 @@
   "repo": "ideasman42/emacs-elisp-autofmt",
   "unstable": {
    "version": [
-    20260611,
-    427
+    20260728,
+    2357
    ],
-   "commit": "fdae9054c55804def507cf7045c8460573d876a9",
-   "sha256": "1m43xcddswr7kl218w06rmix833jfhyr6car173ln00ggd5yvnf7"
+   "commit": "217f5486b1652d6a6afac1a9966aa6a92ab355d2",
+   "sha256": "1gdkrpccwq0dwyjgbaqisd8cd8sn45fgvq12va37pn7hafpgj95g"
   }
  },
  {
@@ -34188,8 +34221,8 @@
   "repo": "s-kostyaev/ellama",
   "unstable": {
    "version": [
-    20260712,
-    1716
+    20260720,
+    1655
    ],
    "deps": [
     "compat",
@@ -34198,13 +34231,13 @@
     "transient",
     "yaml"
    ],
-   "commit": "b00c307c97a2e447948a589fe591e3cad2d4b93a",
-   "sha256": "16nxq115s3b70y9gj5w1wn4ihq4wfczaripwnlb283sz3waygj9m"
+   "commit": "5d32a48a8d1797fec776ba56279dc99dd58f399a",
+   "sha256": "1q739dpljnn2wbkfnd9rckr3jfnjm17ib1y6l2jfyx0kbjm6xzbi"
   },
   "stable": {
    "version": [
     1,
-    30,
+    31,
     0
    ],
    "deps": [
@@ -34214,8 +34247,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "b00c307c97a2e447948a589fe591e3cad2d4b93a",
-   "sha256": "16nxq115s3b70y9gj5w1wn4ihq4wfczaripwnlb283sz3waygj9m"
+   "commit": "5d32a48a8d1797fec776ba56279dc99dd58f399a",
+   "sha256": "1q739dpljnn2wbkfnd9rckr3jfnjm17ib1y6l2jfyx0kbjm6xzbi"
   }
  },
  {
@@ -34468,11 +34501,11 @@
   "repo": "johanwk/elot",
   "unstable": {
    "version": [
-    20260709,
-    1716
+    20260804,
+    900
    ],
-   "commit": "d7e9b47207a16841bb5a08077e1dfcb47608f37f",
-   "sha256": "113nyv2w42mvmkkrfzxfdzsz0x57icwlfa62rmxcgxflizy2ff37"
+   "commit": "1c94cb4e961cbb1d79879d30f5ced6fd86945237",
+   "sha256": "1hrl3n2fl7rxr0bj7sa7rh658261pgc7mki9pip3fmhsxshcqgzk"
   },
   "stable": {
    "version": [
@@ -35943,15 +35976,15 @@
   "repo": "isamert/empv.el",
   "unstable": {
    "version": [
-    20260419,
-    1452
+    20260802,
+    1816
    ],
    "deps": [
     "compat",
     "s"
    ],
-   "commit": "7f8af0b41a83c36acf7fe826839c02ecbffa33fc",
-   "sha256": "09lyvhp719dq5lz1ljzgmpwy30pxlsbccx1kdlkzi26jlgqnki3s"
+   "commit": "5fc13f164592c9df6c846cce06874751ef6aad76",
+   "sha256": "1j86np9xlyx1pb7di2wbahdyah2f2mgpw9l2hmcx5p25y0agr340"
   },
   "stable": {
    "version": [
@@ -36452,8 +36485,8 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20260701,
-    1311
+    20260731,
+    2251
    ],
    "deps": [
     "closql",
@@ -36462,14 +36495,14 @@
     "emacsql",
     "llama"
    ],
-   "commit": "63bf2ab384c0f96f344492d151549c5b95b6830f",
-   "sha256": "0wbx78x1knmm64kvy1rhln8hdg3qj7yvvxdk9wbpx00r9s5kh6hh"
+   "commit": "a94d4b0ff889c20f059b9ac9848369741d115a96",
+   "sha256": "1dssk3lvzn6drdzccpf7h7psca4x0qf5bka379xnpf6ajm2dm50i"
   },
   "stable": {
    "version": [
     4,
     2,
-    2
+    3
    ],
    "deps": [
     "closql",
@@ -36478,8 +36511,8 @@
     "emacsql",
     "llama"
    ],
-   "commit": "63bf2ab384c0f96f344492d151549c5b95b6830f",
-   "sha256": "0wbx78x1knmm64kvy1rhln8hdg3qj7yvvxdk9wbpx00r9s5kh6hh"
+   "commit": "a94d4b0ff889c20f059b9ac9848369741d115a96",
+   "sha256": "1dssk3lvzn6drdzccpf7h7psca4x0qf5bka379xnpf6ajm2dm50i"
   }
  },
  {
@@ -36664,20 +36697,20 @@
   "repo": "alex-iam/epx",
   "unstable": {
    "version": [
-    20260306,
-    1300
+    20260805,
+    1957
    ],
-   "commit": "300aa795f6ff130b1a21aa637c1831b8aa866d6a",
-   "sha256": "1vm1hk5pkmkw5lw0y9qm10n84n0pzb8yx5ds6xngkyirdz3fkjc2"
+   "commit": "ef8cfb41bf2064c56a61cc0cf96c51f9cc008675",
+   "sha256": "1mblpr8j24sayxfdllj7rynmg7hs90xxs5j77cgahb192jx107bk"
   },
   "stable": {
    "version": [
     0,
     4,
-    0
+    1
    ],
-   "commit": "300aa795f6ff130b1a21aa637c1831b8aa866d6a",
-   "sha256": "1vm1hk5pkmkw5lw0y9qm10n84n0pzb8yx5ds6xngkyirdz3fkjc2"
+   "commit": "ef8cfb41bf2064c56a61cc0cf96c51f9cc008675",
+   "sha256": "1mblpr8j24sayxfdllj7rynmg7hs90xxs5j77cgahb192jx107bk"
   }
  },
  {
@@ -37208,20 +37241,20 @@
   "repo": "erlang/otp",
   "unstable": {
    "version": [
-    20260702,
-    800
+    20260803,
+    934
    ],
-   "commit": "40ea544c97aa8492596f35a88286ea80326510ec",
-   "sha256": "1h6gv5hakz0jw6b93c7kyadcqbgp1xai3svd18hcr9z67bxm8m3j"
+   "commit": "5cf5f9725452f4e1b6a4890e8ff0305d76924b98",
+   "sha256": "1274czaqwsyp6dzkncgi4gfp4nx237cyimb608ixg415lnnkxw7d"
   },
   "stable": {
    "version": [
     29,
     0,
-    3
+    5
    ],
-   "commit": "40ea544c97aa8492596f35a88286ea80326510ec",
-   "sha256": "1h6gv5hakz0jw6b93c7kyadcqbgp1xai3svd18hcr9z67bxm8m3j"
+   "commit": "5cf5f9725452f4e1b6a4890e8ff0305d76924b98",
+   "sha256": "1274czaqwsyp6dzkncgi4gfp4nx237cyimb608ixg415lnnkxw7d"
   }
  },
  {
@@ -38338,11 +38371,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20260526,
-    1432
+    20260723,
+    934
    ],
-   "commit": "da7d7dc1d2cf95760f56cb1763eb543c4dadaa0c",
-   "sha256": "0rma9cz44ajiwnbndmc8hqfn61gc6asj38fzd06nhyf2l39gqrcs"
+   "commit": "c3960e09f37550d300437c46ca03fb28975378a1",
+   "sha256": "0swg0f065zjpkr9rb57x2xvgyjhs2fp4fmkjrfhq6vqjs9gh5va3"
   },
   "stable": {
    "version": [
@@ -39013,16 +39046,16 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20260603,
-    654
+    20260728,
+    1438
    ],
    "deps": [
     "cl-lib",
     "goto-chg",
     "nadvice"
    ],
-   "commit": "3b678a221ee99cc6a95b01d7a3129ce5efc4c3da",
-   "sha256": "18hqjh4vz2pq40bvnrmshg1w5msq1b17l20vv5j6a76a2a7iqy8x"
+   "commit": "6a3e1ddd04ac504a016590940d0af2a3361b9efd",
+   "sha256": "00ygsks3apl4f5sd79cnk3lghmfr4x5n0cvpa3i60nz8akfisnvk"
   },
   "stable": {
    "version": [
@@ -39215,26 +39248,26 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20260719,
-    2207
+    20260729,
+    1654
    ],
    "deps": [
     "evil"
    ],
-   "commit": "03e1c04b398bc8948a21fac5f3baa4f70da1a350",
-   "sha256": "1b9nnnincpw5rvmqvlniy4hyq08vbdca9p40x0avr8r4scf7vzx2"
+   "commit": "fa8da0ebba4bbf2a84a78183420d8303179ef427",
+   "sha256": "07rqmz87159z0gq75i036v079fdws6x726na6sw37amd4lhqf87p"
   },
   "stable": {
    "version": [
     3,
     0,
-    0
+    1
    ],
    "deps": [
     "evil"
    ],
-   "commit": "29acaa81d2992d9c89a4b15ead917abb3af05228",
-   "sha256": "0j89w682394fq96jx0da8scl7n0pihp8gb23sg4frkdp2l8yvl3z"
+   "commit": "fa8da0ebba4bbf2a84a78183420d8303179ef427",
+   "sha256": "07rqmz87159z0gq75i036v079fdws6x726na6sw37amd4lhqf87p"
   }
  },
  {
@@ -39507,28 +39540,28 @@
   "repo": "dakra/ghostel",
   "unstable": {
    "version": [
-    20260713,
-    2022
+    20260804,
+    2129
    ],
    "deps": [
     "evil",
     "ghostel"
    ],
-   "commit": "2191afe3049fc785c6fd2b1ab6b826daf500ffbe",
-   "sha256": "1fyqpbpv62hs3hqai1j04x30miwdqkkpqfxdh4vbxc331fhrj4dx"
+   "commit": "dbd8878d64dc98be9b29ffba46d2417f77b8fddf",
+   "sha256": "12f6yf2l7m4k33ww7ccxyf3faf9kimcyjzw8dsagnsyc0sjbshy9"
   },
   "stable": {
    "version": [
     0,
-    44,
+    49,
     0
    ],
    "deps": [
     "evil",
     "ghostel"
    ],
-   "commit": "2191afe3049fc785c6fd2b1ab6b826daf500ffbe",
-   "sha256": "1fyqpbpv62hs3hqai1j04x30miwdqkkpqfxdh4vbxc331fhrj4dx"
+   "commit": "ccc371ba61213412954e785f5b472d84dbbf0d51",
+   "sha256": "0mpkjshh2mk5kz1bpq8bszib5n153cvmwv0wc74a3xp58cy6jwld"
   }
  },
  {
@@ -39706,14 +39739,14 @@
   "repo": "achyudh/evil-keypad",
   "unstable": {
    "version": [
-    20250731,
-    552
+    20260802,
+    18
    ],
    "deps": [
     "evil"
    ],
-   "commit": "f384b88180154f86bf70adf5f018faed6c68a509",
-   "sha256": "1n8bi6va7p56090z7r9444in72gqjgc65pnc5hg1qi361p6w76rc"
+   "commit": "0a9f3873d67ba7b9ab4281bcb6d000ec9a1dbd04",
+   "sha256": "0nxfrvdzinkhpdhq7m8nnhmm8q6igd3i5h92pmk6nh1l9yxnmx3p"
   },
   "stable": {
    "version": [
@@ -42141,11 +42174,11 @@
   "repo": "mscfd/emacs-f90-ts-mode",
   "unstable": {
    "version": [
-    20260717,
-    1000
+    20260807,
+    1211
    ],
-   "commit": "e4549d68501bdef06db615b8674a9bd9f1f70a9d",
-   "sha256": "1wyfzp02brpvrxnzkjf0jdscxx1nlglk2g00bw0g5qy6xp36pzbn"
+   "commit": "2d9a53a15e8cd391547fcbc28d0be2a278fc2e95",
+   "sha256": "183dbfk8g0zgjnzya9g9a7y8n548f2yv7nrp5gwcr3qd5i7krpw0"
   },
   "stable": {
    "version": [
@@ -42249,32 +42282,32 @@
  },
  {
   "ename": "faff-theme",
-  "commit": "0b35c169fe56a5612ff5a4242140f617fdcae14f",
+  "commit": "fa5bcc94cdf7786e9c675ba308b09d69aa0ce2b3",
   "sha256": "1dmwbkp94zsddy0brs3mkdjr09n69maw2mrdfhriqcdk56qpwp4g",
   "fetcher": "github",
   "repo": "WJCFerguson/emacs-faff-theme",
   "unstable": {
    "version": [
-    20260507,
-    114
+    20260803,
+    1446
    ],
    "deps": [
     "modus-themes"
    ],
-   "commit": "468d7d4fafc8f8fe8515ac0454561121619e1129",
-   "sha256": "0j1b5irhj9ijs504i0sa4i4jvd9n08cr8r2qr1l0l3mj5qlppy8k"
+   "commit": "374759dc41af124480d1ea383d8118f9010f58d2",
+   "sha256": "1q17pvr0rr2zfcljjgy6jbk3j50fi1l8ky69qrbbrfjf517r15ll"
   },
   "stable": {
    "version": [
     4,
     0,
-    4
+    6
    ],
    "deps": [
     "modus-themes"
    ],
-   "commit": "468d7d4fafc8f8fe8515ac0454561121619e1129",
-   "sha256": "0j1b5irhj9ijs504i0sa4i4jvd9n08cr8r2qr1l0l3mj5qlppy8k"
+   "commit": "374759dc41af124480d1ea383d8118f9010f58d2",
+   "sha256": "1q17pvr0rr2zfcljjgy6jbk3j50fi1l8ky69qrbbrfjf517r15ll"
   }
  },
  {
@@ -42361,11 +42394,11 @@
   "repo": "ideasman42/emacs-fancy-fill-paragraph",
   "unstable": {
    "version": [
-    20260615,
-    716
+    20260726,
+    526
    ],
-   "commit": "a3a2b880db857e8e55a4d20a87680c35d0325439",
-   "sha256": "0ky203nmvdz4nfl8acs7g3fzklcm1pynjz2z3kiqgyhhxn85f4p4"
+   "commit": "3af940b027a08a4a5e2d8fca157eb0377e2f40ff",
+   "sha256": "1p0qdgacw3ang642gla143wf3z9vvzs4zf0bvan4yh24ikz2idq3"
   }
  },
  {
@@ -42877,11 +42910,11 @@
   "repo": "technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20260704,
-    2353
+    20260726,
+    2034
    ],
-   "commit": "bbc28a629405de628880d8fb485fce23ff7fab69",
-   "sha256": "1rpyp660j9shlilxgwvc4i01qpmqyz3zy3dxk10dilw2g5n6dd0q"
+   "commit": "2cf12616455d5b042cca8394f3ceb70b138e3043",
+   "sha256": "14y6sgi75xz9l78h4pgvr09p9vikp7f0fjp5s6kwk03khhgp5axg"
   },
   "stable": {
    "version": [
@@ -43656,11 +43689,11 @@
   "repo": "mrkkrp/fix-input",
   "unstable": {
    "version": [
-    20230606,
-    1523
+    20260802,
+    956
    ],
-   "commit": "439c1ce8c0a66ecdee4a4b25a1b96197d926b1c3",
-   "sha256": "0ihrk5n4x6hls8v8x8ar9jrb7brkqnc8kd3k2gjrl12321vizif3"
+   "commit": "c68b830201e3910270f906cbe6784941aad6862b",
+   "sha256": "1nfajyxvgcxhjbw9qcavivpg1q4kkzn4xdqqnndrb3v51aac3s6r"
   },
   "stable": {
    "version": [
@@ -43703,14 +43736,14 @@
   "repo": "mrkkrp/fix-word",
   "unstable": {
    "version": [
-    20210319,
-    1414
+    20260802,
+    938
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "80cf4529915c34d2d39b4d3410781a19ef264e9f",
-   "sha256": "193bwcsj42w07aj8k32zl895yp0kw4rgrphn10dd81jv5411r6ij"
+   "commit": "e29889f9819488360b48237dfbf06ce2a75c01f5",
+   "sha256": "0i3vdagh2h4dlmmaj81n6fb9wzmqfirsb418abp6620hshgrk0m0"
   },
   "stable": {
    "version": [
@@ -44035,28 +44068,28 @@
   "repo": "plandes/flex-compile",
   "unstable": {
    "version": [
-    20260716,
-    2144
+    20260724,
+    34
    ],
    "deps": [
     "buffer-manage",
     "dash"
    ],
-   "commit": "0bd757312b0118ed55d3f4eefe4adca983f588ec",
-   "sha256": "1n71ll57wpfps1av89k63awhbhrg527anqxhgfiglswzba5970yg"
+   "commit": "c9f6b00d6da0192a52f17a0b9c2a8753d7bbced8",
+   "sha256": "12w7z6pc3k5y6cbaik1n4mn13r4r5bzzj54930nasfgrw9d4f5jq"
   },
   "stable": {
    "version": [
     1,
-    7,
-    1
+    8,
+    0
    ],
    "deps": [
     "buffer-manage",
     "dash"
    ],
-   "commit": "f15d23afabd03c39583b1a87dd847a91cb7bfe34",
-   "sha256": "0k1q4fmh43jwcl81v4qxr4s0azbikh6cnfa0ngs8g83ahrwdag76"
+   "commit": "c9f6b00d6da0192a52f17a0b9c2a8753d7bbced8",
+   "sha256": "12w7z6pc3k5y6cbaik1n4mn13r4r5bzzj54930nasfgrw9d4f5jq"
   }
  },
  {
@@ -44082,11 +44115,11 @@
   "repo": "kn66/flex-x",
   "unstable": {
    "version": [
-    20260713,
-    1220
+    20260807,
+    1156
    ],
-   "commit": "c5fba3d76b1eab42f9e524f0c48d6db61274aeb1",
-   "sha256": "1n4bgmd6hspc1jy8fsmscwazgahl5pqfdsp6ydya41rfhcbirbbh"
+   "commit": "905df04dd7abd4135e1c52a1fa209b49065c0080",
+   "sha256": "17ms4igpiwd3mhkg9bap7phngx9ip9j7bwbm680bxdnzwbd84g8r"
   }
  },
  {
@@ -44413,25 +44446,25 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20260720,
-    531
+    20260807,
+    1456
    ],
    "deps": [
     "seq"
    ],
-   "commit": "7e44b59718318abb4bf9732de2538f4e0281ce49",
-   "sha256": "1gr5b4n2ljmvd40a35g3xwsrkafg4rf4mfc294690kzh3y0lgmbz"
+   "commit": "bc950dea1570b2eb93c0ef08dc0c58080a575e11",
+   "sha256": "10jjlk1am8l4aydmswfjnfcrv34wg6lmlp2ynypldssgrj5iydpp"
   },
   "stable": {
    "version": [
-    37,
-    0
+    38,
+    3
    ],
    "deps": [
     "seq"
    ],
-   "commit": "af6b60fd544c29f68c731d709a066317b8ed0628",
-   "sha256": "0s2a7qzifz25231pzaq38j8sqnzjid0cxck91kgnazhhp4gdndl7"
+   "commit": "4414c198f1efe1015c7523119c7c29f152f7243d",
+   "sha256": "1micq9qcsp6c6j7x6wckg0im5ysbngz9418qi3xcvh3n6qfjgl2z"
   }
  },
  {
@@ -46024,26 +46057,26 @@
   "repo": "emacs-languagetool/flycheck-languagetool",
   "unstable": {
    "version": [
-    20260327,
-    1302
+    20260731,
+    1347
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "a53b3e509c63e82680843978694a1099ee3591eb",
-   "sha256": "1fhpkl6agrcjzz70i62nahpij94apw24675miqh795aqgzgm0w9w"
+   "commit": "28b376e4337c93149fb2620001afb284d739ce94",
+   "sha256": "030i40pxxvc036qqa9blcghr3jzqkg6xyy37a47xd0cyqb1vw7pj"
   },
   "stable": {
    "version": [
     0,
-    4,
-    2
+    5,
+    0
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "59dc7467425bda99aeb7fb16b4b0926070701d60",
-   "sha256": "133szna5vxczrgvap6lg1s3x0wm41dh3qdx7nryvfm912j5z6cyx"
+   "commit": "28b376e4337c93149fb2620001afb284d739ce94",
+   "sha256": "030i40pxxvc036qqa9blcghr3jzqkg6xyy37a47xd0cyqb1vw7pj"
   }
  },
  {
@@ -46139,14 +46172,14 @@
   "repo": "mmark-md/flycheck-mmark",
   "unstable": {
    "version": [
-    20190713,
-    1323
+    20260802,
+    952
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "c796a2f18884bfc2afeec1fb2060da0f4044ddee",
-   "sha256": "09q676m4izyr50c49rsk8dsq7bys227d782x9r2kdld0fr7c7hpd"
+   "commit": "e58e36bf4def70e8aa2928b76fa757dd63d869f7",
+   "sha256": "125bnz9g3yjb29rmblvqqsicrwkdjccbhjhfindwj5ymdi6h741k"
   },
   "stable": {
    "version": [
@@ -49094,6 +49127,26 @@
    "sha256": "0kxpy87f44gkfzrnhcrprca0irkpddpbw7wbrm4aidw0synpab91"
   }
  },
+ {
+  "ename": "fnm",
+  "commit": "815b8360b4dce984c15c6984b9a0545c141af79d",
+  "sha256": "1pwk6cvfxlj62sw9wfh8k3m5bw7n4i2hx3vbcynx0d6dv7931pgz",
+  "fetcher": "github",
+  "repo": "nhojb/fnm.el",
+  "unstable": {
+   "version": [
+    20260717,
+    1314
+   ],
+   "deps": [
+    "dash",
+    "f",
+    "s"
+   ],
+   "commit": "2bb4c5d287a3c2046b42f90db2cc8e889ea642d9",
+   "sha256": "0i6im1bnwsfkzvkr1zqmnj3s78lpgbcsd8y7ckz9iymf45qqrcv0"
+  }
+ },
  {
   "ename": "focus",
   "commit": "4e8f1217224514f9b048b7101c89e3b1a305821e",
@@ -49576,8 +49629,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20260701,
-    1425
+    20260731,
+    2255
    ],
    "deps": [
     "closql",
@@ -49591,14 +49644,14 @@
     "transient",
     "yaml"
    ],
-   "commit": "9628f76740aec9270e9fb31457ff4cb38d9f3f16",
-   "sha256": "1xmq50026z47imlwi6an50h2yp6b894m84kfq6bf4878qbfmfw2w"
+   "commit": "29f45d8f247079a1d8d2247efdacb5b50a3b1e51",
+   "sha256": "1j3kvhh77z7yw6zqxp1ban5n9x6iz5l5x5wfy8v3h3d3gzy1jnvv"
   },
   "stable": {
    "version": [
     0,
     6,
-    7
+    8
    ],
    "deps": [
     "closql",
@@ -49612,8 +49665,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "9628f76740aec9270e9fb31457ff4cb38d9f3f16",
-   "sha256": "1xmq50026z47imlwi6an50h2yp6b894m84kfq6bf4878qbfmfw2w"
+   "commit": "29f45d8f247079a1d8d2247efdacb5b50a3b1e51",
+   "sha256": "1j3kvhh77z7yw6zqxp1ban5n9x6iz5l5x5wfy8v3h3d3gzy1jnvv"
   }
  },
  {
@@ -50486,11 +50539,11 @@
   "repo": "bbatsov/fsharp-ts-mode",
   "unstable": {
    "version": [
-    20260624,
-    924
+    20260728,
+    827
    ],
-   "commit": "a7a4f0612456e992c5e3420b3296ed2c1d3c472c",
-   "sha256": "1zqw57r4gg2rwg8z2p3i2j73rybg3zmm5554s2xs6jf72zvn7mb5"
+   "commit": "07eb9306c82a133d6723346455f6be8e0a641ac1",
+   "sha256": "17kc73bpr12zgmnl69cv3lmpq9y8cbljb6wvhhk67p2w4yax1fqf"
   },
   "stable": {
    "version": [
@@ -51001,26 +51054,26 @@
   "repo": "jojojames/fzfa",
   "unstable": {
    "version": [
-    20260719,
-    1940
+    20260720,
+    2228
    ],
    "deps": [
     "fzf-native"
    ],
-   "commit": "427ff74d62abcd4ee1729d8743fde69cd1a722f9",
-   "sha256": "1jxdvhq92aa1z16s07zgy7hjkkz2ias153v4554pq2m0crav8h51"
+   "commit": "2f671bba99e227e9933d63ea36eb9d995012e805",
+   "sha256": "1jy705lfn8jpf5rhpq8cvmr2l7qrmfnnjwgs3l7y91i3w0y04zjk"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
    "deps": [
     "fzf-native"
    ],
-   "commit": "6737ba916ace7147eaa492fdbe950817beeecfd8",
-   "sha256": "1jxdvhq92aa1z16s07zgy7hjkkz2ias153v4554pq2m0crav8h51"
+   "commit": "96312c040acc8c1aed14e25762f92e8ef30d276b",
+   "sha256": "0n277vgzhp8sgw7xs8s9164xda2lp92bmhvnc1rasbd354zvgrfd"
   }
  },
  {
@@ -51196,11 +51249,11 @@
   "repo": "godotengine/emacs-gdscript-mode",
   "unstable": {
    "version": [
-    20260720,
-    923
+    20260728,
+    814
    ],
-   "commit": "5ea9bb0a2ee3b3845918084bbb422391dfcc852c",
-   "sha256": "1r2zps4x1228pz4v6q3536giiynzz0xz0r69nhmli9aqihg4nv62"
+   "commit": "2a7efd55946b61e0a3e40700db5c53ce3b8807b9",
+   "sha256": "17v1x4ays82rr01lbf5qlrx2d02347m81wwaiqp6bm8sjpzpysmn"
   },
   "stable": {
    "version": [
@@ -52128,26 +52181,26 @@
   "repo": "dakra/ghostel",
   "unstable": {
    "version": [
-    20260719,
-    2039
+    20260807,
+    2147
    ],
    "deps": [
     "compat"
    ],
-   "commit": "af41a8b461bbd353bdf07e27c73521aea7311151",
-   "sha256": "0ch7nh8l1aqlxjknbl5n56200fnvw76xrdfhjscy9c5298daglbd"
+   "commit": "037378b44ceedf1c8bf15e365fc62c7f5c92363d",
+   "sha256": "1ridc5d7qfjnmvd66imhlghwklj1m9xxw1y3vdn8zyf741rl6i87"
   },
   "stable": {
    "version": [
     0,
-    44,
+    49,
     0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2191afe3049fc785c6fd2b1ab6b826daf500ffbe",
-   "sha256": "1fyqpbpv62hs3hqai1j04x30miwdqkkpqfxdh4vbxc331fhrj4dx"
+   "commit": "ccc371ba61213412954e785f5b472d84dbbf0d51",
+   "sha256": "0mpkjshh2mk5kz1bpq8bszib5n153cvmwv0wc74a3xp58cy6jwld"
   }
  },
  {
@@ -52190,8 +52243,8 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20260701,
-    1318
+    20260731,
+    2254
    ],
    "deps": [
     "compat",
@@ -52199,14 +52252,14 @@
     "llama",
     "treepy"
    ],
-   "commit": "59d0b9b33e780d6cff5131886904ff26033dd2e6",
-   "sha256": "0xcdwm383907hxvxxdx0f1jk1ppdch2pai5csfl97wdzqdg278ah"
+   "commit": "cba5666d8b999e2733aefac369a4e0def3be7fc9",
+   "sha256": "082p22shcbs5xa4x1j145ns77avhm3pn2609mlshjnv0llnxrncq"
   },
   "stable": {
    "version": [
     5,
-    2,
-    2
+    3,
+    0
    ],
    "deps": [
     "compat",
@@ -52214,8 +52267,8 @@
     "llama",
     "treepy"
    ],
-   "commit": "59d0b9b33e780d6cff5131886904ff26033dd2e6",
-   "sha256": "0xcdwm383907hxvxxdx0f1jk1ppdch2pai5csfl97wdzqdg278ah"
+   "commit": "cba5666d8b999e2733aefac369a4e0def3be7fc9",
+   "sha256": "082p22shcbs5xa4x1j145ns77avhm3pn2609mlshjnv0llnxrncq"
   }
  },
  {
@@ -52878,11 +52931,11 @@
   "repo": "sshaw/git-link",
   "unstable": {
    "version": [
-    20260612,
-    337
+    20260723,
+    2213
    ],
-   "commit": "3870ae57408dc72ae2215b0056d6661e2c198e75",
-   "sha256": "0qlmmb1h4clg2967ia9mbrpawhmgj6lbzp6hcb5ihwr10msw7s04"
+   "commit": "ca01d013bd575710e2cd47001ee1ef6ee41667cf",
+   "sha256": "07s3skx9dz5dv7lpr0rbb6n558im9dq0s5z7icywlfmbidhdsxbz"
   },
   "stable": {
    "version": [
@@ -52980,16 +53033,16 @@
   "repo": "Jamie-Cui/git-overleaf.el",
   "unstable": {
    "version": [
-    20260713,
-    844
+    20260806,
+    1209
    ],
    "deps": [
     "magit-section",
     "webdriver",
     "websocket"
    ],
-   "commit": "2559016e1fac95889ba04a0ac9c59c85a267d176",
-   "sha256": "0vgzvi72gn4xjpc9xryjc3nningvsi9kg8qprflg0m8vp7ynkfgm"
+   "commit": "d1cafbd967981e6323d81e63d871247c8da8d62a",
+   "sha256": "0k15pvkfsf8zg8rwl1r4f7wnhc4za93c0j99dcxhlfxb4snig5w3"
   }
  },
  {
@@ -54144,10 +54197,10 @@
  },
  {
   "ename": "gnosis",
-  "commit": "90b5307cf4b65da92ccd761fa0063bd553ff3513",
-  "sha256": "0g3fp9185d56srf9h7axknb2zcf3vz72ld9spg5dvwqzvpzwpjqf",
+  "commit": "48cee1bec1b1709e30a7c2a57e478a72de287b77",
+  "sha256": "1sfqrzfa4gaf4rqr129imr67q20855rfhziaqvqqwdp9q4pdnqns",
   "fetcher": "git",
-  "url": "https://git.thanosapollo.org/gnosis",
+  "url": "https://git.thanosapollo.org/emacs-gnosis",
   "unstable": {
    "version": [
     20260507,
@@ -54294,11 +54347,11 @@
   "repo": "jmibanez/gnus-browse-url-in-article",
   "unstable": {
    "version": [
-    20260514,
-    2045
+    20260806,
+    2358
    ],
-   "commit": "45d1cbc7bcb55d25d215d4ae39bf6dedf357853a",
-   "sha256": "0dgcb6lcbhv10drxh1mzmgz1jax5xbgf6ja5iry5hm6drz4fd1pg"
+   "commit": "1fac4601d1222bca0e244f61fd0e6fba75cdbb0c",
+   "sha256": "1bn2wd5c1p11nagvi5n85827y5ix6s0lzcfdppzah0ksjl0r49ns"
   }
  },
  {
@@ -55962,15 +56015,15 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20260715,
-    1547
+    20260805,
+    313
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "8701e2bd80c5d2091ce2decef5d34d6fce4a3ada",
-   "sha256": "0sy58l4ixv01g7n9ybzcp7y3mhwm3p9353aj0wn46nharji4nca5"
+   "commit": "fc6963634af2f76a9909ad674e2c0b3f005e60b5",
+   "sha256": "1n90ar2frskbsp0nm54l9fl5l68a68a64s6ajxld2scyvdh1q360"
   },
   "stable": {
    "version": [
@@ -56934,6 +56987,36 @@
    "sha256": "0g2s3hyc8nhxc0ga33snvh2ybccapc9fc62giw496mzw2x75d3hp"
   }
  },
+ {
+  "ename": "grpclient",
+  "commit": "24cac0783c246d0375f12ac3d896f41eb7456504",
+  "sha256": "0i70jlvd6vr64gmqrhz6i5zc5blswkddq8sbgxkfr7j5f7qqsmqm",
+  "fetcher": "github",
+  "repo": "Prikaz98/grpclient.el",
+  "unstable": {
+   "version": [
+    20260727,
+    942
+   ],
+   "commit": "da91349b3b6eccfdf7d318dbea3a54b36d38552d",
+   "sha256": "1aq77gk9047cds9s9n3df1i5mjyj9p0x4r1gdsn56yxpbp1a15rq"
+  }
+ },
+ {
+  "ename": "gruber-darker-ayu-theme",
+  "commit": "d40270947dd97f612c9a6ff7f590dcb5e3af94a6",
+  "sha256": "0cy86cm3pifmb1578fhjm0g4934khqgb5f3scj9r93r13r2by4az",
+  "fetcher": "github",
+  "repo": "Hadi493/gruber-darker-ayu-theme",
+  "unstable": {
+   "version": [
+    20260720,
+    1152
+   ],
+   "commit": "205be6284bc409ce49c5b7e3d68c96bffe6278e2",
+   "sha256": "12nr8dhii1088b469q4l5jri07irmi92g3mxxs13nb90jcgb9mvh"
+  }
+ },
  {
   "ename": "gruber-darker-theme",
   "commit": "87ade74553c04cb9dcfe16d03f263cc6f1fed046",
@@ -57370,8 +57453,8 @@
   "repo": "guix/emacs-guix",
   "unstable": {
    "version": [
-    20260719,
-    1326
+    20260724,
+    1820
    ],
    "deps": [
     "bui",
@@ -57381,8 +57464,8 @@
     "magit-popup",
     "transient"
    ],
-   "commit": "5d41b59529548cca88c368fe7975856a49b50a7b",
-   "sha256": "00904i5kby3794lfyic80pqwbxk4v3a8p1v5v6wi59fzzpwz26kh"
+   "commit": "addac35e3fcb7a812b239c4aa76eada1743d0921",
+   "sha256": "0i0kcmhz65lriw5rzln1fng3645my3mrqk6wdkkfss1mlpjdayzn"
   },
   "stable": {
    "version": [
@@ -58624,15 +58707,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20260716,
-    1207
+    20260806,
+    957
    ],
    "deps": [
     "helm-core",
     "wfnames"
    ],
-   "commit": "0046ed9ab32d6fa3e60865e84b27cf62fe386b67",
-   "sha256": "0d7faxj2si3x76kmxfq2qnlhl85yrpmcgfnl2j6hybc2q402m6ni"
+   "commit": "a1b40f38d653d2a6ae48eb64d90818b0fcb386e5",
+   "sha256": "1ayazqc11ss31yarqainmdvz6zbaz4pyix56r3mkz7n1y48g32fn"
   },
   "stable": {
    "version": [
@@ -58807,15 +58890,15 @@
   "repo": "emacs-helm/helm-bbdb",
   "unstable": {
    "version": [
-    20260719,
-    1537
+    20260728,
+    2016
    ],
    "deps": [
     "bbdb",
     "helm"
    ],
-   "commit": "3eb99e36ed18ca2809594d165664af77a02d2bd0",
-   "sha256": "0s0rkzf8v135pjk409lbihz9b3wvr8dnjhqq98qris4rvvl0d67h"
+   "commit": "8d5e5e35af18d61870f00e06ce272d90d4006506",
+   "sha256": "14khcv02cg35s10rsilhs1g1vw87idp5d9sm6ngz899g5gmgvbr7"
   },
   "stable": {
    "version": [
@@ -59435,14 +59518,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20260618,
-    1908
+    20260720,
+    1307
    ],
    "deps": [
     "async"
    ],
-   "commit": "558427bf221a61014e25d1be3a29dbebad277973",
-   "sha256": "1brd3q69yfhw5dr0bwmlsjsjh9m32wdkr3llv6y7rx35bh4rhdf5"
+   "commit": "ab09703effe69217b97a2097ff3b8742bb39c6a3",
+   "sha256": "0ijn2r9smn210qga9b91h868x2xqn0myr0d8iy8rhh6871c429fx"
   },
   "stable": {
    "version": [
@@ -61639,15 +61722,15 @@
   "repo": "bbatsov/helm-projectile",
   "unstable": {
    "version": [
-    20260708,
-    1251
+    20260724,
+    27
    ],
    "deps": [
     "helm",
     "projectile"
    ],
-   "commit": "150ab7b669f7d3000718b73fa857dfe0ad641a97",
-   "sha256": "1s1pxi6f7v23fr7iax075wq6jkn3vrnasm2rjxmf781cjkjayk09"
+   "commit": "4dae1d072cc2650749846cfcab1f60686471cc45",
+   "sha256": "1smcgv7g94g3aksm089c555mjwhnbfdw2qb586v37xzm6jxfsb6n"
   },
   "stable": {
    "version": [
@@ -63985,11 +64068,11 @@
   "repo": "ideasman42/emacs-hl-indent-scope",
   "unstable": {
    "version": [
-    20260502,
-    926
+    20260726,
+    536
    ],
-   "commit": "538ddc0295727b11e20a9615a18d0f280bc0212a",
-   "sha256": "16v0cp3z655siniqz8x27xxyifs7jmpkb60gbjvs1yx36jg1k6zp"
+   "commit": "5e0e0d293231169b27c96d13cf2ccdf3b4d01353",
+   "sha256": "1rspm3lad3bnchk3378jx13xlzdqjwwwbslsxr6384i8hs0hdq75"
   }
  },
  {
@@ -64018,11 +64101,11 @@
   "repo": "ideasman42/emacs-hl-prog-extra",
   "unstable": {
    "version": [
-    20260502,
-    900
+    20260730,
+    1351
    ],
-   "commit": "2eac9eb5a428b23f87cfa1373f5f8fd634a72e48",
-   "sha256": "0raxwlqbp6587c5f68dd3xq12yxaq3g5cw9r3526vnmkzajxix1s"
+   "commit": "d7c857f3e18d2de83afe582412466dd1c8cbfa67",
+   "sha256": "14z4hh4d03z8xnssmi86d0qdma09srmb43sf7npll6i9s0jvnk67"
   }
  },
  {
@@ -64493,14 +64576,14 @@
   "repo": "kaorahi/howm",
   "unstable": {
    "version": [
-    20260101,
-    1342
+    20260726,
+    1112
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "7e49045c23749b61d8c93df68ad9502292fd61bc",
-   "sha256": "15l27c1xj0krkinjp1xgk7gl227g67xylfhwxxs5ymijgswpzvjn"
+   "commit": "0765a0ad0b9bac80cc739ee869fb986ed705a056",
+   "sha256": "0is549ndi9d8732xjyxn53frv9jq6vkzd678b0ypajvbf3pixkp8"
   },
   "stable": {
    "version": [
@@ -65156,20 +65239,20 @@
   "url": "https://git.savannah.gnu.org/git/hyperbole.git",
   "unstable": {
    "version": [
-    20260719,
-    1833
+    20260804,
+    1348
    ],
-   "commit": "a517c813cd40597a2f9ecb2370607147846e2125",
-   "sha256": "1ib3bb9p3r2kblf0pmxhdsw9f3rpxqkaprwdf8ydfmj8frhwmsyd"
+   "commit": "5e7da602760c64b75d62924e19a039ad48991a20",
+   "sha256": "1rnz9025nq300b0a1vqlqyaccbw8ipnnk3zdas525iz8g04ad4sq"
   },
   "stable": {
    "version": [
     9,
-    0,
-    1
+    1,
+    0
    ],
-   "commit": "b36debbea873c2360a6782abcce084f78c0c9ff2",
-   "sha256": "1z10mzsshgcnrhrclh34fkpb9q1s99vfy9g2yw6n296mpwrd7srm"
+   "commit": "28623572a52a9c7ed96c36438853ca8fd69064a1",
+   "sha256": "1j53ggszq2gyj6j7hlykg6lj7818xcrxa2phsyi52kg27llrzk83"
   }
  },
  {
@@ -65329,19 +65412,19 @@
   "repo": "precompute/hyperstitional-themes",
   "unstable": {
    "version": [
-    20260701,
-    1314
+    20260807,
+    2300
    ],
-   "commit": "18b5ee327f6e7e3d82fe3a274c351137e6e0cecd",
-   "sha256": "0qjp85836gv4kbq580xrqvdx92h4f0m0k2pyg8cw28nd1mwj85ma"
+   "commit": "adde296858f4c468008eb8ed92ccad416e7e0391",
+   "sha256": "0b14slfnjb8s38k1qz8bzsbnw930gn7h5451rkjh786dvlbql3n5"
   },
   "stable": {
    "version": [
     3,
-    5
+    6
    ],
-   "commit": "18b5ee327f6e7e3d82fe3a274c351137e6e0cecd",
-   "sha256": "0qjp85836gv4kbq580xrqvdx92h4f0m0k2pyg8cw28nd1mwj85ma"
+   "commit": "adde296858f4c468008eb8ed92ccad416e7e0391",
+   "sha256": "0b14slfnjb8s38k1qz8bzsbnw930gn7h5451rkjh786dvlbql3n5"
   }
  },
  {
@@ -66773,26 +66856,20 @@
   "repo": "petergardfjall/emacs-immaterial-theme",
   "unstable": {
    "version": [
-    20260315,
-    922
-   ],
-   "deps": [
-    "modus-themes"
+    20260802,
+    918
    ],
-   "commit": "0c8c8f44a76c6171723f7f4111d990b237349a13",
-   "sha256": "011xcz59zbk2bqih33fmlws18izr5hvh3ik2jvckvc4agyrj4dvc"
+   "commit": "1dcbade9c4b4dd1bb3c112f0f82c7bf9264036b2",
+   "sha256": "12jm09ymhkjygmlr7v0w1v0372rbgybcfh31als3kknkna1m0h09"
   },
   "stable": {
    "version": [
     0,
-    10,
+    11,
     0
    ],
-   "deps": [
-    "modus-themes"
-   ],
-   "commit": "c478e875d9949a0b8341fa146ea9a408997623f5",
-   "sha256": "0q3462vg46qp03ac870lvg6jl1ri3z9h7gd4b9kazfaj88n13p52"
+   "commit": "1dcbade9c4b4dd1bb3c112f0f82c7bf9264036b2",
+   "sha256": "12jm09ymhkjygmlr7v0w1v0372rbgybcfh31als3kknkna1m0h09"
   }
  },
  {
@@ -66985,11 +67062,11 @@
   "repo": "flashcode/impostman",
   "unstable": {
    "version": [
-    20260714,
-    1545
+    20260805,
+    1020
    ],
-   "commit": "afaeefd8db6e72cd3022821db5aa5e1b521549b3",
-   "sha256": "1kiwlws6m8pn42mdsq0v2077ikvj441fwwny112iqx3kkcjnpa0q"
+   "commit": "341e44c3586e83412782a8b35cc184693e5fdba7",
+   "sha256": "1kw9chswgxka51hlydvsclvj045kvdj2i1phif5v5znwb0jvakyh"
   },
   "stable": {
    "version": [
@@ -69951,20 +70028,20 @@
   "repo": "saulotoledo/java-agent-loader",
   "unstable": {
    "version": [
-    20260629,
-    1417
+    20260722,
+    1158
    ],
-   "commit": "54cbd7a6b613dc6ac2135ada9de47130e0665d3e",
-   "sha256": "1k0n25rsv5y7aadcbz9xmny4g111km2177q7x73p6bzk7k8cwqqc"
+   "commit": "2d3f4b23ef4fa3883d2397877ec62ff5fb2b94af",
+   "sha256": "0gkyf19aq7zvpk1d0sip1mq9h0p6fpl2azz036n0cm5986y8kiyk"
   },
   "stable": {
    "version": [
     2,
     0,
-    0
+    1
    ],
-   "commit": "54cbd7a6b613dc6ac2135ada9de47130e0665d3e",
-   "sha256": "1k0n25rsv5y7aadcbz9xmny4g111km2177q7x73p6bzk7k8cwqqc"
+   "commit": "2d3f4b23ef4fa3883d2397877ec62ff5fb2b94af",
+   "sha256": "0gkyf19aq7zvpk1d0sip1mq9h0p6fpl2azz036n0cm5986y8kiyk"
   }
  },
  {
@@ -70715,25 +70792,25 @@
   "repo": "minad/jinx",
   "unstable": {
    "version": [
-    20260519,
-    1041
+    20260806,
+    2028
    ],
    "deps": [
     "compat"
    ],
-   "commit": "987b9f90eb10df53c34c0f4972469875c1e93203",
-   "sha256": "0vb7vdv168wpn7pxcnkj2lqkc2y50ig7inr5l7z2mbx5xasgkb7y"
+   "commit": "e859caedcaec6c2d6f621dd90c2bcf56d2954c4d",
+   "sha256": "1kah7hrhz1aawhbr2326ndkib94iy30f834ca5fim5fwj7wbx2hi"
   },
   "stable": {
    "version": [
     2,
-    8
+    9
    ],
    "deps": [
     "compat"
    ],
-   "commit": "987b9f90eb10df53c34c0f4972469875c1e93203",
-   "sha256": "0vb7vdv168wpn7pxcnkj2lqkc2y50ig7inr5l7z2mbx5xasgkb7y"
+   "commit": "270866399c959a583caec0115d7dbc069f01ff29",
+   "sha256": "0f9v2ad198m3hpl0b511asy48zrg4id4i0sv7gmi28qd2sszf99z"
   }
  },
  {
@@ -73265,11 +73342,11 @@
   "repo": "emacsorphanage/keychain-environment",
   "unstable": {
    "version": [
-    20251123,
-    46
+    20260728,
+    1811
    ],
-   "commit": "d2fa34404fe3a58bd7e708e73b77be43f46eb4cc",
-   "sha256": "0di8lyqag0v7pb24nr4ixvfbb4vincqiqzq5sv2ab50glikmahvh"
+   "commit": "199f407f28f8f473790126a1149abba38e4b3164",
+   "sha256": "0xdy4ll0qs79gfzcdyadzm2kzbfrvx890advijjwikykcfdk9h7b"
   },
   "stable": {
    "version": [
@@ -73281,6 +73358,30 @@
    "sha256": "0wzs77nwal6apinc39d4arj3lralv2cb9aw9gkikk46fgk404hwj"
   }
  },
+ {
+  "ename": "keycoach",
+  "commit": "f59b85b4f31cf31e95842f9791db7b1a26442ce6",
+  "sha256": "06yhvwdvygbvjzc481f7gzhdy1g9yf1hcqs44ys0g2vkwila5yw2",
+  "fetcher": "github",
+  "repo": "mrcnski/keycoach",
+  "unstable": {
+   "version": [
+    20260802,
+    1523
+   ],
+   "commit": "8cdb38ebca3a69e3ea6658325fb252b846cb6da2",
+   "sha256": "1rpwjm6xiz418h6vs93fqmqylxacqj458cr0p4a1kd45q77q2b3z"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    1
+   ],
+   "commit": "01e8f77dce7f17c71d2bc4a16cd4fcc7f5ce7952",
+   "sha256": "1sk8ma9f440ly01v2x98bisz2qzlk90haczfv6s39wx0zpsz8hnc"
+  }
+ },
  {
   "ename": "keydef",
   "commit": "5f2a50f62475639af011c99c6cc38928b74b3b0a",
@@ -73687,11 +73788,11 @@
   "repo": "mrkkrp/kill-or-bury-alive",
   "unstable": {
    "version": [
-    20230606,
-    1503
+    20260802,
+    939
    ],
-   "commit": "16c393db6ad0c7e184af0a24d26b637e23543b1f",
-   "sha256": "0n3s5v3r57jwljipcyz042y7b8zk9f2y8wyr6nks8n9ymim29g50"
+   "commit": "0d69edb0148246b239d2c720ed8077cb4e797033",
+   "sha256": "1xsixhvh6chwsg54bacsvniqhj64bznsx84xc4bv2k3xdysiq90l"
   },
   "stable": {
    "version": [
@@ -73989,11 +74090,11 @@
   "repo": "gynamics/koishi-theme.el",
   "unstable": {
    "version": [
-    20260212,
-    1605
+    20260730,
+    1557
    ],
-   "commit": "e699d5181265981d28f1bd3c13446916c77aeb06",
-   "sha256": "110bxq56997srjmwpc8vb3jiblf3bgs8xc5585ksh6b9q1av1d3j"
+   "commit": "ce7463a8146157da1b2606bca325d0980ae912f8",
+   "sha256": "1sfbna4l3xfm9y62v3davgi370w25a3wkqd4l880lcm4na7nn7sk"
   }
  },
  {
@@ -74578,8 +74679,8 @@
   "repo": "isamert/lab.el",
   "unstable": {
    "version": [
-    20260715,
-    1437
+    20260804,
+    1909
    ],
    "deps": [
     "async-await",
@@ -74589,13 +74690,13 @@
     "request",
     "s"
    ],
-   "commit": "6a23522b5d451234d5f799caaef385bab7ff7df2",
-   "sha256": "0ki2w7p3wq5prb9aidg2qni5807rvjimrgy907cn338i9kpaiw8j"
+   "commit": "bde40714ebdf896d497dd0ebc8db6fc365c97f0c",
+   "sha256": "13g9rd1fpy2wnhrnkzp9zcfm6yia8fknb2l02nal0gkhfwp1pch4"
   },
   "stable": {
    "version": [
     3,
-    8,
+    9,
     0
    ],
    "deps": [
@@ -74606,8 +74707,8 @@
     "request",
     "s"
    ],
-   "commit": "2be6e50e75b4372337b77d0ae5563cb8cd671352",
-   "sha256": "1d0q7ssm9ynhd1da34by6a5zwbyzq20x8bqky9hf0fk28m9xpjjh"
+   "commit": "f072f8c0d674a9f3864e97e8fe6cae3766c98139",
+   "sha256": "12wdrak57pk51iymw076jwxjv9gsrb2d8pxi7pa9bzdggg22pil9"
   }
  },
  {
@@ -75707,11 +75808,11 @@
   "repo": "ledger/ledger-mode",
   "unstable": {
    "version": [
-    20260709,
-    1534
+    20260727,
+    518
    ],
-   "commit": "f7761ab7070e8c0c1cfb97e571ba81c3377a7447",
-   "sha256": "1qb4lrp5f2p1gcfrpbh86xcwggc8ffz62rq4lj6v4klyjyk52h2y"
+   "commit": "b0e71b7e9ee612ccb0b0e5f8bfefcfddb69ae861",
+   "sha256": "1izybqhsg4gl2jlp7xgbybazxxh96xgqc31f3l19244ppc73g2kr"
   },
   "stable": {
    "version": [
@@ -76110,10 +76211,10 @@
    "version": [
     2,
     2,
-    0
+    2
    ],
-   "commit": "716a6959e4f02d200273fdabb7e1900e0a4c6a8e",
-   "sha256": "1hjm1hy1s49gnxswp1hbl28pr1b8ghlghsixcasrh0ixam8l9fg3"
+   "commit": "dae7489ebf9588e5f746a34cd4f8ff83d1469eef",
+   "sha256": "000y4l9fxd69d2f9g6yxpqhr2v7a790n1gk9vfzgsnmhxxd27dcj"
   }
  },
  {
@@ -76423,19 +76524,20 @@
   "repo": "mickeynp/ligature.el",
   "unstable": {
    "version": [
-    20260714,
-    655
+    20260723,
+    1509
    ],
-   "commit": "5ef919d3e3e2cf2c4622cbea28e429b29e86fc97",
-   "sha256": "1pjq8bka1ppfvijhlv55bzk3rf0xdm10jy4sfslzb4094lvdd3w1"
+   "commit": "b68eb47c5a29b74c8769e05eae6f5ee6a667f8b3",
+   "sha256": "0n58fjsdcrrxrp9ykkp1adhvbclqidh701xymb346b64a1d60aqn"
   },
   "stable": {
    "version": [
     1,
+    0,
     0
    ],
-   "commit": "b732c7c57d06bda30d31fa6b52758a94490d0710",
-   "sha256": "0c3wgcgvk0wxk3dwgpl7y7w0y14z68qkcck099x42qsxix57amjw"
+   "commit": "117c9e617350a55afef4848a55219c6c00ec3178",
+   "sha256": "0n58fjsdcrrxrp9ykkp1adhvbclqidh701xymb346b64a1d60aqn"
   }
  },
  {
@@ -76599,11 +76701,11 @@
   "repo": "martianh/lingva.el",
   "unstable": {
    "version": [
-    20250208,
-    753
+    20260805,
+    1230
    ],
-   "commit": "de11bdbd90c73106ce272e60ac030d2a9a2d5f5b",
-   "sha256": "0j534kxn00iyfvv8lghf3dzmsmhqw7svfxam4yyw3jrgbj4kjgas"
+   "commit": "36a41d234f2d803a522365c753d646ca5342acc7",
+   "sha256": "05db3q6kjd10z932j6bs36x7yrkgvmskh354v2qz7nfdmmxgd4qg"
   }
  },
  {
@@ -76839,26 +76941,26 @@
   "repo": "ryukinix/lisp-chat",
   "unstable": {
    "version": [
-    20260425,
-    1217
+    20260722,
+    115
    ],
    "deps": [
     "websocket"
    ],
-   "commit": "066f2a5d4ca2ff50f6a0a1413182e08f17040e3a",
-   "sha256": "0qqnn5pb7qghn3ryrixjzgb9vabgm96n10l189j9izr5zfzg194f"
+   "commit": "e54265d278af3de1ca6bc895e7b0ebde82c5b5fc",
+   "sha256": "05jzdww2q2ak7xsnri7vgf4crxizajphddf5d1qkh6kxs1lwhk92"
   },
   "stable": {
    "version": [
     0,
-    9,
-    1
+    10,
+    0
    ],
    "deps": [
     "websocket"
    ],
-   "commit": "066f2a5d4ca2ff50f6a0a1413182e08f17040e3a",
-   "sha256": "0qqnn5pb7qghn3ryrixjzgb9vabgm96n10l189j9izr5zfzg194f"
+   "commit": "e54265d278af3de1ca6bc895e7b0ebde82c5b5fc",
+   "sha256": "05jzdww2q2ak7xsnri7vgf4crxizajphddf5d1qkh6kxs1lwhk92"
   }
  },
  {
@@ -77346,11 +77448,11 @@
   "repo": "jingtaozf/literate-elisp",
   "unstable": {
    "version": [
-    20260621,
-    1253
+    20260729,
+    513
    ],
-   "commit": "6cbe22aab87886cf61c4866653e24ebdb88b1523",
-   "sha256": "0xaz583wvk6510027kp73p7swkdi8z7929k8p0jmpav2x5n1207d"
+   "commit": "9fcfe78b9bf8a7cfc85ef2074f72a49e8ea6d2b7",
+   "sha256": "07ijfbs7r22dizfkjnls9amq4k9i898s5mngrllkyn1l961grk36"
   },
   "stable": {
    "version": [
@@ -78298,8 +78400,8 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20260704,
-    1904
+    20260722,
+    144
    ],
    "deps": [
     "compat",
@@ -78307,8 +78409,8 @@
     "seq",
     "stream"
    ],
-   "commit": "838e1f5d38281dde54efbf61142267224e78e494",
-   "sha256": "18hmdlv95kl2q04b8xrvs3jrqf9kpg7p9gp9p938z416ljzja5r0"
+   "commit": "d33417ff4ff436a221eb10c73c283c9c2af3cde1",
+   "sha256": "1avb2c0dzki9yphhxbw655ara3fkz6zi5ybv33ylrqlzfb9jlz3c"
   },
   "stable": {
    "version": [
@@ -79758,14 +79860,14 @@
   "repo": "kmontag/macher",
   "unstable": {
    "version": [
-    20260718,
-    1815
+    20260726,
+    1942
    ],
    "deps": [
     "gptel"
    ],
-   "commit": "b6e51cb9a01c87e36d8920d947ed171bf21c8287",
-   "sha256": "1wxa7zkwj9c8h6qq61wr36c54fq8kabhp47ij6d7b659cc9bhwbz"
+   "commit": "fe3622449d73d5404cd34d3e5cdc3419c624b81e",
+   "sha256": "0xj41h78278sz8wsa3ks5dl0aqxaln5nj3y4avs4aswm5w7skkl7"
   },
   "stable": {
    "version": [
@@ -79961,30 +80063,30 @@
   "repo": "reinierkof/magik-company",
   "unstable": {
    "version": [
-    20250922,
-    1311
+    20260724,
+    714
    ],
    "deps": [
     "company",
     "magik-mode",
     "yasnippet"
    ],
-   "commit": "f11e7054fc9038ab34eae1702bbc0fb30fa34246",
-   "sha256": "1a5bmh45xqixyv59m9sb5604ji7zdc728linwm5s36zgvdssqpi0"
+   "commit": "959c0030a4fffbad61013394492ba42ca46e3180",
+   "sha256": "0kimcq78crbl2brz58yw5mc0jh3vzb8pcwk2ahx8j0vaha8mnz4n"
   },
   "stable": {
    "version": [
     1,
     1,
-    1
+    2
    ],
    "deps": [
     "company",
     "magik-mode",
     "yasnippet"
    ],
-   "commit": "f11e7054fc9038ab34eae1702bbc0fb30fa34246",
-   "sha256": "1a5bmh45xqixyv59m9sb5604ji7zdc728linwm5s36zgvdssqpi0"
+   "commit": "959c0030a4fffbad61013394492ba42ca46e3180",
+   "sha256": "0kimcq78crbl2brz58yw5mc0jh3vzb8pcwk2ahx8j0vaha8mnz4n"
   }
  },
  {
@@ -79995,15 +80097,15 @@
   "repo": "roadrunner1776/magik",
   "unstable": {
    "version": [
-    20260706,
-    1226
+    20260731,
+    648
    ],
    "deps": [
     "compat",
     "yasnippet"
    ],
-   "commit": "ed8e8dce0e7bb552beda9649790b8ff9a6e1ae3b",
-   "sha256": "0pij6wn1m1pvdg16plls6z64jhffq95clwsdkci1gzall0ddm7dj"
+   "commit": "6b03728ad53e30dd686aa710bba7c4be211ab348",
+   "sha256": "13a81d6sbaiswickdg8qmb4l53cwb2cslpc7l7vpf6srfw74cjl8"
   },
   "stable": {
    "version": [
@@ -80027,8 +80129,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20260719,
-    948
+    20260808,
+    323
    ],
    "deps": [
     "compat",
@@ -80039,13 +80141,13 @@
     "transient",
     "with-editor"
    ],
-   "commit": "0988e1564bbe5a08f876fa0d78eb9d587c704121",
-   "sha256": "0rnk6kd0q8wmm1n96pvd3qkc7hwkq771vs20qqpcbb9mwqg2faaw"
+   "commit": "b1742562074e794348bdc56da838ac9d3ae40364",
+   "sha256": "0b144dclh5bff2n2cmkjgx5p4z4nl6jv0kwk2mwb4w5vpbrhffsi"
   },
   "stable": {
    "version": [
     4,
-    6,
+    7,
     0
    ],
    "deps": [
@@ -80057,8 +80159,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "b6c512597fd66abe69883a058a2d13bcea76bf33",
-   "sha256": "0pfx2rkxpfkyfwaz759q9b1yjd8vdwgf5jbrix5i1y06i54rnazr"
+   "commit": "67f203853e74e926e2c99f60ed508840714f7ced",
+   "sha256": "0a2b0jfgsvkbg9i5k2q8i1xhrwwmqrb1yqag7mcpvzi95zcqmv4a"
   }
  },
  {
@@ -80488,15 +80590,15 @@
   "repo": "Ailrun/magit-lfs",
   "unstable": {
    "version": [
-    20221031,
-    1447
+    20260807,
+    659
    ],
    "deps": [
     "dash",
     "magit"
    ],
-   "commit": "cd9f46e1840270be27e2c2d9dcf036ff0781f66d",
-   "sha256": "0psnyxrc7fy2vng81mak0ji7kw58ly01frzr5z2xpj08hxx16b3c"
+   "commit": "266d9fecd661f09bedd1a7433a49727b4bdb0337",
+   "sha256": "1ykqskra1428dzlgd94ad36jbcwnlnyd7fk6i748gi0mxw2k89qy"
   },
   "stable": {
    "version": [
@@ -80723,8 +80825,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20260709,
-    950
+    20260731,
+    2248
    ],
    "deps": [
     "compat",
@@ -80732,13 +80834,13 @@
     "llama",
     "seq"
    ],
-   "commit": "cf9d129d3612c7a900a82263951310b186860834",
-   "sha256": "1ddh1s34ibd25wkyi85054dkcpz3l3xb37pinkpvx7vgsq80m90s"
+   "commit": "67f203853e74e926e2c99f60ed508840714f7ced",
+   "sha256": "0a2b0jfgsvkbg9i5k2q8i1xhrwwmqrb1yqag7mcpvzi95zcqmv4a"
   },
   "stable": {
    "version": [
     4,
-    6,
+    7,
     0
    ],
    "deps": [
@@ -80747,8 +80849,8 @@
     "llama",
     "seq"
    ],
-   "commit": "b6c512597fd66abe69883a058a2d13bcea76bf33",
-   "sha256": "0pfx2rkxpfkyfwaz759q9b1yjd8vdwgf5jbrix5i1y06i54rnazr"
+   "commit": "67f203853e74e926e2c99f60ed508840714f7ced",
+   "sha256": "0a2b0jfgsvkbg9i5k2q8i1xhrwwmqrb1yqag7mcpvzi95zcqmv4a"
   }
  },
  {
@@ -81004,15 +81106,16 @@
   "repo": "hrishikeshs/magnus",
   "unstable": {
    "version": [
-    20260711,
-    945
+    20260807,
+    630
    ],
    "deps": [
+    "magit-section",
     "transient",
     "vterm"
    ],
-   "commit": "0939004f0bf00021246b8fb62fc5e8939b8d98da",
-   "sha256": "1k921pisal7qzv7j1dd0cynx1gr6nv539hr0y35mspmvk40bihqb"
+   "commit": "18b7424fde49fd0257964065ff07841f6e21dec6",
+   "sha256": "14g91ph0j48nnn4s1r3a6yri35iq0drvrslxs3rlb1slm3zsmll2"
   }
  },
  {
@@ -81137,16 +81240,16 @@
   "repo": "Olivia5k/makefile-executor.el",
   "unstable": {
    "version": [
-    20260716,
-    1302
+    20260722,
+    1556
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "b22e10f528def19da9b1575546f62693555e6b22",
-   "sha256": "0h9214mg9mfmpmyrya1fqa5hs4a67mv0fk2z8mp8r68p8i4w2jw8"
+   "commit": "6514a34f21ffba5746cb0c7b3148bc656fd7c811",
+   "sha256": "13yi5wvg41gyvqwmd9p69jfdsj4qnk976kb56gams0q7c3fnhd2c"
   }
  },
  {
@@ -81495,14 +81598,14 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20260519,
-    1044
+    20260724,
+    810
    ],
    "deps": [
     "compat"
    ],
-   "commit": "feb66c02bbd88dba867cdd92b94fe24279ed578a",
-   "sha256": "11w1avjwqbv1pbsvhlw3vrc7ka41nmgaqa90zjvfgf69z46ycgsx"
+   "commit": "10b170ad8006bad535599e5b3e007e643e34345a",
+   "sha256": "1yp0f8nmh6xrb837f3r2gr68av798z77qvi9dymidvx952mz3np7"
   },
   "stable": {
    "version": [
@@ -81685,11 +81788,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20260425,
-    954
+    20260722,
+    40
    ],
-   "commit": "1f72cefa6a4b759f90e335e4908725a721b17ad9",
-   "sha256": "100dwx61v5n07i04r9gh9s9c29v1d59lqrqnk88x0v9z9jjpvgnq"
+   "commit": "f441e8bc9951e73b12c61e9198658488dd8e86e1",
+   "sha256": "0a62zhrzq33nrpbvxmlgz6s22fa9dhph5w54n43qs7sjzm5sf2f0"
   },
   "stable": {
    "version": [
@@ -81793,11 +81896,11 @@
   "repo": "dnouri/markdown-table-wrap",
   "unstable": {
    "version": [
-    20260318,
-    1614
+    20260806,
+    1014
    ],
-   "commit": "afc8214c6a2109891c5adf5ee7f75b8d8a2c4a35",
-   "sha256": "0n21p6r3bdnpj611m79qlipr54rwk3sbg2bqqcybb9qnx8sfwl3g"
+   "commit": "f846b77d13f34fba57c80214c1a61e00c94048a3",
+   "sha256": "1km84gasd0rl8lfz7y33jn757pdgb1a32g3b28dyd27922rznhrh"
   },
   "stable": {
    "version": [
@@ -82727,11 +82830,11 @@
   "repo": "ideasman42/emacs-meep",
   "unstable": {
    "version": [
-    20260716,
-    112
+    20260808,
+    300
    ],
-   "commit": "8ddd6a5b61e295e9e423708e66f28e12c6199c8b",
-   "sha256": "05xw0c03h90kn6chilin6rr8wdqfkbsvcplcl9sz2ni8rx7mssm7"
+   "commit": "8782f2d2f39ebd06958ebe144fa33e08f9699c20",
+   "sha256": "1vf5dqv1zi5yq26i410vcx8jz5fi9hh7b9dwwvavlywn83hc7p7i"
   }
  },
  {
@@ -83482,11 +83585,11 @@
   "repo": "kazu-yamamoto/Mew",
   "unstable": {
    "version": [
-    20260707,
-    2341
+    20260806,
+    448
    ],
-   "commit": "880d4af5cadadfa3b0348c340f187aa45c0a870c",
-   "sha256": "0sl6w556znxgxy4j0simmn3kgrh0w81aspnqh00yd7iqwcf9yllw"
+   "commit": "29b779c9b0fabae92a75cee72c54701a75f43e12",
+   "sha256": "0i037rn7s71dljwcmwqbckrc64fraw7mmxxhw5507h81ki3ylbdm"
   },
   "stable": {
    "version": [
@@ -84233,28 +84336,28 @@
   "repo": "milanglacier/minuet-ai.el",
   "unstable": {
    "version": [
-    20260519,
-    111
+    20260807,
+    700
    ],
    "deps": [
     "dash",
     "plz"
    ],
-   "commit": "13fb314a795951b9190c53c59ef281abf7a2cb4f",
-   "sha256": "13maiy40n4sgmwwp83xc4pwgmdv0jd1j7ca75cna9swqq28dmfgi"
+   "commit": "dd3f6191fca5d011f1d1b119058f05ed3086a220",
+   "sha256": "1dw2i7w91vwn2kffl7gf9sgiwazf9gx9361iwdw35acw03kpzk6s"
   },
   "stable": {
    "version": [
     0,
-    8,
+    9,
     0
    ],
    "deps": [
     "dash",
     "plz"
    ],
-   "commit": "13fb314a795951b9190c53c59ef281abf7a2cb4f",
-   "sha256": "13maiy40n4sgmwwp83xc4pwgmdv0jd1j7ca75cna9swqq28dmfgi"
+   "commit": "d83e647b0a4e35b79dec4d879e280dc17bb809c8",
+   "sha256": "0vdk4c0zh3957gsq7630wir0xn92rbn32bvcg7fy0wqkqddfjsys"
   }
  },
  {
@@ -84430,20 +84533,20 @@
   "repo": "jdtsmith/mlscroll",
   "unstable": {
    "version": [
-    20260703,
-    1544
+    20260720,
+    1621
    ],
-   "commit": "ff698fbbfc3b7c5775944bdff2da0acfb697d162",
-   "sha256": "197k737a3dxfjakj4lzf09sasjd46nq7dk5c78bbjlzbjdpg3r53"
+   "commit": "5a7cfed411cc5f8d8894dcbd989fd5c81ebcf8a8",
+   "sha256": "0i3nh7jbqb2xrgfbgnmzswsb183rwl9bprcg14wqpj56h5z3xk7h"
   },
   "stable": {
    "version": [
     0,
     2,
-    4
+    5
    ],
-   "commit": "ff698fbbfc3b7c5775944bdff2da0acfb697d162",
-   "sha256": "197k737a3dxfjakj4lzf09sasjd46nq7dk5c78bbjlzbjdpg3r53"
+   "commit": "5a7cfed411cc5f8d8894dcbd989fd5c81ebcf8a8",
+   "sha256": "0i3nh7jbqb2xrgfbgnmzswsb183rwl9bprcg14wqpj56h5z3xk7h"
   }
  },
  {
@@ -84752,11 +84855,11 @@
   "repo": "mrkkrp/modalka",
   "unstable": {
    "version": [
-    20260321,
-    729
+    20260802,
+    936
    ],
-   "commit": "2de5bedc764e318b44dda5e9b70a234432245011",
-   "sha256": "00n2a4k652g8grs8iliq807z5skf1rdlbk5aahfilw9lj98c3y2z"
+   "commit": "85d0901645982238341ba94b7c14439825dd95b5",
+   "sha256": "0g1s2k22jzfb1namjpnz9ijbbi5rbdx5s0n09j5jr2flw8jixwvi"
   },
   "stable": {
    "version": [
@@ -85046,11 +85149,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20260717,
-    1109
+    20260730,
+    719
    ],
-   "commit": "e81c3c6ce3cdeb02266487a6fc1461cb9194c70e",
-   "sha256": "0y7c8dk5m8nn05s0gazpipvhmadn493clx7hr0dfm54cd767bz8d"
+   "commit": "75aa3fa79efd04ddf7980a1d3ec0cef6e4f4af90",
+   "sha256": "1swik3x9gq6yyzmdyqm61rwj7jrdfpm5df1hv0k9m7d5dhzgf98y"
   },
   "stable": {
    "version": [
@@ -86970,14 +87073,14 @@
   "repo": "zzkt/metabrainz",
   "unstable": {
    "version": [
-    20260711,
-    830
+    20260803,
+    342
    ],
    "deps": [
     "musicbrainz"
    ],
-   "commit": "6c699a9c1a8b9292a732ae1bd662b021fcd8d8b8",
-   "sha256": "0xnx60g9l523k5ckx97bv1h3n472da268acl20nq6158w7zh6ni0"
+   "commit": "47f290b3901e30e1ae93c0f7d8b4598defe285bf",
+   "sha256": "0fprbl3l0rkks3w3dlp3xk51pxx9ygmnj8n34jf8xji34znhb1fz"
   }
  },
  {
@@ -87368,11 +87471,11 @@
   "repo": "LuciusChen/mysql.el",
   "unstable": {
    "version": [
-    20260716,
-    1425
+    20260726,
+    1544
    ],
-   "commit": "af030703c54004d28794c9b259d8fa6c7eaeec19",
-   "sha256": "0piq2xb93x7hviip5hyaj7vfgrcwrkd190hydlwvsg1j2sw9y3na"
+   "commit": "c1c813d65ef4a3d9647441b57600b8fba14f826b",
+   "sha256": "1dgfqlm8vd0hjmwf67cr4lqmw659dqqiy5sw2skfnjymjbwvgqy3"
   }
  },
  {
@@ -88209,11 +88312,11 @@
   "repo": "rainstormstudio/nerd-icons.el",
   "unstable": {
    "version": [
-    20260710,
-    1627
+    20260805,
+    635
    ],
-   "commit": "674909974637ff0ec2b5ebf43f9a8aefa35d93e9",
-   "sha256": "14rd0nj7v29mq78gvmsqys650fz1q44hqk6ymhlr380wjhsx8jpx"
+   "commit": "1e75075e323dedaf9f2fd5837082c60a2d0dfae3",
+   "sha256": "1rzj4qxz0swq174y9hyvsv371k6ny3kpgrfzqb7mrgncl4iz5l9f"
   },
   "stable": {
    "version": [
@@ -88864,20 +88967,20 @@
   "repo": "mrcnski/nimbus-theme",
   "unstable": {
    "version": [
-    20260719,
-    1540
+    20260731,
+    2006
    ],
-   "commit": "d755926ec6984207f63733a0fa9612954b350c34",
-   "sha256": "1vc0c3pdcrqqizf7v3nlg6dhljwsb4vycncspx9qfi1znr8cw56d"
+   "commit": "0ac57f2facb5580902d2c2cbf4b17231e18c8781",
+   "sha256": "0587dz95vg313jj2i3anklfcsg701zbnc9mpp4w8c711fqrg7d9s"
   },
   "stable": {
    "version": [
     1,
-    4,
+    5,
     0
    ],
-   "commit": "d8544f963463d9d2e6ae3b701c1538064d57c6df",
-   "sha256": "1adkbhs2yrmhi6nh30c2dsiamh5wd3ibg31nl4f2qyc00cpzs40j"
+   "commit": "0ac57f2facb5580902d2c2cbf4b17231e18c8781",
+   "sha256": "0587dz95vg313jj2i3anklfcsg701zbnc9mpp4w8c711fqrg7d9s"
   }
  },
  {
@@ -89350,26 +89453,26 @@
   "repo": "emacscollective/no-littering",
   "unstable": {
    "version": [
-    20260706,
-    850
+    20260731,
+    2241
    ],
    "deps": [
     "compat"
    ],
-   "commit": "fa0801e5a1135cdb5ba525869f578cea87e8db0e",
-   "sha256": "10mamnnayfxwa1x5ibyks8i684bhqzq6k24askzdi3galc31gpdh"
+   "commit": "c949f327f417734005203769673e6f925877fa88",
+   "sha256": "1a6dc7myc6j50pf0gx7wqs41hwr34mcq1r6cp6x94rn15wcfrz9z"
   },
   "stable": {
    "version": [
     1,
-    8,
-    9
+    9,
+    0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "719c2a3773419ebc92a06e61b0fb26f6d64e750e",
-   "sha256": "1ydqwg77k8f67fa8dnmxxcg4nyyrcm459h1553j15fm1bjw0af0v"
+   "commit": "c949f327f417734005203769673e6f925877fa88",
+   "sha256": "1a6dc7myc6j50pf0gx7wqs41hwr34mcq1r6cp6x94rn15wcfrz9z"
   }
  },
  {
@@ -90118,6 +90221,36 @@
    "sha256": "16z33vg8jf0114l7g3h0ix8kjnb3ziqircpdwa1w21ykk3sczhq9"
   }
  },
+ {
+  "ename": "now-playing",
+  "commit": "8e9afb67617c90c2b387afa48ebac90b78dfadfc",
+  "sha256": "1jlxqy1mikxd5rhlyjanmh3bgh0k5n1w2zrbmf389h0yfqzspsgp",
+  "fetcher": "github",
+  "repo": "kickingvegas/now-playing",
+  "unstable": {
+   "version": [
+    20260806,
+    1537
+   ],
+   "deps": [
+    "transient"
+   ],
+   "commit": "5b9776a84eb8dfdc3485565b7e15b9138e4aacaf",
+   "sha256": "045q9yizhxadw0mrg219a6hdkqkd2d47xwzpir8d7q3z75d8pry8"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    1
+   ],
+   "deps": [
+    "transient"
+   ],
+   "commit": "5b9776a84eb8dfdc3485565b7e15b9138e4aacaf",
+   "sha256": "045q9yizhxadw0mrg219a6hdkqkd2d47xwzpir8d7q3z75d8pry8"
+  }
+ },
  {
   "ename": "noxml-fold",
   "commit": "13d2af88b292293cb5ab50819c63acfe936630c8",
@@ -90339,6 +90472,21 @@
    "sha256": "0i636xql6s9fg9ggs5a1j70bsn6qgabdhqdic8vmxy1sjggiv2g7"
   }
  },
+ {
+  "ename": "nu-ts-mode",
+  "commit": "02288397f1214c8d83555c4bb31dd53c5de29218",
+  "sha256": "0dk6kaafvnbgjw7hmjf2fw6aylgawam4yl5lp3kaww4x20kc6aaa",
+  "fetcher": "github",
+  "repo": "ItsOleks/nu-ts-mode",
+  "unstable": {
+   "version": [
+    20260721,
+    1414
+   ],
+   "commit": "088c09c86bb1cfb04329828922b893bcfff308bd",
+   "sha256": "1j98amyh5q1av618v55zsapl0d0a0di3zwjfbqbvcsia2hwwgbp6"
+  }
+ },
  {
   "ename": "nubox",
   "commit": "725948568b8a067762b63475bc400f089f478a36",
@@ -90518,11 +90666,11 @@
   "repo": "mrkkrp/nushell-mode",
   "unstable": {
    "version": [
-    20231204,
-    1233
+    20260803,
+    917
    ],
-   "commit": "e92791e06ea13b93be38874111b83172d6de67c1",
-   "sha256": "11n9iqhncb2y0mf0a63v9p64fpidgvv8h1cbh1mk39ixl9hxbb7v"
+   "commit": "1fbc56d406c4ec9ad699e19735203a1478c31e49",
+   "sha256": "1f75z29yihay9r4nvbbqhy15q1d57wm7n0m68cc5fkn9jda5j0jh"
   }
  },
  {
@@ -90666,16 +90814,16 @@
   "repo": "telotortium/emacs-oauth2-auto",
   "unstable": {
    "version": [
-    20250624,
-    1919
+    20260725,
+    1535
    ],
    "deps": [
     "aio",
     "alert",
     "dash"
    ],
-   "commit": "20b3153d9cfb7aafe68a0168647a17373adf5e22",
-   "sha256": "11174advb9kjrd8c75p043ps0b6ihy0x8hdd4qv50rp3v5s6z8fk"
+   "commit": "1f046222a51a1650f48895437996c8f83940bc31",
+   "sha256": "1izzv29z22kyaryr85b04js0kp60ppxprxjp1zw28ihxpshx4v03"
   }
  },
  {
@@ -90745,6 +90893,38 @@
    "sha256": "159cjalj49w9kj603lqkxjchpq3zvlqssdi0nijwddsdf9qsd3sy"
   }
  },
+ {
+  "ename": "ob-agent-shell",
+  "commit": "4ef6d1d3728343529c3295b803368de4285552e9",
+  "sha256": "1hrh89vjqrm4fxkhm496v8j8f8wjcsrmy3xp90msxk3i4nlz2lz5",
+  "fetcher": "github",
+  "repo": "eddof13/ob-agent-shell",
+  "unstable": {
+   "version": [
+    20260727,
+    2317
+   ],
+   "deps": [
+    "agent-shell",
+    "org"
+   ],
+   "commit": "012e2d8acf152ee096d95e4b52ef3e82507e93a2",
+   "sha256": "11926yr6iylxj6958yv3d90gf4in4sr5x1s5k3jp5afn6dq4nb9z"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
+   ],
+   "deps": [
+    "agent-shell",
+    "org"
+   ],
+   "commit": "81319268885a84147ae55e2375382bdd8d2cc836",
+   "sha256": "0qd9r16cwp8314452kmgwyi6vrc4hwv0vli4ds1ad39v46fjcia1"
+  }
+ },
  {
   "ename": "ob-aider",
   "commit": "e86bbaabef311af57eb4279d02a1cf56117b71a4",
@@ -90942,11 +91122,11 @@
   "repo": "nickanderson/ob-cfengine3",
   "unstable": {
    "version": [
-    20230226,
-    1954
+    20260731,
+    418
    ],
-   "commit": "52aa32fdfa412860837e795d17d50dac237e56e4",
-   "sha256": "1gskkxm3ah8x5flhwzf6x4i7v75fzls20g20bg6r8xranyp7av8v"
+   "commit": "3d2576546312193456405af5d1acc446a59d71bc",
+   "sha256": "1d7f4zr6yvfgx89li370w6chpdryg7mhrnqirhpmcl3afdlzzraq"
   }
  },
  {
@@ -92770,11 +92950,11 @@
   "repo": "OCamlPro/ocp-indent",
   "unstable": {
    "version": [
-    20251001,
-    1320
+    20260805,
+    738
    ],
-   "commit": "8aeb5cc580106366050de0068c11e20f8a947acc",
-   "sha256": "1zrf8sbh7m828bkj299kb0k3qknhafj7gnpiclc67qrwqxkmnmzg"
+   "commit": "d5f0d27b3caf7ae2397f8b26ecc5776997643945",
+   "sha256": "0rlz9f58s11hdzsq6qwwl4105lm61b1qcwf7vrc16gby3mzm62by"
   },
   "stable": {
    "version": [
@@ -92923,20 +93103,20 @@
   "repo": "swflint/ol-bible",
   "unstable": {
    "version": [
-    20260714,
-    1429
+    20260723,
+    1502
    ],
-   "commit": "711f9a984c23b0cc91a3a12a339e3d0ebb714a8f",
-   "sha256": "1433kbnxkhaml5zpkq64k40kyh4wribk963kj1scv7bncgsg4lgz"
+   "commit": "d2db628d7ceec5e1d9c164f95c8a4c1b02438870",
+   "sha256": "0v38kbamijzi7srkbsns7llmjywijlb0shxgr5yl2hnkyps0jd1h"
   },
   "stable": {
    "version": [
     1,
-    3,
-    3
+    4,
+    0
    ],
-   "commit": "711f9a984c23b0cc91a3a12a339e3d0ebb714a8f",
-   "sha256": "1433kbnxkhaml5zpkq64k40kyh4wribk963kj1scv7bncgsg4lgz"
+   "commit": "d2db628d7ceec5e1d9c164f95c8a4c1b02438870",
+   "sha256": "0v38kbamijzi7srkbsns7llmjywijlb0shxgr5yl2hnkyps0jd1h"
   }
  },
  {
@@ -94797,11 +94977,11 @@
   "repo": "drghirlanda/org-change",
   "unstable": {
    "version": [
-    20260719,
-    1721
+    20260804,
+    1808
    ],
-   "commit": "5ee789e00157c7cbd88ae8b97f3408f303f1878e",
-   "sha256": "1imfrwqxbffzzshqx3m6c9bsp2bdzfvs2027avkp1j1y5mszlyyh"
+   "commit": "0ad1a79934627eb40dbde1ff8c3dad9b8e790f16",
+   "sha256": "0nfpc5433s5jhf545f9lm2jrc1k2xyzadm7znhifk8njy1mapwnx"
   }
  },
  {
@@ -95509,15 +95689,15 @@
   "repo": "jagrg/org-emms",
   "unstable": {
    "version": [
-    20230626,
-    1102
+    20260725,
+    1523
    ],
    "deps": [
     "emms",
     "org"
    ],
-   "commit": "13c8f245885a7f4f87bf88c5ad5612af03be1e77",
-   "sha256": "0aff2a65crc2w9gsah9wv2i28ryx1dvzxkcfhwj18psnanba90xi"
+   "commit": "92b86f3e2dc4b04019935e49b13890e5d36cd5cc",
+   "sha256": "1sq4dy49i67acdhlwlwq2rd7br1x2m6qljx4zrcgp0xy39lp432y"
   }
  },
  {
@@ -95966,19 +96146,20 @@
   "repo": "Anoncheg1/emacs-org-history",
   "unstable": {
    "version": [
-    20260720,
-    250
+    20260803,
+    1832
    ],
-   "commit": "8a24e4c85c3cce0c91e6aaf37748abccd0cea3ba",
-   "sha256": "0qk21l399d6whcb8q9qrgyzffkzf3mbv7y4ljm4isy5hng3qffmj"
+   "commit": "3049ba97830e8dd19a56add34ad2538cf11a0ac8",
+   "sha256": "09wi60840fc95f0rycx72h9s4v888ccrvh3acn3p29j9ia7lzigp"
   },
   "stable": {
    "version": [
     0,
-    5
+    5,
+    2
    ],
-   "commit": "518040a62ee8c63e94e7c3147103b0a558c72a29",
-   "sha256": "1djjnhln4y1g7h5khd5g7n95nigaddj4h7hia4hx6pgica2pyfyx"
+   "commit": "3049ba97830e8dd19a56add34ad2538cf11a0ac8",
+   "sha256": "09wi60840fc95f0rycx72h9s4v888ccrvh3acn3p29j9ia7lzigp"
   }
  },
  {
@@ -96571,15 +96752,15 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20260426,
-    557
+    20260806,
+    1313
    ],
    "deps": [
     "nerd-icons",
     "qrencode"
    ],
-   "commit": "7ef11d4fe9874324985006875b9c96f227c6c10b",
-   "sha256": "1blyiszcrddyr9qjp39fmbz81zbv273d8d2iyxqfpl69nwmvixwq"
+   "commit": "2d0e5c0f164ff9bacada4a8034f8ccc9c4f78683",
+   "sha256": "1sbcxg4rxcnpyx1hn8mgwai9v28rlkmh2w1iv5cq359rlg0vc7f3"
   },
   "stable": {
    "version": [
@@ -96763,14 +96944,14 @@
   "repo": "laurynas-biveinis/org-mcp",
   "unstable": {
    "version": [
-    20260714,
-    1520
+    20260729,
+    911
    ],
    "deps": [
     "mcp-server-lib"
    ],
-   "commit": "29a2310ed17283e379c322dbf7a1b957a6f2395c",
-   "sha256": "0djdlq4w3zc02q9kr7y4iv1v3v1ia0aq7jpngvzvrb61233fngq9"
+   "commit": "13ef5d3076f59dc6e9788e330f937c51479eb7cd",
+   "sha256": "09q4fxai26l8ijhr0hqbwlb2pf0rhmf574217gzq8g20k1mk0r00"
   },
   "stable": {
    "version": [
@@ -96951,27 +97132,27 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20260707,
-    1016
+    20260722,
+    1411
    ],
    "deps": [
     "compat",
     "org"
    ],
-   "commit": "d41bedbab849745bd10e300b8d93a17bc78a5ad6",
-   "sha256": "10yidx97sb0sk6rp4fry4dl5psspjc4mz0aqir53p84nv08y5y6j"
+   "commit": "8775389d085a4ebdf77856b8f86ab4d9679fc55e",
+   "sha256": "0393fh1izmg7n7fs681ccv2mslvccr3wmjcpd00aaf4jl7ba6hn4"
   },
   "stable": {
    "version": [
     1,
-    14
+    15
    ],
    "deps": [
     "compat",
     "org"
    ],
-   "commit": "4855ade77ab17de7587c37bde12a0afeab342783",
-   "sha256": "18yg3bg0mnhk4hkx5402rb5d6lyy5qn9pp5m2cigwjaa3316prk9"
+   "commit": "8775389d085a4ebdf77856b8f86ab4d9679fc55e",
+   "sha256": "0393fh1izmg7n7fs681ccv2mslvccr3wmjcpd00aaf4jl7ba6hn4"
   }
  },
  {
@@ -97211,15 +97392,15 @@
   "repo": "org-noter/org-noter",
   "unstable": {
    "version": [
-    20260413,
-    213
+    20260730,
+    237
    ],
    "deps": [
     "cl-lib",
     "org"
    ],
-   "commit": "ab9628e449d76af8b2e5a9d5fead4e03ca76a03d",
-   "sha256": "1a5q6imw3bcgb6hbz8ns91qlk6qxkzlz071ypd0jkabxs5y04x05"
+   "commit": "feae91ca4ee6fdc7fd2489fa751dd96bc1f3ddf2",
+   "sha256": "08wlbxgy3w8721nzv5gsjfg5hl9vcqjil65n3lwj55iv04jhizcn"
   },
   "stable": {
    "version": [
@@ -98113,20 +98294,20 @@
   "repo": "TomoeMami/org-repeat-by-cron.el",
   "unstable": {
    "version": [
-    20260718,
-    441
+    20260725,
+    1725
    ],
-   "commit": "3009d28e434e1c44cf55490cfa54d5668107aca9",
-   "sha256": "0fc3cvcqyg7nqhfhvyy4gcwh2lavpc9af7yvsn82gqjmr8fi366m"
+   "commit": "154efcb85c77ff7159402a3a1a89af403132dd5a",
+   "sha256": "0vkwyslm050i5xcqc5d76lmvlgkwn1907wa3pyrjiag5wv7k0r54"
   },
   "stable": {
    "version": [
     1,
     1,
-    7
+    9
    ],
-   "commit": "a52d57016d350b10baca2229dc832311f77e6ebb",
-   "sha256": "195c8b1id0g65yajzmn880zlcsp42f69q96y0l4d0f4zp134pdm5"
+   "commit": "154efcb85c77ff7159402a3a1a89af403132dd5a",
+   "sha256": "0vkwyslm050i5xcqc5d76lmvlgkwn1907wa3pyrjiag5wv7k0r54"
   }
  },
  {
@@ -98331,8 +98512,8 @@
   "repo": "ahmed-shariff/org-roam-ql",
   "unstable": {
    "version": [
-    20260627,
-    2312
+    20260721,
+    1955
    ],
    "deps": [
     "dash",
@@ -98341,8 +98522,8 @@
     "s",
     "transient"
    ],
-   "commit": "89bdd60367f95309334e8804b465e80c1aab9a78",
-   "sha256": "0ywbih47j81s6zn5x6ilcjx41blx4vg91aqpdiqkhzz8kwpgwggn"
+   "commit": "7d2494296a774ec86c60f74a4fe004e2bd0bbd23",
+   "sha256": "0c1j69hd8q2flc1as885ykwzx2x72xb18yms0izryym8nq3mm1x0"
   },
   "stable": {
    "version": [
@@ -99176,14 +99357,14 @@
   "url": "https://repo.or.cz/org-tag-beautify.git",
   "unstable": {
    "version": [
-    20260606,
-    516
+    20260802,
+    617
    ],
    "deps": [
     "nerd-icons"
    ],
-   "commit": "af491d225771af377d65961e8a5f251b82a0a09a",
-   "sha256": "1q2bw2s0hs75babxs0wj7hylx0f98gnfv269bifymz6k7y2smwwx"
+   "commit": "5d2e7bcb6494de79d7483f046c93e0cb6bdca1d9",
+   "sha256": "0c6sx83hhy9c1gpwfpkx4hd6s5r17xn3k19m90vv7vy3vgqqwggm"
   }
  },
  {
@@ -100368,8 +100549,8 @@
   "repo": "magit/orgit",
   "unstable": {
    "version": [
-    20260717,
-    1740
+    20260731,
+    2256
    ],
    "deps": [
     "compat",
@@ -100378,14 +100559,14 @@
     "magit",
     "org"
    ],
-   "commit": "47b3568fce775c756fb5bb3545c2edd48b8e2fc1",
-   "sha256": "1yd1rk4cfr7n2fxidmpcpza8zwnzmf6sayp2i0mclrx31y88nmhl"
+   "commit": "c948819a7cad37a654ada275ebf7c003abf782d0",
+   "sha256": "1b5ifk04irpcfc5acp2hdjci3qpdigmwmk9v5h850q6lkvad2njw"
   },
   "stable": {
    "version": [
     2,
     2,
-    0
+    1
    ],
    "deps": [
     "compat",
@@ -100394,8 +100575,8 @@
     "magit",
     "org"
    ],
-   "commit": "7c4827cd04953166f71eaec151ad1c50872fc680",
-   "sha256": "1730vha6pa10cnz5j5nyzf8wxnnkck6ncmi4i3sqmhfxalf901xk"
+   "commit": "c948819a7cad37a654ada275ebf7c003abf782d0",
+   "sha256": "1b5ifk04irpcfc5acp2hdjci3qpdigmwmk9v5h850q6lkvad2njw"
   }
  },
  {
@@ -100442,8 +100623,8 @@
   "repo": "magit/orgit-forge",
   "unstable": {
    "version": [
-    20260717,
-    1424
+    20260731,
+    2256
    ],
    "deps": [
     "compat",
@@ -100453,14 +100634,14 @@
     "org",
     "orgit"
    ],
-   "commit": "f812864aae188bbbc36725c87bd92909ff0dda3a",
-   "sha256": "030zdna7kx9bcrbgkn8fmkk4bx3mab6gwhly5dzh4wdf908px1d6"
+   "commit": "87f257ba03c634198a634f0bdafc1b9cf6c6d09a",
+   "sha256": "1wsmhs9s1b0iyrwpx8vgxv0yx56ninvqawpv1gsrk7rz4xqin0ad"
   },
   "stable": {
    "version": [
     1,
     1,
-    3
+    4
    ],
    "deps": [
     "compat",
@@ -100470,8 +100651,8 @@
     "org",
     "orgit"
    ],
-   "commit": "c421620af3fb38ab4654f745f51370471b65cf4e",
-   "sha256": "1qaq722m0sr1awdgm6fbl52h8h9qa532lisnnnrh578b8aqs3yvv"
+   "commit": "87f257ba03c634198a634f0bdafc1b9cf6c6d09a",
+   "sha256": "1wsmhs9s1b0iyrwpx8vgxv0yx56ninvqawpv1gsrk7rz4xqin0ad"
   }
  },
  {
@@ -100482,8 +100663,8 @@
   "repo": "tarsius/orglink",
   "unstable": {
    "version": [
-    20260601,
-    1536
+    20260731,
+    2257
    ],
    "deps": [
     "compat",
@@ -100491,14 +100672,14 @@
     "org",
     "seq"
    ],
-   "commit": "e4805628e731021cf360ae7e61dcb40ae1e1992f",
-   "sha256": "17n6njdp824h0dkdpryw0hzkbaj344c5ya2a5ddiivxbx7i56x2y"
+   "commit": "2e66d4cae10e54a49380fd7b552b641ebd731a15",
+   "sha256": "1b4gr9mq99jmbjvkvx0x84w4nl7dx7jz49q5ygnvpb22ci0swj7k"
   },
   "stable": {
    "version": [
     1,
     3,
-    0
+    1
    ],
    "deps": [
     "compat",
@@ -100506,8 +100687,8 @@
     "org",
     "seq"
    ],
-   "commit": "e4805628e731021cf360ae7e61dcb40ae1e1992f",
-   "sha256": "17n6njdp824h0dkdpryw0hzkbaj344c5ya2a5ddiivxbx7i56x2y"
+   "commit": "2e66d4cae10e54a49380fd7b552b641ebd731a15",
+   "sha256": "1b4gr9mq99jmbjvkvx0x84w4nl7dx7jz49q5ygnvpb22ci0swj7k"
   }
  },
  {
@@ -100653,11 +100834,11 @@
   "repo": "tbanel/orgaggregate",
   "unstable": {
    "version": [
-    20260717,
-    1115
+    20260722,
+    1259
    ],
-   "commit": "dc2fdb7149b07f0a4454a36a05b3a174efdfcb6e",
-   "sha256": "0x7g01yklayxhrsamg3av3sdsdb1077gpddy1098nflvqvsf30kn"
+   "commit": "e1d8da613ca274d0d13a10b23ec83fadeff6fdd1",
+   "sha256": "03i8aq8z7nhiipz3p8v9ah5ad6w0mdzmifb2n2bdp25awczz02gs"
   }
  },
  {
@@ -100698,11 +100879,11 @@
   "repo": "tbanel/orgtbljoin",
   "unstable": {
    "version": [
-    20260705,
-    1412
+    20260722,
+    1309
    ],
-   "commit": "cd637a44e69b8ac3bdb9d99bee5066be279da1d8",
-   "sha256": "165bb0yhx1fm11cld61lrhfivg4x4pn65r5baciqcfwblsiifxpw"
+   "commit": "5c3a95d2f549f74546c9ade3b1f09a007530947c",
+   "sha256": "14g71zc97l3p8lm8lr1zc9dq06x3lg87fifsndvq1flkqliqry1s"
   }
  },
  {
@@ -100861,25 +101042,25 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20260705,
-    1259
+    20260801,
+    757
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d6167ca4f99bead657ac6f7f163c1fcf9b34267f",
-   "sha256": "11nn4rvjqs8f43gfazpghf67ihd994jd53z2pwfjhk8w8dav0gc2"
+   "commit": "117a00204afd95c9ac2ef1016e31c67d5cd01268",
+   "sha256": "1cypxjmkxkz414mf74fdmg23j575hwygch44xxhjn86fcii6grlf"
   },
   "stable": {
    "version": [
     2,
-    4
+    5
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d6167ca4f99bead657ac6f7f163c1fcf9b34267f",
-   "sha256": "11nn4rvjqs8f43gfazpghf67ihd994jd53z2pwfjhk8w8dav0gc2"
+   "commit": "117a00204afd95c9ac2ef1016e31c67d5cd01268",
+   "sha256": "1cypxjmkxkz414mf74fdmg23j575hwygch44xxhjn86fcii6grlf"
   }
  },
  {
@@ -101134,26 +101315,26 @@
   "repo": "abougouffa/one-tab-per-project",
   "unstable": {
    "version": [
-    20260606,
-    13
+    20260731,
+    1021
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ef1460cf7cd978554f894325303a46e629ea2633",
-   "sha256": "0qg4ysrcgw252flsr5hh0diy7f8wgplnib6r0rfdqswfprnhwlqm"
+   "commit": "7f3257d8da96a380ca88406e80d60d71e31e5e0e",
+   "sha256": "0mpry65sr82izmx59vkkzlk15s5q07814hcb8k8s2lhvdbkpsjqs"
   },
   "stable": {
    "version": [
     3,
-    5,
-    4
+    6,
+    0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ef1460cf7cd978554f894325303a46e629ea2633",
-   "sha256": "0qg4ysrcgw252flsr5hh0diy7f8wgplnib6r0rfdqswfprnhwlqm"
+   "commit": "7f3257d8da96a380ca88406e80d60d71e31e5e0e",
+   "sha256": "0mpry65sr82izmx59vkkzlk15s5q07814hcb8k8s2lhvdbkpsjqs"
   }
  },
  {
@@ -101208,14 +101389,14 @@
   "repo": "jamescherti/outline-indent.el",
   "unstable": {
    "version": [
-    20260715,
-    1813
+    20260723,
+    1338
    ],
    "deps": [
     "kirigami"
    ],
-   "commit": "6e12bf82611644584536f87f49d51042b2ec0339",
-   "sha256": "1j340v1s8f53vbk1db81j46n13v9bxrbm2ix8qxfqmk3mqw7m965"
+   "commit": "983d1143fcf574dd3e47dda8832c8c78ffdac1c5",
+   "sha256": "0hbfg19y86r93iasl47lm2in853by71lxik0glqlm82scp87629p"
   },
   "stable": {
    "version": [
@@ -102864,26 +103045,26 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20260701,
-    1334
+    20260731,
+    2245
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f19a7f58cf4b2e573a6d551d8d3dbe265c2566b4",
-   "sha256": "00v3fi2ssq9z9z5qf40b49z2yw9dsjkhcdfzy7qk1wdgv0pjbq0h"
+   "commit": "80206e27d7b007464e6b28e8150662ba9d14f2bc",
+   "sha256": "17xnkfb2jj9g09lsk93dr7zb0cdyva5n6h4d5mkrdlz8dqgy4gcw"
   },
   "stable": {
    "version": [
     5,
     0,
-    0
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f19a7f58cf4b2e573a6d551d8d3dbe265c2566b4",
-   "sha256": "00v3fi2ssq9z9z5qf40b49z2yw9dsjkhcdfzy7qk1wdgv0pjbq0h"
+   "commit": "ffba7c0c3d8e8bb5d905024f9def82a7bd82489e",
+   "sha256": "14bzvdcapq9fn47rvl0m30kxssp4bzl8i2zqcx3a8ba146h7wdvm"
   }
  },
  {
@@ -104317,11 +104498,11 @@
   "repo": "sigma/pcache",
   "unstable": {
    "version": [
-    20220724,
-    1841
+    20260728,
+    1657
    ],
-   "commit": "cae29ddbc3d12fac18ab5cfc26fa3ef13eb97dad",
-   "sha256": "1wv8mbh6a362p71p0wvsl6syqrdczbz4xsh79cpgyfr8kdn64fgm"
+   "commit": "17d785afa4532043afa8b2dc9ae3d9733528e758",
+   "sha256": "1aj3syq039lz4z647i41gnhpbgsr3xlzinp4ax5bd8fbp7hv335a"
   },
   "stable": {
    "version": [
@@ -104941,11 +105122,11 @@
   "repo": "jamescherti/persist-text-scale.el",
   "unstable": {
    "version": [
-    20260718,
-    1651
+    20260726,
+    305
    ],
-   "commit": "2535c7cda4d196d2c4f6311b27cff88aefabb14f",
-   "sha256": "0qrr99ss7pcj2j3azcqy8rimbw0w7k34zc12bkaxd7ky3ah2h614"
+   "commit": "e001e355f14fd662179d4b7fce275909ff7d2a9c",
+   "sha256": "0ipibpymg3lr1krx4dgrnlfh3x3nn4j0v6a7223518sabikx896d"
   },
   "stable": {
    "version": [
@@ -105195,16 +105376,16 @@
   "repo": "SqrtMinusOne/perspective-exwm.el",
   "unstable": {
    "version": [
-    20231225,
-    2313
+    20260802,
+    944
    ],
    "deps": [
     "burly",
     "exwm",
     "perspective"
    ],
-   "commit": "68fb0ca2d482e0f4a92c4ceb19bf2262ea937e95",
-   "sha256": "1sq00ifmdf61m3vpj59b2fc14djy1sxqnwk5wjg4zbkvml9hf7d2"
+   "commit": "c0357efbde56ab3aac456f122138e639cb2b8aac",
+   "sha256": "1fzjkjjsvmacirqmbd5g1glx4sac5dqgbiv35iqz428b1y7j6qmy"
   },
   "stable": {
    "version": [
@@ -105730,11 +105911,11 @@
   "repo": "emacs-php/php-mode",
   "unstable": {
    "version": [
-    20260719,
-    209
+    20260805,
+    1304
    ],
-   "commit": "6ebe4a618aa64db3e15f809b036c1b1a6d05c030",
-   "sha256": "1fcdncv959ssqnbsjkjy2ay82h4qkrr6wzr1911b39gf78s9xn0h"
+   "commit": "a3658f63d85b1558a9dbdec45f33eed8f0d56041",
+   "sha256": "14yf3qd7yy45rpd9yxbf1prq63arn8xz8mqjyqqgxbwhljh1sisq"
   },
   "stable": {
    "version": [
@@ -105977,21 +106158,21 @@
   "repo": "dnouri/pi-coding-agent",
   "unstable": {
    "version": [
-    20260720,
-    258
+    20260805,
+    1239
    ],
    "deps": [
     "markdown-table-wrap",
     "md-ts-mode",
     "transient"
    ],
-   "commit": "3e6b04514592e0a38189552a686b9dbe51453bd7",
-   "sha256": "07zl6qw3ai2z3318qp0x0rmjil9x10f0h1fashxdrv6cm57cqxbz"
+   "commit": "60c53bde4500214db0afb7495c20c634bb90f7fe",
+   "sha256": "07rkg1qlv5xwnd30zzvbzwlhrxamyrk8y9g3pnv49ixk4l2y5qwq"
   },
   "stable": {
    "version": [
     2,
-    6,
+    7,
     0
    ],
    "deps": [
@@ -105999,8 +106180,8 @@
     "md-ts-mode",
     "transient"
    ],
-   "commit": "2b6a27feb6d224aeb9b680941a925c7c42948c59",
-   "sha256": "16x82wk0rz7cvwl3y13rjvy06chbzm4301wp4zh1gal7dh7h158y"
+   "commit": "60c53bde4500214db0afb7495c20c634bb90f7fe",
+   "sha256": "07rkg1qlv5xwnd30zzvbzwlhrxamyrk8y9g3pnv49ixk4l2y5qwq"
   }
  },
  {
@@ -109203,14 +109384,14 @@
   "repo": "haji-ali/procress",
   "unstable": {
    "version": [
-    20260129,
-    1256
+    20260730,
+    1707
    ],
    "deps": [
     "auctex"
    ],
-   "commit": "de0c3b40a7f5d66d71529784e0a35069a064e27d",
-   "sha256": "1gq669fgkyki8a930p1nmacdi10akw2hpffiyrsyfi9mzwafrqa9"
+   "commit": "8e0e3b4c3fad211b028e9daff8dae73693c02272",
+   "sha256": "062agfagri2fj4rdf0fjgbjxn6khm3gfabaard5ark82b0y3n1hm"
   }
  },
  {
@@ -109270,11 +109451,11 @@
   "repo": "ideasman42/emacs-prog-face-refine",
   "unstable": {
    "version": [
-    20251224,
-    840
+    20260726,
+    541
    ],
-   "commit": "67237a7f4ad6da0a044b99c37da1eac4b3f0f906",
-   "sha256": "00k163zd7h1fzkvqs567yvn55nrq4ryrdmzd03xhwk7zw7c2vmw7"
+   "commit": "55a142ab1698f5457567666a56cc96ee6bdc4d74",
+   "sha256": "0w2s6s6ymc5f5lkmwmahnc2508mjlf1w17gaayfm79kmzrbkb8nd"
   }
  },
  {
@@ -109393,11 +109574,11 @@
   "repo": "lucius-martius/project-cmake",
   "unstable": {
    "version": [
-    20260529,
-    1744
+    20260728,
+    1936
    ],
-   "commit": "a1888d8ef6c32a8cf39e0056594179be1e9865ee",
-   "sha256": "1bs7pv2k0alh234haff7pg1j16j1jzcw53acrca99fxmvvhj33g9"
+   "commit": "9b0d785220e6e2368f6c02fe336911dc18703faa",
+   "sha256": "0m0aamx79yxyg8x000x98ab26w4fhl6j96hax1ivclm16xdr1cbr"
   },
   "stable": {
    "version": [
@@ -109626,6 +109807,21 @@
    "sha256": "0d9hsmcliavxb9r0ypswsfg3hs0j3njahzra4drx0yjsc6npni9g"
   }
  },
+ {
+  "ename": "project-x",
+  "commit": "253ac3c42e44bd8a7954279ff95ac24498a8a66b",
+  "sha256": "16ampmpgf20g31h5whw95jann7ad07qpvrdxq4wv6yfdnwv3r7iv",
+  "fetcher": "github",
+  "repo": "vmargb/project-x",
+  "unstable": {
+   "version": [
+    20260802,
+    2355
+   ],
+   "commit": "6f95c7e722db3e1c9fcee43e00873883630b5eed",
+   "sha256": "154is5jkqn5jiabckhckgq9ksjj5zjm9xrjynxl58i08lvyrcxbl"
+  }
+ },
  {
   "ename": "projectile",
   "commit": "ad320d60e2c95881f31628c19ad3b9ece7e3d165",
@@ -109634,26 +109830,26 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20260720,
-    549
+    20260807,
+    1455
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a4a91e08d49d280c9c5c2b0820bb04da198d61db",
-   "sha256": "0lm9jw8563hly4zi9yx9f4q28jpww4hazgdw2jigcjwgf3q7zn6q"
+   "commit": "a8b165990a48a25df1fc5b317890ab0129110af4",
+   "sha256": "1i61d44zi0c61da8fv3sa9i78m8b99f6nsg7x2pz8y7i297q9dcq"
   },
   "stable": {
    "version": [
     3,
-    2,
-    1
+    3,
+    0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "8ac2834f1f70af977f17944c7968c72ea46bf62c",
-   "sha256": "0vqigfrgakjzvm9y2zg9vvnjx3xpzcb5s218qfphs8rqi87a6hzb"
+   "commit": "d1cc09ba9beced496b6aca70e6a8a1da07917c16",
+   "sha256": "1bdpr0aqvlcm6043226y3mknpcj5xih4kknbjk11qn5rx0w5x52r"
   }
  },
  {
@@ -110148,6 +110344,36 @@
    "sha256": "10y8x54p64zs1jlq4nf1kixpb42078n2gdf9s62b1siyb1vhl581"
   }
  },
+ {
+  "ename": "promptu",
+  "commit": "25dcef28410cbaf3444f0faf7b1de11f50b73ee4",
+  "sha256": "0vdvk0s8cq5jdsacqanqcrbr2g72z0crsd74d6dydgyyk1hr9k5h",
+  "fetcher": "github",
+  "repo": "mrcnski/promptu.el",
+  "unstable": {
+   "version": [
+    20260802,
+    2345
+   ],
+   "deps": [
+    "transient"
+   ],
+   "commit": "37a3c801596d6f0fdab5ae74d2c631c8d65643d7",
+   "sha256": "14blssg6sw6ljd39ksf7v86xsa3dvji32mgrfic1r5b98vl8n1dc"
+  },
+  "stable": {
+   "version": [
+    1,
+    1,
+    0
+   ],
+   "deps": [
+    "transient"
+   ],
+   "commit": "37a3c801596d6f0fdab5ae74d2c631c8d65643d7",
+   "sha256": "14blssg6sw6ljd39ksf7v86xsa3dvji32mgrfic1r5b98vl8n1dc"
+  }
+ },
  {
   "ename": "pronto",
   "commit": "b0de92782a7305aee5a803607f9db0fe8b8e988e",
@@ -112249,11 +112475,11 @@
   "repo": "psaris/q-mode",
   "unstable": {
    "version": [
-    20260620,
-    531
+    20260801,
+    2143
    ],
-   "commit": "ca73cb94f8391ebfb2a60537f8c51b244cbad9d9",
-   "sha256": "06n6vf0xx61vzpmxdn1s7psanilmg30n1v8ach1za3996wmdx214"
+   "commit": "160313fb252a98c9109720dfdf528ee408591fc3",
+   "sha256": "1ixqgd3hkr8wf5rb0b485zam61bjzn5d3mll16pp9cnjnym9y9cr"
   }
  },
  {
@@ -112287,19 +112513,19 @@
   "repo": "ruediger/qrencode-el",
   "unstable": {
    "version": [
-    20260628,
-    2140
+    20260802,
+    2131
    ],
-   "commit": "7df905c77f590278d301679db354a3d7662407c9",
-   "sha256": "1vsj6vq003anbwhaqcfl4sswkn8zl6fazwyvy6dk1xf87nll6540"
+   "commit": "7f19d5c20039e3c3e3872c7ae031509a0369d3bd",
+   "sha256": "1sj1mbfs660nla5amhqbx86p928j5wlbf1c1zfb8p5hzx9419rzn"
   },
   "stable": {
    "version": [
     1,
-    3
+    4
    ],
-   "commit": "023c61309e8f9e7b27fd28fe4d71a2217b2f3f9d",
-   "sha256": "0ivcdr89531yps6izk7fs7xqrz00m4b02c5rrbjalz33sj06ss41"
+   "commit": "677939b0566295e1ff227de115edfcfeceb52bab",
+   "sha256": "18mxdq6iz2mz1bwh6ljljhg9zzixf83qwjp5m8dlv0cw3csfd9qq"
   }
  },
  {
@@ -112310,11 +112536,11 @@
   "repo": "K6SM/Emacs-QSO-Logger",
   "unstable": {
    "version": [
-    20260707,
-    1515
+    20260805,
+    2330
    ],
-   "commit": "a3b0d1f0b103cd00e0980637d75b6e3092d07b48",
-   "sha256": "0m2g5lbwi5kp54kldm13swwrgx3q126bqdax0ik9q45fv69x3q5c"
+   "commit": "984c6c1266299021af3fd768426cdb413dfa7a7d",
+   "sha256": "0qm9d8xjhnc3g5jxp1v7r48id8j1xs0ww0f2dvvn77inj3ccnajc"
   }
  },
  {
@@ -112811,6 +113037,30 @@
    "sha256": "02bddznlqys37fnhdpp2g9xa9m7kfgrj1vl0hc5kr42hggk9wwmg"
   }
  },
+ {
+  "ename": "r-ts-mode",
+  "commit": "1f720031fbc1516df61d9da8f4ca551fc3fcddbb",
+  "sha256": "0axh7mw61k059zci0mf8vzqgs70hlln2cdfjrdbcnzklg46inw7z",
+  "fetcher": "codeberg",
+  "repo": "R-for-emacs/r-ts-mode",
+  "unstable": {
+   "version": [
+    20260804,
+    336
+   ],
+   "commit": "0a86bdd3083095576810dfa586be5b712d838332",
+   "sha256": "0sq9w2bqd8grkaai3ipd8yc205vflc28pri8kfvrhywjg1k3w34j"
+  },
+  "stable": {
+   "version": [
+    1,
+    1,
+    2
+   ],
+   "commit": "0a86bdd3083095576810dfa586be5b712d838332",
+   "sha256": "0sq9w2bqd8grkaai3ipd8yc205vflc28pri8kfvrhywjg1k3w34j"
+  }
+ },
  {
   "ename": "racer",
   "commit": "97b97037c19655a3ddffee9a86359961f26c155c",
@@ -112855,14 +113105,14 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20260626,
-    1429
+    20260726,
+    2002
    ],
    "deps": [
     "compat"
    ],
-   "commit": "97d9b8b7d73a02777c0f70ce6d145a99a99b37cb",
-   "sha256": "1rcflgpnl77wlhlcg6wikwaw39wyhn0n4fr3i43gypa04q3ih9f9"
+   "commit": "f92a33dcc3b604f53ef23a538e26e1f25c4fea47",
+   "sha256": "1iirdbqv1hlv33k0z2wmkjm9pg85z8bsi7wswsb1lsvi2vqlsdjc"
   }
  },
  {
@@ -113676,16 +113926,16 @@
   "repo": "realgud/realgud",
   "unstable": {
    "version": [
-    20260609,
-    1331
+    20260725,
+    1354
    ],
    "deps": [
     "load-relative",
     "loc-changes",
     "test-simple"
    ],
-   "commit": "bc3fbafc190a1a38fd12459bf323ffe4dcb159af",
-   "sha256": "0y1kbmk4wyffbyzlhjn86bbvps5v4hapsmlfl35304kji24ydgia"
+   "commit": "0b84e16cc596a0aa0e1093660add56578bdedada",
+   "sha256": "1mfvy2p0vslc1c736z0ac1na2xi1hmwzj4vq4y58w1shv2h31xqp"
   },
   "stable": {
    "version": [
@@ -113749,15 +113999,15 @@
   "repo": "realgud/realgud-jdb",
   "unstable": {
    "version": [
-    20200722,
-    1120
+    20260725,
+    1431
    ],
    "deps": [
     "load-relative",
     "realgud"
    ],
-   "commit": "1c183b2f8aae0de60942ea01444b896bf182c66a",
-   "sha256": "1i80llf9bncd5hkrk0wj3xswd36q1rkv5gaqgfqq4r1f8dkrhrz1"
+   "commit": "af014859343e77f5eea408398314a066db92e253",
+   "sha256": "0nxhjl34cgssiais5k3fcfzyalzij6jpl518445q156ag4f4q7hd"
   }
  },
  {
@@ -114802,11 +115052,11 @@
   "repo": "ideasman42/emacs-repeat-fu",
   "unstable": {
    "version": [
-    20260617,
-    256
+    20260805,
+    1021
    ],
-   "commit": "4d30d92a1fc3b5f0207866685de16cb78b83337c",
-   "sha256": "1dc3g7fagzll24ws39gwy5zl3bxmca1njky4gw5s5yb5gd40cypk"
+   "commit": "ba455656de8cc2c3a5180bce8531e6c78541e757",
+   "sha256": "1ryw7x2sa216g1shcf1w511y7nirs539yz71a1648d575yj61js5"
   }
  },
  {
@@ -115599,15 +115849,15 @@
   "repo": "SqrtMinusOne/reverso.el",
   "unstable": {
    "version": [
-    20250610,
-    1032
+    20260801,
+    1240
    ],
    "deps": [
     "request",
     "transient"
    ],
-   "commit": "40ed3d83c4f04c39e05d69d84595761ae2956a64",
-   "sha256": "1agsscrkqnmz8shibfy8df5f34xwixiyfad381k04aibadh742yb"
+   "commit": "a21f17162b5a391ae1220c6b1133af76ed3573a8",
+   "sha256": "0fg44hq4wcn6391fha4cwiy7hr08sr9l6c9cka6whw1p61xd71iq"
   }
  },
  {
@@ -116004,14 +116254,14 @@
   "repo": "emacs-rime/rimel",
   "unstable": {
    "version": [
-    20260706,
-    343
+    20260730,
+    1007
    ],
    "deps": [
     "liberime"
    ],
-   "commit": "4d7bbad3e9b70fe0755174a79d5b7e59dfb6d3f7",
-   "sha256": "19rqq53akvrzdj74ajqvgb4dz1rmiqyivs9vcpaz43s56q00sa5c"
+   "commit": "4fbc1977713704c7fe452195b377bc67e5de846a",
+   "sha256": "1kmg7iggg35hxm3x7d3975vspmvhdf1hmfl9c3pisha9fkpjvbqx"
   },
   "stable": {
    "version": [
@@ -116715,11 +116965,11 @@
   "repo": "Andersbakken/rtags",
   "unstable": {
    "version": [
-    20260504,
-    1903
+    20260727,
+    1603
    ],
-   "commit": "2d9049adfef58961d0a710f93a8af387eb84dd01",
-   "sha256": "1a1k4rpjhp0k2255aa4myfymv3qailklgk200220yw3qn2wwcgs4"
+   "commit": "b0bd2b276f810a291f08c05ba2860ca07285a2eb",
+   "sha256": "12aydmpy242a65c8v76gkwxbx8x63wc0lmiirzlm41x0hkgpwgl9"
   },
   "stable": {
    "version": [
@@ -117382,11 +117632,11 @@
   "repo": "rust-lang/rust-mode",
   "unstable": {
    "version": [
-    20260521,
-    745
+    20260725,
+    1442
    ],
-   "commit": "ed401a65743359b8de11ee9ced0e1da39946cefd",
-   "sha256": "1srgvdg3mhgs9v4g5yan4p510gaw5mj56smy2i5lil1zzbrk0kd6"
+   "commit": "0058837c048cc031ca1a13f598a6a6604777458b",
+   "sha256": "0icpywlxvc6waf7mxx13c15awnifr7c9kcw3swz9c8wkjn2am4yq"
   },
   "stable": {
    "version": [
@@ -117533,20 +117783,20 @@
   "repo": "magnars/s.el",
   "unstable": {
    "version": [
-    20220902,
-    1511
+    20260522,
+    135
    ],
-   "commit": "b4b8c03fcef316a27f75633fe4bb990aeff6e705",
-   "sha256": "0v2xrzwpvmxx5bfaamad9jq3l4d54m3k632jjcn5i7rj3fzcif5w"
+   "commit": "7393fa6fa305403e628058c0ec78c35d610fab05",
+   "sha256": "1d0i4pmci7airwlmp97qlm9ch1wvic529wv6wh0zf065v0a2gzn4"
   },
   "stable": {
    "version": [
     1,
     13,
-    0
+    1
    ],
-   "commit": "4d7d83122850cf70dc60662a73124f0be41ad186",
-   "sha256": "010i92kagqbfis46n1ffa28fgkdkjp55n13b6f4izar5r7ixm6wx"
+   "commit": "7393fa6fa305403e628058c0ec78c35d610fab05",
+   "sha256": "1d0i4pmci7airwlmp97qlm9ch1wvic529wv6wh0zf065v0a2gzn4"
   }
  },
  {
@@ -118517,11 +118767,11 @@
   "repo": "ideasman42/emacs-scroll-on-jump",
   "unstable": {
    "version": [
-    20260108,
-    1309
+    20260730,
+    1224
    ],
-   "commit": "3e4e13fab04ab5acc7653d0474bf7b8b685d07d3",
-   "sha256": "1pa6s6c0k5ng6w1j3ms8vmg01dxasp51a474j337xg5c4pl5g9x6"
+   "commit": "4f903331db2c15fb4427ededca2d764d8f65db64",
+   "sha256": "1m5ly2gbfnaz7yrmvkiiin7xsgxyvj94k2d4r49q2sbcyp5xgqg4"
   }
  },
  {
@@ -118618,19 +118868,19 @@
   "repo": "precompute/sculpture-themes",
   "unstable": {
    "version": [
-    20260701,
-    1308
+    20260807,
+    1622
    ],
-   "commit": "8fa20dc87a86ea4576debb38a75d71f1ee6ae273",
-   "sha256": "1mw1wf62jxs3nb84b9d4ziyn6xqj4g8skg9n1dpyw6yiy3ycaazj"
+   "commit": "bc1a1b8ab9e9e63944e554bb5253f74066ed191d",
+   "sha256": "1dzb06grrggwkij11n1328nk8l441rnmxazz5l396xjik43xnfln"
   },
   "stable": {
    "version": [
     1,
-    11
+    12
    ],
-   "commit": "8fa20dc87a86ea4576debb38a75d71f1ee6ae273",
-   "sha256": "1mw1wf62jxs3nb84b9d4ziyn6xqj4g8skg9n1dpyw6yiy3ycaazj"
+   "commit": "bc1a1b8ab9e9e63944e554bb5253f74066ed191d",
+   "sha256": "1dzb06grrggwkij11n1328nk8l441rnmxazz5l396xjik43xnfln"
   }
  },
  {
@@ -119087,11 +119337,20 @@
   "repo": "sema-lisp/emacs-sema",
   "unstable": {
    "version": [
-    20260713,
-    653
+    20260804,
+    925
+   ],
+   "commit": "308b0075837a63fc49c2787e3255a5afa317831f",
+   "sha256": "0bq8w2nr7x8j066jksnvzpxmkq3p0jylnvj7pd51fscpwa1rs4bk"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
    ],
-   "commit": "296c970854225ffa2f1a9944835f07e40b5cd7b0",
-   "sha256": "1m0q874nzvp4rph5dkfv0whkalcgff2jnjnwyxikfi0n7w1bvq74"
+   "commit": "308b0075837a63fc49c2787e3255a5afa317831f",
+   "sha256": "0bq8w2nr7x8j066jksnvzpxmkq3p0jylnvj7pd51fscpwa1rs4bk"
   }
  },
  {
@@ -119291,11 +119550,11 @@
   "repo": "martianh/sentex",
   "unstable": {
    "version": [
-    20230411,
-    1650
+    20260805,
+    1232
    ],
-   "commit": "ab96ee0e9856222aaad6b085cf4ca0c5dda73789",
-   "sha256": "02phy6nivjamr3fjffx8ir740dwjpm6xqh7jhsf3kd77bgcqdcx5"
+   "commit": "f21da7c9451eefd8af587da5d5e8a1e619ded45a",
+   "sha256": "01xa53rgq4kfvhf8mkj20fgz4fybjmxgaim34dq677rha22xr4nh"
   }
  },
  {
@@ -119970,20 +120229,20 @@
   "repo": "xenodium/shell-maker",
   "unstable": {
    "version": [
-    20260713,
+    20260806,
     844
    ],
-   "commit": "071c6df3ca22a2f4c0daa689848ac9bd21bf4e2b",
-   "sha256": "1bbh53hg1j6ic6pjjprl5y6h217f4zcj7z7pyyp5d75qv7m59f0v"
+   "commit": "bb5e3aef17686c1c859c366eb83831b0046dc75a",
+   "sha256": "11wymhj3zq4qzxfw5z4z20y2rq9jg1x85vm6dh9f4p6pnvd40dgv"
   },
   "stable": {
    "version": [
     0,
-    93,
-    5
+    96,
+    1
    ],
-   "commit": "071c6df3ca22a2f4c0daa689848ac9bd21bf4e2b",
-   "sha256": "1bbh53hg1j6ic6pjjprl5y6h217f4zcj7z7pyyp5d75qv7m59f0v"
+   "commit": "bb5e3aef17686c1c859c366eb83831b0046dc75a",
+   "sha256": "11wymhj3zq4qzxfw5z4z20y2rq9jg1x85vm6dh9f4p6pnvd40dgv"
   }
  },
  {
@@ -120182,11 +120441,11 @@
   "repo": "deech/shen-elisp",
   "unstable": {
    "version": [
-    20221211,
-    1313
+    20260726,
+    1322
    ],
-   "commit": "957ab44654fc7a7cc1b78181d244fa25166f9b09",
-   "sha256": "0xfs48fryqjaiy9w7rwxsi9g950gbjq6haacah1lf8h59pa9ff2w"
+   "commit": "0a58aca68c40c2a38b5634d7fe66829f88d44386",
+   "sha256": "11qs4hmz8ddfjksswapzm3724q45s46d02221ck2124040b7596g"
   },
   "stable": {
    "version": [
@@ -120229,15 +120488,15 @@
   "repo": "ericprud/shexc-mode-for-emacs",
   "unstable": {
    "version": [
-    20260705,
-    2334
+    20260801,
+    2313
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "d113ddc322a7cca2ef92ee6af95e5755af429ccb",
-   "sha256": "0xzfzcc43skcgqm8h9g6c6bnd1qbadd7q7q0sakczal66ndwvrnb"
+   "commit": "626b85466d7885855288e0763c7783721052f2f1",
+   "sha256": "164c7izhfqdpg74p936wawh39qld0bq94my86xcbba1pzps4r7xd"
   },
   "stable": {
    "version": [
@@ -120457,11 +120716,11 @@
   "repo": "ideasman42/emacs-show-inactive-region",
   "unstable": {
    "version": [
-    20260612,
-    949
+    20260727,
+    1142
    ],
-   "commit": "c870fe641c56328458e16d92fd7aedf688844a3b",
-   "sha256": "15b6iynwxjxha86gsa1z1a8vfq346zprw39ngqv5pr834hyqyyrq"
+   "commit": "10549674ba0a785eddd03891eabfae3d6a952f7a",
+   "sha256": "0gp4jq70cggl17xblqpj3g7kminscsr7lnpf913jkdrr1mcfv2lp"
   }
  },
  {
@@ -121534,11 +121793,11 @@
   "repo": "laishulu/emacs-smart-input-source",
   "unstable": {
    "version": [
-    20260711,
-    608
+    20260803,
+    523
    ],
-   "commit": "7ca3e115f159f22ddb4bcea85a22246ee03c422c",
-   "sha256": "1s8sy3vv55hh63rrpprd24p934lmvll2m5wspwfi2pibvx9jajkv"
+   "commit": "a2c9010d3c1cc282ce364dcafcd9b6c4ac45a643",
+   "sha256": "0hhvvm1vrw6bq6c4ix6bani02lm4pdkixw0nyslajva3di9krfr7"
   }
  },
  {
@@ -121549,8 +121808,8 @@
   "repo": "magit/sisyphus",
   "unstable": {
    "version": [
-    20260620,
-    1659
+    20260731,
+    2304
    ],
    "deps": [
     "compat",
@@ -121559,14 +121818,14 @@
     "llama",
     "magit"
    ],
-   "commit": "dd4ae5d52c9d862c2ebeb1c72422ba0f6e22e62b",
-   "sha256": "13sgw5z0ww14ff7rnzd248a2d19rpkyhw8p222fgh59nri1n7dfm"
+   "commit": "aa195ae52cfca9af93c319d006d0ae8012c02de5",
+   "sha256": "0j9akbx4yrjay6arqf6882bpr71dy9cajl7xhbj1fsyks8gwgfni"
   },
   "stable": {
    "version": [
     0,
-    4,
-    1
+    5,
+    0
    ],
    "deps": [
     "compat",
@@ -121575,8 +121834,8 @@
     "llama",
     "magit"
    ],
-   "commit": "4c88989715f2c347714e9cad26b03789e2b68143",
-   "sha256": "0mpclwvygn28qk0xabz8fmjmiha4v8dk8k2z2vi5fgj8zrdmbm1k"
+   "commit": "aa195ae52cfca9af93c319d006d0ae8012c02de5",
+   "sha256": "0j9akbx4yrjay6arqf6882bpr71dy9cajl7xhbj1fsyks8gwgfni"
   }
  },
  {
@@ -121602,11 +121861,11 @@
   "repo": "mastro35/sixcolors-theme",
   "unstable": {
    "version": [
-    20251028,
-    1442
+    20260727,
+    522
    ],
-   "commit": "be8db0ca5f7868a9f139056cb8067d24aeffe67e",
-   "sha256": "1vkwp8vzzw2j1py4s2cxkx51q1x4ix9wk0d9hv96x3jdhwhxyapc"
+   "commit": "b547ee2c9501dbf0f70e2189d4a4eb189ebb3d1b",
+   "sha256": "12i7a4djkd0vx4sdqlbhp78l2rl6vfkm0v9mg9gafqn7v416zh8y"
   }
  },
  {
@@ -121819,8 +122078,8 @@
   "repo": "emacs-slack/emacs-slack",
   "unstable": {
    "version": [
-    20260716,
-    1645
+    20260807,
+    1358
    ],
    "deps": [
     "alert",
@@ -121832,8 +122091,8 @@
     "ts",
     "websocket"
    ],
-   "commit": "93be9f2a47a576e300568fb82b6d5db53b9f200b",
-   "sha256": "0var54x5r8db5vppsg7lq5badzy7sbqj87zg4cjjsks4fwmil8b6"
+   "commit": "8cd7d72bcc82bbb433e3ba5865e0dcb931c82738",
+   "sha256": "1yc3qcpjj4gkdx3j5k9lwgh5s8f2q9xvp4ls78rp2j93wb5zl2zj"
   }
  },
  {
@@ -121844,11 +122103,11 @@
   "repo": "abidanBrito/sleek-modeline",
   "unstable": {
    "version": [
-    20260712,
-    2128
+    20260720,
+    2336
    ],
-   "commit": "e5981c02498f4922f220f16f062f91512a5c406d",
-   "sha256": "1hj0b6gyf56lf0dcambdasg068z2i6jja3w3m6fb6k01cxdppjc2"
+   "commit": "c32ec1d448c5d673f75d0f7f8297dbc7a881d6fc",
+   "sha256": "0gr0pw89p9yiw1crhi9q91fq0vnpkin30j9wgwrnhf6lwf9ay9wi"
   },
   "stable": {
    "version": [
@@ -121915,14 +122174,14 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20260719,
-    420
+    20260730,
+    306
    ],
    "deps": [
     "macrostep"
    ],
-   "commit": "055c1c98c2b7791162b0e8c994051a7d72208dc1",
-   "sha256": "0scijga623w7q0hx04dl9lybvd3pvp2pvz51fwfn3gxgc64ip7pd"
+   "commit": "957f61d8b8b57c1f463b56620a274eb77a09bc16",
+   "sha256": "1mi3zglp0qpm30y8d5nrbgxpyqw11qbdsxqx8axg9ngv9c3ni76w"
   },
   "stable": {
    "version": [
@@ -122384,6 +122643,21 @@
    "sha256": "0fgcn6bwgz8yyjza07kfi86siargvpq4kp4j20hs6b67ckxjxx0x"
   }
  },
+ {
+  "ename": "smali-mode",
+  "commit": "3d476b13b8cd5a084c26b07d8d21e19e7b9dbbbb",
+  "sha256": "1lhhr7zj5qh2iyjc829ypvjadzm0s49sy338hx4ylri2pcc4kpar",
+  "fetcher": "github",
+  "repo": "strazzere/Emacs-Smali",
+  "unstable": {
+   "version": [
+    20260722,
+    2103
+   ],
+   "commit": "564d914b0901628d4cac8051fb457119383c7fff",
+   "sha256": "0311b4ka35rrxxxka6jblx36qq5h8sin2yck89hyz9mp46f3k2xw"
+  }
+ },
  {
   "ename": "smart-backspace",
   "commit": "88cd95cd623fb00d1bc6800c1dd3c665a0cce349",
@@ -122823,19 +123097,20 @@
   "repo": "mickeynp/smart-scan",
   "unstable": {
    "version": [
-    20260710,
-    1518
+    20260723,
+    1509
    ],
-   "commit": "5e283b92b5c5826e194043b0314e0d6d88a94a62",
-   "sha256": "0dxbwxl3280700my2rcpxga2z4aqs1xqivinr91ia9n0w2jgad31"
+   "commit": "b330b21c4f6f1785d1da0f74031a2ac3bbc6da55",
+   "sha256": "0n7ajh0gwnf4l9lwfv24hdj36qfncgl43zd1xjgazyanw43lykp4"
   },
   "stable": {
    "version": [
+    1,
     0,
-    3
+    0
    ],
-   "commit": "5e283b92b5c5826e194043b0314e0d6d88a94a62",
-   "sha256": "0dxbwxl3280700my2rcpxga2z4aqs1xqivinr91ia9n0w2jgad31"
+   "commit": "ddcd1ca1f365e2438d70fcb339d883bbb0be5c48",
+   "sha256": "0n7ajh0gwnf4l9lwfv24hdj36qfncgl43zd1xjgazyanw43lykp4"
   }
  },
  {
@@ -123384,6 +123659,36 @@
    "sha256": "1ip0n50ja1gky3rdqc0y7fgm9f8ihakc48y8rqbhcq439m278jpv"
   }
  },
+ {
+  "ename": "snippy",
+  "commit": "9e756440d19c99fd8daccbd1e4436217f78c6c7c",
+  "sha256": "1b06i7sb7073a344ybv6nlahn6iyy64n7ix8ysp5dmxp2irk0v62",
+  "fetcher": "github",
+  "repo": "MiniApollo/snippy",
+  "unstable": {
+   "version": [
+    20260727,
+    1742
+   ],
+   "deps": [
+    "yasnippet"
+   ],
+   "commit": "62ae0641a2a7872b891122d7fbe1451df89cb907",
+   "sha256": "1gnvq5lvw7fp3cz4siz81cid1p4zjlbz9168rirllhh74h0p3dxj"
+  },
+  "stable": {
+   "version": [
+    2,
+    0,
+    1
+   ],
+   "deps": [
+    "yasnippet"
+   ],
+   "commit": "62ae0641a2a7872b891122d7fbe1451df89cb907",
+   "sha256": "1gnvq5lvw7fp3cz4siz81cid1p4zjlbz9168rirllhh74h0p3dxj"
+  }
+ },
  {
   "ename": "snitch",
   "commit": "f9103b6c58996e75c0e5c23fc0fb12afd65424c0",
@@ -123581,17 +123886,17 @@
  },
  {
   "ename": "sol-mode",
-  "commit": "dd191adb618627038ce7aa0a6d9b6dd34e78ee8f",
-  "sha256": "0vxcq27shhnrawjd5f4wyljfb42v5wsqf0qgn3dnw0ii7yzgb725",
-  "fetcher": "codeberg",
+  "commit": "bfd86a9369771bf2058adb30099d0877c0ea6701",
+  "sha256": "0h1cq862dxa8fmxk3yg8xdckisczksyw6nxrlqf4gq4h1nz4qywd",
+  "fetcher": "github",
   "repo": "nlordell/sol-mode",
   "unstable": {
    "version": [
-    20250805,
-    2103
+    20260731,
+    808
    ],
-   "commit": "1379290f360fb3fea98ae397996b08d32372d77d",
-   "sha256": "1brq866b9wj7s6wrniqqapkf5cz820hfvjc9rc1yr5cmv3kv7ndc"
+   "commit": "0d66f4ea4a113520e17ed60ddc237395392402e9",
+   "sha256": "04s8jh1zskryqsrykqshyp2nrga4f3jx666vp5qkfiay6s6a65df"
   },
   "stable": {
    "version": [
@@ -123656,20 +123961,20 @@
   "repo": "bbatsov/solarized-emacs",
   "unstable": {
    "version": [
-    20260610,
-    1943
+    20260728,
+    833
    ],
-   "commit": "0d9d9efff196d8d8ee4ac606e70bf062a057136b",
-   "sha256": "12679vralilqxzdfkkylcxfj6qf74na0pakrbc4wqkqx8gak11vf"
+   "commit": "1443d6dce378ad2d65a8a8c45d5279481a79dfab",
+   "sha256": "1fya8yagymd3dvgnvbrrz2mxj9mjf981xdfp5dis57i6j69ifhks"
   },
   "stable": {
    "version": [
     2,
-    1,
+    2,
     0
    ],
-   "commit": "0972a0f1471ed67211b7c8918a3c049380050d7b",
-   "sha256": "17h3kncdkdnn2c64g0hlbl45yvv6vqvvy8akcgzn32iw7nlx7b9a"
+   "commit": "1443d6dce378ad2d65a8a8c45d5279481a79dfab",
+   "sha256": "1fya8yagymd3dvgnvbrrz2mxj9mjf981xdfp5dis57i6j69ifhks"
   }
  },
  {
@@ -125351,26 +125656,20 @@
   "repo": "Duncan-Britt/srs.el",
   "unstable": {
    "version": [
-    20260716,
-    2238
-   ],
-   "deps": [
-    "transient"
+    20260805,
+    231
    ],
-   "commit": "72b3db068a3b7a5e0a3f02d5f24434bec984225f",
-   "sha256": "1s9pv9y2hlgnwj8yr0f2n7c99cdybg7a63c5rqm86dgfpq03lxp0"
+   "commit": "6523b4a29b61cd0399110c0d401ed576a58b0d5d",
+   "sha256": "0p7mznr9wmb3dfxpw1bzf08378z0j0hb25cadsbsihprvq4cdaxx"
   },
   "stable": {
    "version": [
     1,
-    0,
-    1
-   ],
-   "deps": [
-    "transient"
+    1,
+    0
    ],
-   "commit": "57cf956a746c2f948b801514f62a55a97fb3ef22",
-   "sha256": "02jzidpc56pw54pf2781i4rsgbw7kcbhha2m1p3a1pkrbxjjpyxz"
+   "commit": "6523b4a29b61cd0399110c0d401ed576a58b0d5d",
+   "sha256": "0p7mznr9wmb3dfxpw1bzf08378z0j0hb25cadsbsihprvq4cdaxx"
   }
  },
  {
@@ -125948,14 +126247,14 @@
   "repo": "neeasade/stillness-mode.el",
   "unstable": {
    "version": [
-    20250307,
-    1608
+    20260731,
+    1405
    ],
    "deps": [
     "dash"
    ],
-   "commit": "05029febdb451941ed218e6ddbef5294776e31d4",
-   "sha256": "06gj5fjjq922fafn2wi8i0c6sx3s95zi17crmgv2dy0k1f4ljvkz"
+   "commit": "a4dde63e4f6632f5476a236d0647e16a3c8d846b",
+   "sha256": "0k51ynjns10laaj20f3pqd7y2zlac5dx4y2vgdynzw2g2wgc8lgb"
   }
  },
  {
@@ -126237,10 +126536,10 @@
   "unstable": {
    "version": [
     20260715,
-    1824
+    2318
    ],
-   "commit": "35e6e86195a1192822ed13090b60426d4a768d95",
-   "sha256": "0b8djf24rz2dvfv6i5z2588cvnawwv60fwy97483m5iafwardk0z"
+   "commit": "35ad8c18bc32b790b9b6f5ba6c0f8367f35564de",
+   "sha256": "1k0c54d3d1cqdizc0ws96y99dpwkd2jjbq3xkxa4pakv1ngnk8kq"
   },
   "stable": {
    "version": [
@@ -127163,11 +127462,11 @@
   "repo": "swift-emacs/swift-mode",
   "unstable": {
    "version": [
-    20260510,
-    616
+    20260801,
+    1244
    ],
-   "commit": "a4c54629ba946cf009631e25a11618e886e7b25d",
-   "sha256": "1isw98pz3kar0zffjqhfgs8l850n05ikxpnmnm7xa1r0634hlbz7"
+   "commit": "610b2c24433c11c30a39a6799af69b10cd3bec97",
+   "sha256": "1qjkka6fx9sw14gzjqmyiny0z1mvcyyzmr74a96vndfbx576i9xp"
   },
   "stable": {
    "version": [
@@ -127638,14 +127937,14 @@
   "url": "https://git.thanosapollo.org/synaxis",
   "unstable": {
    "version": [
-    20260713,
-    1937
+    20260804,
+    1538
    ],
    "deps": [
     "keymap-popup"
    ],
-   "commit": "fd0272e9a9dde9e31d592348638f62bcb3baebfe",
-   "sha256": "163d6qb3y3vpy72616pymhsriln9rrzawv1rcdf5iaf814qv1sah"
+   "commit": "262669b3bfafe9b8695a97a726f32b05e88bf00a",
+   "sha256": "1w7ca10phmsk40if7xxbhqnjfj1nyddsp412hbc3qqz1qiksr5c1"
   }
  },
  {
@@ -128358,14 +128657,14 @@
   "repo": "mclear-tools/tabspaces",
   "unstable": {
    "version": [
-    20260529,
-    1452
+    20260804,
+    2140
    ],
    "deps": [
     "project"
    ],
-   "commit": "d3a74c0d39a0029d956dc37ddbf540802fb76973",
-   "sha256": "1hgsg01l17l61g3ky6r7c6579bm9j1hm93chdajfnlzcpaz4b9p1"
+   "commit": "12178ee68b42fabf975e23c6bb1fda6fd318ee07",
+   "sha256": "1q0kf0ip43p11cphbaxs4jnxxhsb9xb4db5j27hqfcmlb6sy9kd5"
   }
  },
  {
@@ -128803,15 +129102,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20260711,
-    827
+    20260806,
+    845
    ],
    "deps": [
     "transient",
     "visual-fill-column"
    ],
-   "commit": "fc6a4d1ec6edba6b3c65b3f069cce0398c2fb7a5",
-   "sha256": "1lcv7nq08llr8s0yhjbaj33lk169nyn60ldrmvjkbdra8qzy9chp"
+   "commit": "c7273cce799d60b6c8bb470cfa26ed267324ff02",
+   "sha256": "12dli34j15d0rn32h5rbnlqj273rlfa1bmy0gaw0z6a57kksrw3a"
   },
   "stable": {
    "version": [
@@ -129012,15 +129311,16 @@
   "repo": "natelastname/template-dumper",
   "unstable": {
    "version": [
-    20240630,
-    2236
+    20260723,
+    1912
    ],
    "deps": [
     "f",
+    "templatel",
     "yasnippet"
    ],
-   "commit": "92fb170d572f044aaedaa2535990eba556347dfe",
-   "sha256": "1ai27rlll766vp1njwzhvayad4k386j9x1hx550j1a8in9kk3wbh"
+   "commit": "a60b7f840ffc1f2908e06baeff794f4026a0ca45",
+   "sha256": "0np64ingja8492jni21fr4rpnxggbj124y05z9hm5dgvlryl5s2k"
   }
  },
  {
@@ -129453,11 +129753,11 @@
   "repo": "milanglacier/termint.el",
   "unstable": {
    "version": [
-    20260517,
-    2050
+    20260804,
+    551
    ],
-   "commit": "f51ab6c4ef50eb8781560d3596335a6f7f668c7c",
-   "sha256": "0wdyv7spafhj5d2y6xwdnm0dd5xv4bnaa9pc2wr6pz1q4x1r8qws"
+   "commit": "bf97d0a417902417febc2b6925152dab5610057f",
+   "sha256": "1wfvri7gwy0ag5pdadhcwfj3071ffnrrqn7d1hsyvkjykg6snpki"
   },
   "stable": {
    "version": [
@@ -130269,21 +130569,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20260713,
-    813
+    20260803,
+    944
    ],
-   "commit": "fe08f6c48479e1f851390b0c88e6c5644a4e9ff6",
-   "sha256": "13fbxpzlysvj95y72a57hlkprkq3cmzg5if26fhzncc12359hfyq"
+   "commit": "941512b20c7b8460f73e75abdb20eef3bb6fb9b7",
+   "sha256": "0myszxddn30qpa3m9mwk16pfpsingdi50ahd7ds7xzadrzc9dh9f"
   },
   "stable": {
    "version": [
     2026,
-    7,
-    13,
+    8,
+    3,
     0
    ],
-   "commit": "fe08f6c48479e1f851390b0c88e6c5644a4e9ff6",
-   "sha256": "13fbxpzlysvj95y72a57hlkprkq3cmzg5if26fhzncc12359hfyq"
+   "commit": "941512b20c7b8460f73e75abdb20eef3bb6fb9b7",
+   "sha256": "0myszxddn30qpa3m9mwk16pfpsingdi50ahd7ds7xzadrzc9dh9f"
   }
  },
  {
@@ -130807,11 +131107,11 @@
   "repo": "aimebertrand/timu-macos-theme",
   "unstable": {
    "version": [
-    20260118,
-    2236
+    20260720,
+    2019
    ],
-   "commit": "5a1e080b831b18b01a012af661653e5ecdf0fad0",
-   "sha256": "1nny7fhbrjcyrk5a9aa5x39siqz1c9xjl31345yzvsnybq02gfd5"
+   "commit": "3f9019a1ea467058388d2919b3d75c1feb859d7d",
+   "sha256": "123l8lvirgjjx103m0nb583bwj67bqhkh1csi0299wjsj1gvwk4a"
   },
   "stable": {
    "version": [
@@ -131381,20 +131681,20 @@
   "repo": "bbatsov/tokyo-night-emacs",
   "unstable": {
    "version": [
-    20260528,
-    551
+    20260729,
+    1522
    ],
-   "commit": "92037072b6e9a48d5d736bf8a76731936ea94410",
-   "sha256": "13ya7p5ppd7p15q91g7a8yky85lzadii0ggchklxh8ipigsamrdh"
+   "commit": "e8e33fc282ccbeebe01f883fc0cd55ab9897321a",
+   "sha256": "013lfm8p46wpnz7jmkcjj9r9wdbfj5198qa1755qi82wy8yzpis3"
   },
   "stable": {
    "version": [
     1,
-    0,
+    1,
     0
    ],
-   "commit": "17856a5d0184512c165f06b32e0749230318086a",
-   "sha256": "0jbjvl70yvlqcz0xsgm0wf8s72j3pxnljxl4jdilhdqj7mfadba4"
+   "commit": "f206662f6fb8f04b69fec1d8f64b731fbc5d425f",
+   "sha256": "0iwxk8fmj23cxpzfb5nqkkqb02s5iilf8ixi8xpj37vja85dyvvd"
   }
  },
  {
@@ -132090,8 +132390,8 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20260701,
-    1255
+    20260806,
+    1211
    ],
    "deps": [
     "compat",
@@ -132099,14 +132399,14 @@
     "llama",
     "seq"
    ],
-   "commit": "3d20a780605f0a33d6360dc0a2ce9174c69a9a92",
-   "sha256": "0893jfiqqyxc54hbzspkp5mhfzj7s1nkdfdmrp590g559blcjhmg"
+   "commit": "0ec75dcce235f5ab3d39a02b878e6aaa78159b22",
+   "sha256": "0yq0r547x2k86mz0ckb66h0v6b39g3wc1fabl5jv7vwplcgwqmia"
   },
   "stable": {
    "version": [
     0,
     13,
-    5
+    7
    ],
    "deps": [
     "compat",
@@ -132114,8 +132414,8 @@
     "llama",
     "seq"
    ],
-   "commit": "3d20a780605f0a33d6360dc0a2ce9174c69a9a92",
-   "sha256": "0893jfiqqyxc54hbzspkp5mhfzj7s1nkdfdmrp590g559blcjhmg"
+   "commit": "0ec75dcce235f5ab3d39a02b878e6aaa78159b22",
+   "sha256": "0yq0r547x2k86mz0ckb66h0v6b39g3wc1fabl5jv7vwplcgwqmia"
   }
  },
  {
@@ -132570,26 +132870,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20260719,
-    1913
+    20260729,
+    1912
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "7a2b658586ad2108ff90fc978af1c4a33a44e07a",
-   "sha256": "1sik64yq1gv8rv4qhdlai40p1qck35yhb2vjvrbj8a87i2r5q97a"
+   "commit": "1a827f821fbcb967db5eecccd569b7fa4b93d152",
+   "sha256": "1ghn68xm57dv0x22jaac3dh69gpz087ll5rnrrpaqii9awlp1l3y"
   },
   "stable": {
    "version": [
     0,
     13,
-    73
+    75
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "7a2b658586ad2108ff90fc978af1c4a33a44e07a",
-   "sha256": "1sik64yq1gv8rv4qhdlai40p1qck35yhb2vjvrbj8a87i2r5q97a"
+   "commit": "1a827f821fbcb967db5eecccd569b7fa4b93d152",
+   "sha256": "1ghn68xm57dv0x22jaac3dh69gpz087ll5rnrrpaqii9awlp1l3y"
   }
  },
  {
@@ -133216,14 +133516,14 @@
   "repo": "meedstrom/truename-cache",
   "unstable": {
    "version": [
-    20260305,
-    246
+    20260726,
+    926
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6540dd050c0db1e73e03dfa6fe253dd5fb03b579",
-   "sha256": "09xjwyy388gc8bg3jvr21jaahfapfrr9jjiclq8qqx93pxz4lvfz"
+   "commit": "5de00fbb6df3e3636095dc02d5c726f200213753",
+   "sha256": "0b2y39g90xfyn60dalils7kkvlwyi51dm7il6gi7nf2bvg2wdh4n"
   },
   "stable": {
    "version": [
@@ -133246,11 +133546,11 @@
   "repo": "eshel/trust-manager",
   "unstable": {
    "version": [
-    20260426,
-    1205
+    20260724,
+    1957
    ],
-   "commit": "530c559ffa01b99ced8073ba4c74f1b8152a0ef2",
-   "sha256": "0h6v3dcczh8644n09ny9mwx3zb5vy4ydify24zf09f6wlkkhzr5b"
+   "commit": "0ff311bb59c9f1bb1ecdf413fa2bfa353bf389d7",
+   "sha256": "1s56vxyz287h4rwnr1zs3sq0dld2q3aljqylx18ff85k60qs89c7"
   },
   "stable": {
    "version": [
@@ -133511,11 +133811,11 @@
   "repo": "wmedrano/ttx-mode",
   "unstable": {
    "version": [
-    20260628,
-    418
+    20260724,
+    1803
    ],
-   "commit": "58f4d4b2de51cfc47f3320c88fdb679ac8df6758",
-   "sha256": "05l1ishm3cja05dx0g6w10ilya7161cxp0fd6ng9zkxasv82jdwg"
+   "commit": "ba9b25a63abdbd97775cd8f0a7e2b81b9410d872",
+   "sha256": "07ciflrn1wrkwn2d1x1chgj1j3a57cz23kqprs65kqy91d7clck3"
   }
  },
  {
@@ -133875,11 +134175,11 @@
   "repo": "pradyuman/typespec-ts-mode",
   "unstable": {
    "version": [
-    20251227,
-    2213
+    20260802,
+    453
    ],
-   "commit": "fcd43e13568c61772dbb344c6391c2933bd0a72e",
-   "sha256": "1xqssx6lvds261ym68pq6aq11njbr4qxajn0snblzidh53mvlk3i"
+   "commit": "2da8117b717f290a585a136bf03a6f0a23a4bb82",
+   "sha256": "00faqh2dsmavx98gs8w6iwndphvjyd3gaciclpb7af9x433dqfw8"
   }
  },
  {
@@ -133929,15 +134229,15 @@
   "repo": "mrkkrp/typit",
   "unstable": {
    "version": [
-    20220909,
-    1233
+    20260802,
+    937
    ],
    "deps": [
     "f",
     "mmt"
    ],
-   "commit": "6ad0d5a106c4a4428fd131653bbe7c0aab4b5f60",
-   "sha256": "0pbyy1cd98x000wrmqvdrbyj69vh6njr5ax4mgj9am1w3gik1s3s"
+   "commit": "82914a7a4c437762f51f366d2f5f0e8dbb6c222c",
+   "sha256": "1gwrld9acvh2fgr9sql2gba1k7prczx6bxy8xikw6aanjq6hwa89"
   },
   "stable": {
    "version": [
@@ -134335,20 +134635,19 @@
   "repo": "jdtsmith/ultra-scroll",
   "unstable": {
    "version": [
-    20260616,
-    2126
+    20260802,
+    1724
    ],
-   "commit": "5be267d2d92c230b4347e0769f584c71aec53589",
-   "sha256": "0lzycvg61lq0azc280bq4m0d1xrffrac966ax9qbnn5rxm78ikrp"
+   "commit": "e8c0a938bd03971ffd8beefbf01481e7a136b594",
+   "sha256": "1xyy11gdcjlrnykxq3yyygh6fpw655mk7j4r0i6b9vbbxg910mas"
   },
   "stable": {
    "version": [
     0,
-    6,
-    2
+    7
    ],
-   "commit": "f38653053b5c9bbe8dbcb6b2236ab8997fc2f9bb",
-   "sha256": "0ajynkiqiq7pvd7wqgf8wig8q288nsxixgl851bw0bjhivv32fmx"
+   "commit": "e8c0a938bd03971ffd8beefbf01481e7a136b594",
+   "sha256": "1xyy11gdcjlrnykxq3yyygh6fpw655mk7j4r0i6b9vbbxg910mas"
   }
  },
  {
@@ -134907,14 +135206,14 @@
   "repo": "tbanel/uniline",
   "unstable": {
    "version": [
-    20260721,
-    1504
+    20260727,
+    1729
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "dc31332675769a789da879608276ec7e5b964865",
-   "sha256": "1nb2slw8has9bs2xh78zdkhgadqslkgpvlc3iab89a50bpa2mdf1"
+   "commit": "7760d4ae1d111ac60e9d2ff6820315df72369b77",
+   "sha256": "15mml5d251k29l3vgxb38pg7n938lnk8xnjvjml36092a7k0inq4"
   }
  },
  {
@@ -134970,11 +135269,11 @@
   "repo": "fmguerreiro/unison-ts-mode",
   "unstable": {
    "version": [
-    20260720,
-    619
+    20260721,
+    405
    ],
-   "commit": "d46a659e2a884bd843da16b21b605755a2c3444f",
-   "sha256": "0nqynakmyr31am5zpnvvx4r866vxlivjxlnjrmp0nvb8ixxzybix"
+   "commit": "00cc3b64854afaec6d4ef38afd28ec06ffaa81ed",
+   "sha256": "07nhhr3r3lqknk92a1f6d8p54i359prn4h795gkq9ql4gkp1xs4m"
   },
   "stable": {
    "version": [
@@ -136800,25 +137099,25 @@
   "repo": "minad/vertico",
   "unstable": {
    "version": [
-    20260709,
-    1303
+    20260805,
+    1129
    ],
    "deps": [
     "compat"
    ],
-   "commit": "99b9ef78e653422466ee14f1672af3ee7f685ca4",
-   "sha256": "0dkrgvf8j5nayl4n48i4v66r4kw569m2j25p8cmwfab5d5g10p80"
+   "commit": "be96000c2b0b3501723291b3721ceba12f784dcd",
+   "sha256": "11np54843v3hh868d2chrvajgdrrcz8czfg9l9vcf46d2wmbwc78"
   },
   "stable": {
    "version": [
     2,
-    10
+    12
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6028bd3d32c99c28e2b938e5e5393ec3508d2424",
-   "sha256": "0hzl3p7b62f3p2419c5d7340h7y6ry2xhwdds166wfcgwpwnm7m6"
+   "commit": "be96000c2b0b3501723291b3721ceba12f784dcd",
+   "sha256": "11np54843v3hh868d2chrvajgdrrcz8czfg9l9vcf46d2wmbwc78"
   }
  },
  {
@@ -137687,11 +137986,11 @@
   "repo": "akermu/emacs-libvterm",
   "unstable": {
    "version": [
-    20260706,
-    1652
+    20260730,
+    1414
    ],
-   "commit": "9a32a4afce25647282bc8a8792468e41bc64adf4",
-   "sha256": "19y0vxlx90rx0sxrwa41h9rbvxwccls0lf9h7136xm4hsn5h2d9x"
+   "commit": "70921114908ebb260d6686db8cbe2445a64f90a2",
+   "sha256": "02xxrfvpm4kzgc5yxvi027q6dn7xwwd4birbkhwpr9yb7sj6kyr3"
   }
  },
  {
@@ -137910,8 +138209,8 @@
   "repo": "d12frosted/vulpea",
   "unstable": {
    "version": [
-    20260720,
-    628
+    20260807,
+    1118
    ],
    "deps": [
     "dash",
@@ -137919,13 +138218,13 @@
     "org",
     "s"
    ],
-   "commit": "f7a9e919ffd73109f545796e0b8f78f8bc3d0d1f",
-   "sha256": "1a5cwvsf4izxir1ynn4gqlkvdlvmgfx09zb8dfqr9cmd775fdw3i"
+   "commit": "50148723f24ee6632f5962f37dfed03025bc45c7",
+   "sha256": "15f7wwsb17p1jiw3wayqrmfm0adhpj3nkb7al1fbqkwvapzxgv5m"
   },
   "stable": {
    "version": [
     2,
-    6,
+    7,
     0
    ],
    "deps": [
@@ -137934,8 +138233,8 @@
     "org",
     "s"
    ],
-   "commit": "66bee1cc931d70f0ee31087e5d6217d9b65bf3a6",
-   "sha256": "05x7h6d5lb0qfd29ml1haplx9fyvha2lhfri3ivnq2l2382xf0s0"
+   "commit": "8f334b1f905f304163033cf5b4c9d1a7c536b3df",
+   "sha256": "07zlmz12vpl2srqqwylb3dpq26lx4c3r9rkc2h5w9vzjk4i2f0xk"
   }
  },
  {
@@ -137946,8 +138245,8 @@
   "repo": "d12frosted/vulpea-journal",
   "unstable": {
    "version": [
-    20260718,
-    532
+    20260730,
+    1852
    ],
    "deps": [
     "dash",
@@ -137955,8 +138254,8 @@
     "vulpea",
     "vulpea-ui"
    ],
-   "commit": "3bd4fbbae8deece4d595f39e6f629b6cfeaf888f",
-   "sha256": "0rkzbn9hp9bxyxh6wr2lkpy6dg1glfl87ah3a5r3rrh2dhhs64rv"
+   "commit": "48bdabab3bf61abe4c854128759f5e789d46b98e",
+   "sha256": "1g9br2c8c89cidgfc7whkprl8p84fagl3zhg4r513lan40w5fscc"
   },
   "stable": {
    "version": [
@@ -140215,30 +140514,30 @@
   "repo": "magit/with-editor",
   "unstable": {
    "version": [
-    20260701,
-    1252
+    20260731,
+    2234
    ],
    "deps": [
     "compat",
     "cond-let",
     "llama"
    ],
-   "commit": "45bfc6084f03e3aa7f4f8db20836d559186c5957",
-   "sha256": "12vh1p6zlqi7rv0xmd6v0mxyxyafh5izw9x990x5m9rrzxb5q306"
+   "commit": "a1f92a26e53033ec58e1d2ce9b132da7ebae816e",
+   "sha256": "03sm7vkdj0xs9r3y1pg6x3kjw21xs9hz9mrpfjhi76dwwcwjrsfh"
   },
   "stable": {
    "version": [
     3,
     5,
-    2
+    3
    ],
    "deps": [
     "compat",
     "cond-let",
     "llama"
    ],
-   "commit": "45bfc6084f03e3aa7f4f8db20836d559186c5957",
-   "sha256": "12vh1p6zlqi7rv0xmd6v0mxyxyafh5izw9x990x5m9rrzxb5q306"
+   "commit": "a1f92a26e53033ec58e1d2ce9b132da7ebae816e",
+   "sha256": "03sm7vkdj0xs9r3y1pg6x3kjw21xs9hz9mrpfjhi76dwwcwjrsfh"
   }
  },
  {
@@ -140298,14 +140597,14 @@
   "repo": "p3r7/with-shell-interpreter",
   "unstable": {
    "version": [
-    20230916,
-    1420
+    20260727,
+    1522
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "bef977d8058d26d82ab11a7227c88b3011edd127",
-   "sha256": "0v087wr1hgqi7ln9h5x26a4hbwi50lvk1q74inbbcdhij6ydknpn"
+   "commit": "8191d0b745dda30c7f6d225eb86598d8337c6b82",
+   "sha256": "0fm6dlgprddbscgbmc3wsk10j7p7y0kkyi6jw36296wks8x9q9mh"
   },
   "stable": {
    "version": [
@@ -140613,11 +140912,11 @@
   "repo": "martianh/wordreference.el",
   "unstable": {
    "version": [
-    20260509,
-    754
+    20260805,
+    1233
    ],
-   "commit": "6b1e321ec48ae6eadc06ed25f018c384e396644b",
-   "sha256": "1qsiwk6j73fvjhhwzf3qi5zhp59ix7h7fz3z6xp7vr7h6dyal2l9"
+   "commit": "b5bd5eab1e4981bae12d759da241d736cd0fa125",
+   "sha256": "00q05n0rzmi74laa103pdym3k3f5bqcv798v8s04hwlzrnzhkqgc"
   }
  },
  {
@@ -142351,11 +142650,11 @@
   "url": "https://www.yatex.org/hgrepos/yatex",
   "unstable": {
    "version": [
-    20250224,
-    1034
+    20260801,
+    451
    ],
-   "commit": "b00018b5a0b487be347d1abf944f8ae165c5a50b",
-   "sha256": "1lg8bxr8ykdvmrxrk49l9dhwh9xx0jniwr8hqipi7yxzxhhh48ry"
+   "commit": "6a0fea36298fdfdd32e8346eaa252cc358ec807a",
+   "sha256": "1gnvv6gqq49w17wxpbdxm74g8cvcssvfywvigx6fd5lwbg98cq41"
   },
   "stable": {
    "version": [
@@ -142501,15 +142800,15 @@
   "url": "https://git.thanosapollo.org/yeetube",
   "unstable": {
    "version": [
-    20260713,
-    333
+    20260804,
+    953
    ],
    "deps": [
     "compat",
     "keymap-popup"
    ],
-   "commit": "066bc1c2c06493d10388f8a0ecd8e90f8cd28532",
-   "sha256": "0m52fkv7zjz1iicq5qjxfmz3hcns99bc165r9wxy84j83lb6mry0"
+   "commit": "f26e5db739af35c99d44607ef0fe992bf69bb8dd",
+   "sha256": "193k3pjbvdwa9cjxzi9krmdr41rp9kcb7nzgl7iq5fyf4jj1xmgl"
   },
   "stable": {
    "version": [
@@ -142912,20 +143211,20 @@
   "repo": "bbatsov/zenburn-emacs",
   "unstable": {
    "version": [
-    20260601,
-    1829
+    20260726,
+    649
    ],
-   "commit": "8697934a57151de119744ea79fde83120e05b88d",
-   "sha256": "0g54j3n2khc470i80diqqdxds0xiysvwdjss3jmgdf73argslj1q"
+   "commit": "ae3c4d2db271c1a486f0dcb4f24a2bb80f24b67d",
+   "sha256": "1gyz8q4kr0balmabf1d1qrl1wciwbzc6hrsj0a1swcn10finv4ic"
   },
   "stable": {
    "version": [
     2,
-    10,
+    11,
     0
    ],
-   "commit": "8697934a57151de119744ea79fde83120e05b88d",
-   "sha256": "0g54j3n2khc470i80diqqdxds0xiysvwdjss3jmgdf73argslj1q"
+   "commit": "ae3c4d2db271c1a486f0dcb4f24a2bb80f24b67d",
+   "sha256": "1gyz8q4kr0balmabf1d1qrl1wciwbzc6hrsj0a1swcn10finv4ic"
   }
  },
  {
@@ -144134,14 +144433,14 @@
   "repo": "fourier/ztree",
   "unstable": {
    "version": [
-    20250209,
-    1933
+    20260726,
+    2324
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "9905f1be006fe02417fc6598be4990746053bbec",
-   "sha256": "0nhhiznr0ls26as1l6550idccmjvrsv4hh2amdw5lwakyz2lsz70"
+   "commit": "48f17807ac6c765a66cf29b2fcdd08f1aa7da7d6",
+   "sha256": "0wbrb5jadysyz4dcxl0hl0sq33qpr27rlmp9ac8sgyaw21x4rnha"
   }
  },
  {
@@ -144176,14 +144475,14 @@
   "repo": "mrkkrp/zzz-to-char",
   "unstable": {
    "version": [
-    20230704,
-    1306
+    20260802,
+    944
    ],
    "deps": [
     "avy"
    ],
-   "commit": "5945432d74feb2d1cd3520b185b3ab5dca35e0eb",
-   "sha256": "00kilm0m3v6rwbynf7y23011ac0s6jdh2xf71wzrp1577k4v9s5p"
+   "commit": "876cdbf60b53153bb73cabb876ab141e274b5482",
+   "sha256": "0vkq6h4kng2jb3adwassbfzwp4rkd7wv79d3zjvh10c4qzcja3sk"
   },
   "stable": {
    "version": [
