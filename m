From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] melpaPackages, melpaStablePackages: update on 2026-03-21 (from emacs-overlay)
Date: Sun, 22 Mar 2026 01:07:04 +0000
Message-ID: <502084.patch.2a2724f5fa3a@nixpkgs.nixlore.dev>
In-Reply-To: <502084@nixpkgs.nixlore.dev>
References: <502084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502084/commits/2a2724f5fa3a9903eb437659d3af68ed30cd2282
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emacs-overlay commit: 2f30afcd2ca141e1cf9745439fffcf5fb044dfc8
---
 .../elisp-packages/recipes-archive-melpa.json | 3366 ++++++++++-------
 1 file changed, 1901 insertions(+), 1465 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 7a56daf04b6a..21d73238ef92 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1599,20 +1599,20 @@
   "repo": "xenodium/acp.el",
   "unstable": {
    "version": [
-    20260221,
-    2307
+    20260320,
+    8
    ],
-   "commit": "49de56f0de328ad9022e2784f52acd73170f7e75",
-   "sha256": "081cjs8mvp8za8kxn1y908iwzarqdxx5pzx0b4wbas9ablqi8cp6"
+   "commit": "863f2d62c4b4da8b229581be42d490a7403b2eb1",
+   "sha256": "08918qmpn21rjpfiajvbax3a1zglyirc2dmg2sr2152hz1lmpf95"
   },
   "stable": {
    "version": [
     0,
     11,
-    1
+    2
    ],
-   "commit": "784b00017262260c2c718c98af98f16a2cc7bfdd",
-   "sha256": "1l1m5iwn15xp8h7q18fzmi0grr6cgyiy16dpkp1w8fsbd7n439pb"
+   "commit": "9737a9678a658a3289229d7d37459c84db1eef24",
+   "sha256": "1l3zjsfzwz6iy6lk4pq0385ycppwk5cdxk0is1kllysx084kfw9z"
   }
  },
  {
@@ -1670,21 +1670,21 @@
   "repo": "pauldub/activity-watch-mode",
   "unstable": {
    "version": [
-    20240313,
-    754
+    20260311,
+    835
    ],
    "deps": [
     "cl-lib",
     "json",
     "request"
    ],
-   "commit": "19aed6ca81a3b1e549f47867c924d180d8536791",
-   "sha256": "0nbpi5wxpzajdn85gl5zrv9blxd37jszrnn2r8j4y3xqxsx9d68m"
+   "commit": "1a950ad310cbd0511bb01744b20c7012a1c0b0e8",
+   "sha256": "09db80yirb0km0g56n72a95c0y5wr6vbq0dq4fjc2s0wj82idv5v"
   },
   "stable": {
    "version": [
     1,
-    5,
+    6,
     0
    ],
    "deps": [
@@ -1692,8 +1692,8 @@
     "json",
     "request"
    ],
-   "commit": "0189963cb60a0efdbb1cfd17641c06d16a74a974",
-   "sha256": "0k7ksh1d7cx5x64fbjakhxz3ab35m33sxf1dzmgymvw0xzdp9hs8"
+   "commit": "1a950ad310cbd0511bb01744b20c7012a1c0b0e8",
+   "sha256": "09db80yirb0km0g56n72a95c0y5wr6vbq0dq4fjc2s0wj82idv5v"
   }
  },
  {
@@ -2016,10 +2016,10 @@
  },
  {
   "ename": "afternoon-theme",
-  "commit": "bcccb562e0d35af65d57312f654d931db3964a4d",
-  "sha256": "0lb7qia4fqdz9jbklx4jiy4820dmblmbg7qpnww0pkqrc0nychh3",
+  "commit": "d5bd0ef4f625f73e5bed5dcacbdd5def6f297c52",
+  "sha256": "0vgxs8035yhkhklad84zc5q3wbgq4fcvxwmmvh9pal3bky1rh3mn",
   "fetcher": "github",
-  "repo": "ozanmakes/emacs-afternoon-theme",
+  "repo": "ozanvos/emacs-afternoon-theme",
   "unstable": {
    "version": [
     20140104,
@@ -2152,28 +2152,28 @@
   "repo": "xenodium/agent-shell",
   "unstable": {
    "version": [
-    20260224,
-    1533
+    20260319,
+    2358
    ],
    "deps": [
     "acp",
     "shell-maker"
    ],
-   "commit": "7f9e67da4593ed927901bbf2ae5025da25e98979",
-   "sha256": "1bybc78701r5m01vqkzw9v5h6ha9q82zxq7hbllqam227nzb22hj"
+   "commit": "62f12d077522d1f80f5b06bf28a31d292ec24a3d",
+   "sha256": "1cad2s21jfia9smm7m5avgrggxx312vw5cakpi1f44hbbf2c36ya"
   },
   "stable": {
    "version": [
     0,
-    41,
+    50,
     1
    ],
    "deps": [
     "acp",
     "shell-maker"
    ],
-   "commit": "a1803cd7848284e69f8d1379afc9b76fbea52383",
-   "sha256": "17ha385iafdyjmyljw52j63kq8jkh34q673jvb8wki5idhizxgzq"
+   "commit": "68b8c394a4838fb54f7dbfc70cee38e7310f03a3",
+   "sha256": "0njajpz51pbz4hqaq7lcvwaypilq1c9sdxsk6sdxgk1xpivqlxfb"
   }
  },
  {
@@ -2319,27 +2319,27 @@
   "repo": "tninja/ai-code-interface.el",
   "unstable": {
    "version": [
-    20260224,
-    346
+    20260319,
+    424
    ],
    "deps": [
     "magit",
     "transient"
    ],
-   "commit": "882c3b55bb5eb6911a92badfcd8845f940b6504a",
-   "sha256": "171drv7gk1bpg5mwkxib2snrymfdzqs48z10cch0a3gsxzv07lhr"
+   "commit": "e275cf8d8e50c6e59cb93e5c77b9930d6a8687e2",
+   "sha256": "1x85scg4v850mcn72hai12lyd5xfw53xjx3pm4iyn8ah9adx31y9"
   },
   "stable": {
    "version": [
     1,
-    52
+    60
    ],
    "deps": [
     "magit",
     "transient"
    ],
-   "commit": "74fd1c0b2db8dcc1c228633e950c434f8dfa6aa8",
-   "sha256": "1k7x84w6cfb8x7g2kpdg5h8lj5i9fshk6aib563c955zw3ygx282"
+   "commit": "3fb1dede39667578deac3728af3b831989904604",
+   "sha256": "1b4xlil1xs3xd1ips1yxwsdkx9rmjxzglsrdv4c72941kax18npx"
   }
  },
  {
@@ -2726,16 +2726,16 @@
   "repo": "jwiegley/alert",
   "unstable": {
    "version": [
-    20250823,
-    650
+    20260316,
+    2025
    ],
    "deps": [
     "cl-lib",
     "gntp",
     "log4e"
    ],
-   "commit": "79f6936ab4d85227530959811143429347a6971b",
-   "sha256": "06d51grlrc7cnjcgiwb7cjpfxdb3i3vxaicimghb0wp5l4rcbxm1"
+   "commit": "fb8f1fc7f769d7b3ed93b47bd8252f2947c96d9c",
+   "sha256": "194i2v6m2rdx5d32yrqvz8w2cmkyq3c56g3nfjkx02zwgmh4givy"
   },
   "stable": {
    "version": [
@@ -3058,11 +3058,11 @@
   "repo": "cryon/almost-mono-themes",
   "unstable": {
    "version": [
-    20250606,
-    1558
+    20250722,
+    1957
    ],
-   "commit": "20bdff33fc007d5ef41f065418bef2042daa9d3b",
-   "sha256": "09rp3plbcvd1xx63cqm9zc51hl26k6qgb6s8iacr2vh3cjz9jnxn"
+   "commit": "1b739fef5f26a64ea22736012c3899d70c83df2d",
+   "sha256": "0dqq21csyw5vsg3wdlqlqmaf8fsgqqk9sj731rzz9ic4yd9q5906"
   }
  },
  {
@@ -3544,11 +3544,11 @@
   "repo": "anki-editor/anki-editor",
   "unstable": {
    "version": [
-    20260108,
-    1020
+    20260317,
+    715
    ],
-   "commit": "d50f9e35015df768feeb7efab17f6af6f938ce13",
-   "sha256": "1k713drlqmy2yq4i32f5r6vi1shkw60kn66dv2yk60pb7fzlbyiq"
+   "commit": "982a9d141fe87b1378f6695c3804e30446cbeac2",
+   "sha256": "14bcsx9f0lcbmw709qgjb20yrqdc0dfkbv7dgq7qva0j86z0gkih"
   }
  },
  {
@@ -4077,11 +4077,11 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20260221,
-    2001
+    20260313,
+    35
    ],
-   "commit": "2bc2bb4cc2caad111e6f2f1b9daf20ec388101ff",
-   "sha256": "1vs532hjkwj19laigqvvk11r0gwhv5vd8v6wh5598dzmfw3yh4bm"
+   "commit": "e6e5d5523d229735ab5f8ec83e10beefcfd00d76",
+   "sha256": "1yf8ccaidk4swk67bhssgkslb6ymz6smhcqr2mpy13v4dp53zn7g"
   },
   "stable": {
    "version": [
@@ -4168,11 +4168,11 @@
   "repo": "apparmor/apparmor-mode",
   "unstable": {
    "version": [
-    20241014,
-    554
+    20260311,
+    140
    ],
-   "commit": "73c34f8e5a102da05d78bad12931c8e2c80352f2",
-   "sha256": "1m8qb0wryibbccbmz5h18rvjpfwzrvagwr41l6n4a8bka0mln40v"
+   "commit": "fd9c6f142602bf5ed730305419b2b7cad2269e57",
+   "sha256": "1xw2v51m7x68xx36z41qqxy1vwd3aszfz4qkx8bhdic7n7xqv9xy"
   }
  },
  {
@@ -4832,11 +4832,11 @@
   "repo": "jwiegley/emacs-async",
   "unstable": {
    "version": [
-    20251005,
-    634
+    20260318,
+    1803
    ],
-   "commit": "31cb2fea8f4bc7a593acd76187a89075d8075500",
-   "sha256": "1rfanavyv4x34xh5rlvh11m3ssrifzcm6l2vip02hgawih8yijqv"
+   "commit": "5faab28916603bb324d9faba057021ce028ca847",
+   "sha256": "06dgjq9ray9j5hcbm0dsrz8isbsn6yjxij01wcb65nk6npgf4ahc"
   },
   "stable": {
    "version": [
@@ -5143,16 +5143,16 @@
   "repo": "jyp/attrap",
   "unstable": {
    "version": [
-    20251221,
-    914
+    20260304,
+    1504
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "2cb8d146635a4e1fb92a027551253629c6f55a1b",
-   "sha256": "0ixxgp3fvx67a6a9xm4z25iaw9mbliyijxr30aj8pd3ski6i8c5b"
+   "commit": "ad1d9443fcd93e32f2aefadc5af2646701664581",
+   "sha256": "1dnr1gv6y0lsbxvnh6bxmb3z3hnh1240abjpjdr2yabaars7w85m"
   },
   "stable": {
    "version": [
@@ -5511,20 +5511,20 @@
   "repo": "emacscollective/auto-compile",
   "unstable": {
    "version": [
-    20260219,
-    2245
+    20260301,
+    1252
    ],
-   "commit": "fa5a6f1c7f372005ac0f3511b59fa5b417b090e9",
-   "sha256": "0j23ggl68f1sv4d72wbpymx7kcfklcfwm1fq3i2nxg6ymb9svp9f"
+   "commit": "cc51aea86617cab6cb1ef76672a343f2bf3206c1",
+   "sha256": "0pccv3jgl6grfl1rh0yspdcg2kfap0sn24gj5ps5vz6mqli85221"
   },
   "stable": {
    "version": [
     2,
     1,
-    2
+    3
    ],
-   "commit": "eaed414fa7dae04c7701dbc591de52fb3e81aa91",
-   "sha256": "02i7ak9sgzhfxyhil0w579d8xpa9p151l7x797pyv29ffi5brc4h"
+   "commit": "cc51aea86617cab6cb1ef76672a343f2bf3206c1",
+   "sha256": "0pccv3jgl6grfl1rh0yspdcg2kfap0sn24gj5ps5vz6mqli85221"
   }
  },
  {
@@ -5825,20 +5825,20 @@
   "repo": "LionyxML/auto-dark-emacs",
   "unstable": {
    "version": [
-    20260218,
-    1317
+    20260313,
+    2356
    ],
-   "commit": "280d9a6e6ab0ccb833185761734585344ce22095",
-   "sha256": "1z4v3wvay6fyighqs7j28zydv2hifym5gmv63dzqvsmimccxcap9"
+   "commit": "6d1e8d2fc493dccbf05c9191611805c7e7881c70",
+   "sha256": "0kvjvvabhawix12aj5d973917m2cwc1slhn3jgb6m2nzalr49gi6"
   },
   "stable": {
    "version": [
     0,
     13,
-    9
+    10
    ],
-   "commit": "280d9a6e6ab0ccb833185761734585344ce22095",
-   "sha256": "1z4v3wvay6fyighqs7j28zydv2hifym5gmv63dzqvsmimccxcap9"
+   "commit": "6d1e8d2fc493dccbf05c9191611805c7e7881c70",
+   "sha256": "0kvjvvabhawix12aj5d973917m2cwc1slhn3jgb6m2nzalr49gi6"
   }
  },
  {
@@ -7220,11 +7220,11 @@
   "repo": "tinted-theming/base16-emacs",
   "unstable": {
    "version": [
-    20260222,
-    204
+    20260308,
+    202
    ],
-   "commit": "639f5ff740ec5ec2d7debad1349fe1d130528ff1",
-   "sha256": "0n9anahkbf76mw7mrbc9xk1q1wpr9rkh5vwga8nrgp2vhsx17xs6"
+   "commit": "bc203c6dd6de644eadda6af53d818bd04ba0d726",
+   "sha256": "03qifq69mhn2gvskzf0pjc2p973m6aa7vkpym4rsk6l8g0rwk4la"
   },
   "stable": {
    "version": [
@@ -8117,19 +8117,20 @@
   "repo": "kristjoc/bible-gateway",
   "unstable": {
    "version": [
-    20260223,
-    1906
+    20260310,
+    1314
    ],
-   "commit": "b4cf300c1335dfe8210da05af0a8f3bf18b8f5d3",
-   "sha256": "048mw5dfpmrdq4sxpci1jrazvlizy4dz7lk95kqhvf7zdp70lywi"
+   "commit": "0279e0a9026566b31d8bea71d1f46b12cb1ffc2b",
+   "sha256": "1g848vdlsxrls4pl4waf16c64jgkv7r3c0yyvpkx0yhlcjf3dx5c"
   },
   "stable": {
    "version": [
     1,
-    6
+    6,
+    2
    ],
-   "commit": "b0fb2c0fcbb5f178061b5b4bbe6ea17adabe7c36",
-   "sha256": "0df3gmj1qcyqn14w33dhbm7wxikvwl38ws91h33dwl63q2zjb64n"
+   "commit": "0279e0a9026566b31d8bea71d1f46b12cb1ffc2b",
+   "sha256": "1g848vdlsxrls4pl4waf16c64jgkv7r3c0yyvpkx0yhlcjf3dx5c"
   }
  },
  {
@@ -9154,14 +9155,14 @@
   "repo": "lapislazuli/blue.el",
   "unstable": {
    "version": [
-    20260129,
-    2241
+    20260308,
+    905
    ],
    "deps": [
     "magit-section"
    ],
-   "commit": "858b630b49a97030d5f828d1e7fddece4055a7a7",
-   "sha256": "03wbrdbq48jmqy1fgrrfd8291gbmgz9n6vzn16jfknizixijkpvq"
+   "commit": "dfac707031b7f460440a088e18b1f6185ff18007",
+   "sha256": "0yczp2jbxz27baangsq5iylskmnkvpds3v08jfmmck1i7shc83c3"
   }
  },
  {
@@ -9564,28 +9565,28 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20260217,
-    2111
+    20260315,
+    2118
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "6edbdfc3ef39539e36dd91512e98637fb27f9e76",
-   "sha256": "1ap6wg9yl7w11rb1g4wnzm1khfrarpj8ag9gg3zj27s0aqaf1v2c"
+   "commit": "6fbd5c4e899f377a869c20853bf7a29c0d18d281",
+   "sha256": "1np98dd6z266cqkfrvaii86cpw5lsa95x7b8p7l1fgl8079mw9p5"
   },
   "stable": {
    "version": [
     4,
     4,
-    1
+    2
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "99933c616380fdcdf3732644d7d69b7c5d54d4bf",
-   "sha256": "1wkd8p6iwk3pvi115ml848gsxcc48ddl226kgd08awimgqidzhs1"
+   "commit": "e396a38138a3c991d34b6ab90eada83c3123536e",
+   "sha256": "00zkwjxkiypj20q1m4yqp9nf81f93js46cv2xkmx7lj7ldyg2cfc"
   }
  },
  {
@@ -10219,6 +10220,30 @@
    "sha256": "02qxwhrcfmrsbrh90fjxf97rpqqj92p32hjhpyi17y9ky1g5x68x"
   }
  },
+ {
+  "ename": "buffer-guardian",
+  "commit": "60910110085e20d0b1d4b4aeb180a358da64e55b",
+  "sha256": "1pzbgfm1q40xcdgn1lbx7gygi16d7pvhdda3g2z2szgv0zx33p2r",
+  "fetcher": "github",
+  "repo": "jamescherti/buffer-guardian.el",
+  "unstable": {
+   "version": [
+    20260316,
+    1912
+   ],
+   "commit": "0bffb2bf0ab5b54e1dd61b773cb453f8dff33636",
+   "sha256": "1xp8hhys1x278dskwzfrc5f92jzzjhq2csnndjhy1n3fxqi3gabi"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "commit": "0bffb2bf0ab5b54e1dd61b773cb453f8dff33636",
+   "sha256": "1xp8hhys1x278dskwzfrc5f92jzzjhq2csnndjhy1n3fxqi3gabi"
+  }
+ },
  {
   "ename": "buffer-manage",
   "commit": "28f8f376df810e6ebebba9fb2c93eabbe3526cc9",
@@ -10359,20 +10384,20 @@
   "repo": "jamescherti/buffer-terminator.el",
   "unstable": {
    "version": [
-    20260222,
-    340
+    20260319,
+    2104
    ],
-   "commit": "eeaefca1860f62c5b7ff11f7a0550d7b11892151",
-   "sha256": "1pncz0iam7z7sf8zk4k4zwpd2c2daf5hg2xd5v5hgcm2v2mwwzd9"
+   "commit": "a362eea9699a54d7c64c9d83a8b17c0218b6d17e",
+   "sha256": "00c9bsfqacn408xyh51izx1ilqd5zdwagczpk88qh4dn4lzbm9gc"
   },
   "stable": {
    "version": [
     1,
     2,
-    0
+    1
    ],
-   "commit": "28def905e7d01fb24369b104e1bd1d7bdac8811c",
-   "sha256": "1rj83kkbcyfjpk61x8av0zf2xq86irwspw9qgxvvl68nj3s0zhrd"
+   "commit": "a362eea9699a54d7c64c9d83a8b17c0218b6d17e",
+   "sha256": "00c9bsfqacn408xyh51izx1ilqd5zdwagczpk88qh4dn4lzbm9gc"
   }
  },
  {
@@ -10476,11 +10501,11 @@
   "repo": "jamescherti/bufferfile.el",
   "unstable": {
    "version": [
-    20260215,
-    2013
+    20260314,
+    1907
    ],
-   "commit": "6c3a089b3b25a26880f672a900402d59b638837d",
-   "sha256": "0q5ifzvqmjv0cbpwaxwvjy1f9dh4c934f8r1jrymv773c8ddgib7"
+   "commit": "9130b90849f3c8f0f77918ba06c18cb144d93afa",
+   "sha256": "05vjrvr0nl08asj7avixinyzwx9axk1ydkxfqn0pfnq8j09slciz"
   },
   "stable": {
    "version": [
@@ -11654,14 +11679,14 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20260124,
-    924
+    20260311,
+    1654
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2b2a5c5bef16eddcce507d9b5804e5a0cc9481ae",
-   "sha256": "18pdm8dlvzjry7xxx3yyka7rmrx94cvwkhwiagxcfprk6yinx21z"
+   "commit": "a326a0575fe5ca574f6607557dbb8bd6ce83dbbd",
+   "sha256": "1a6h79v6jpr0k6p01f4ndfkxbi51yw3wsj94k54b8vasd4kbrhzb"
   },
   "stable": {
    "version": [
@@ -11692,11 +11717,11 @@
   "stable": {
    "version": [
     1,
-    3,
+    4,
     0
    ],
-   "commit": "7dbb95989721016f8b590245ec7528c6ff03d1fe",
-   "sha256": "18pv2nkqbr8ypajm4vk64dkrcnlganwd9qqnzgabvbsr60s77xky"
+   "commit": "8b892a8a11a632f5d52b877a49728808a142379a",
+   "sha256": "17dmyq3v6xj2zphbr52rirbq7bwxw9gg0lalwsv03y8lkhw4ms0a"
   }
  },
  {
@@ -11982,28 +12007,28 @@
   "repo": "kickingvegas/casual",
   "unstable": {
    "version": [
-    20260223,
-    2338
+    20260303,
+    11
    ],
    "deps": [
     "csv-mode",
     "transient"
    ],
-   "commit": "a68d05609cc40905618b72b8cadbbdde833e428e",
-   "sha256": "1cahqzz1r7lzbqk57ncikavkd4sbw4jcrl8mlb4i7chf575k0ipv"
+   "commit": "0b04ad703efad2a53a3c756c02784e819d0f8b4e",
+   "sha256": "1nf1n921bml896n2r9jxgin4aha21lj7nh5b9xalzxw16wwswx72"
   },
   "stable": {
    "version": [
     2,
     14,
-    2
+    3
    ],
    "deps": [
     "csv-mode",
     "transient"
    ],
-   "commit": "a68d05609cc40905618b72b8cadbbdde833e428e",
-   "sha256": "1cahqzz1r7lzbqk57ncikavkd4sbw4jcrl8mlb4i7chf575k0ipv"
+   "commit": "0b04ad703efad2a53a3c756c02784e819d0f8b4e",
+   "sha256": "1nf1n921bml896n2r9jxgin4aha21lj7nh5b9xalzxw16wwswx72"
   }
  },
  {
@@ -12136,11 +12161,11 @@
   "repo": "catppuccin/emacs",
   "unstable": {
    "version": [
-    20260128,
-    702
+    20260308,
+    1954
    ],
-   "commit": "7cd71f94865674eccde8e3c17175e12942a9e047",
-   "sha256": "0wpvykz8gyb155ysm5skmqqmk58x54l096vj158jrjp4hk35gprb"
+   "commit": "fe6ed3d4e785d4b2bd484ae533439bea30592a4f",
+   "sha256": "0wak6f00kg94qs7cg17ay4fy9z7aachxkxgy50r03gzp3zafdg7v"
   },
   "stable": {
    "version": [
@@ -12625,7 +12650,7 @@
   "repo": "worr/cfn-mode",
   "unstable": {
    "version": [
-    20260215,
+    20260315,
     907
    ],
    "deps": [
@@ -12633,8 +12658,8 @@
     "s",
     "yaml-mode"
    ],
-   "commit": "1fdc8b07baf82ad57cbede472d999fd6e5223042",
-   "sha256": "0c36n9mw83xam3s8f1zf27a128ymxg8fg4wx44c4sy64by6x0nz4"
+   "commit": "56bec3710bee04349aae12b2d22d0ec875bd7934",
+   "sha256": "17is38g5fi3zhj43bmgxnm48816ba6xvkfzmk935rp7d6dh6xzp9"
   },
   "stable": {
    "version": [
@@ -13586,8 +13611,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20260221,
-    612
+    20260312,
+    626
    ],
    "deps": [
     "clojure-mode",
@@ -13599,8 +13624,8 @@
     "spinner",
     "transient"
    ],
-   "commit": "75dc57aebed59212952595684b9aae60f95c94a6",
-   "sha256": "04h188rk3c5r56aa5jf65nh6q9wnfsi72nbpvl3l8a3pv15fqslf"
+   "commit": "edd8177c44550191d9e5f391b77ac9de01371bec",
+   "sha256": "1452hfg4lhdsq92x8pzpda38d320x0fgwpf2n9h8j93ynxmmm7g4"
   },
   "stable": {
    "version": [
@@ -13821,14 +13846,14 @@
   "repo": "emacs-circe/circe",
   "unstable": {
    "version": [
-    20251013,
-    1911
+    20260315,
+    1435
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "e909ff49e59c396b19564855a3f282684a4e716e",
-   "sha256": "09ziy6q2m1sz6da9jnny4yacnypylgmjbyi7qiiq7qwx6mgkc3zm"
+   "commit": "f717332348e4b59499dbf60c56155d9f03cd9303",
+   "sha256": "01z41abbhp2plsa9qq28rx16mzflzr1vmy4b2h1fmw4qiqafs9r4"
   },
   "stable": {
    "version": [
@@ -13949,16 +13974,16 @@
   "repo": "pprevos/citar-denote",
   "unstable": {
    "version": [
-    20251220,
-    2230
+    20260302,
+    507
    ],
    "deps": [
     "citar",
     "dash",
     "denote"
    ],
-   "commit": "0c04d022ff2c992ec233938a14cbfc4f4914c431",
-   "sha256": "18x45fkadz1mx1qq3q5rgxmcws1pqkv4dxvkwarp49x23fm7mvjq"
+   "commit": "7b2414c116ffff347a6be22a562fdc69a3ff9578",
+   "sha256": "0hssi219lxmw9jljybp58rq28xr4dmlhwlrs7pvhrxx48psq3dzq"
   },
   "stable": {
    "version": [
@@ -14073,6 +14098,36 @@
    "sha256": "0iwhwfllbcd938qkvh5m5cn6s8pn01xb02yjbv1hl4jpiayianqa"
   }
  },
+ {
+  "ename": "citar-typst",
+  "commit": "f964601979725679a35af1ec4787ca57dd9338fb",
+  "sha256": "1scjsr4nsymlvrvbwry8n0ql5qfrgxrhq6pkv35mxmqhgil326fw",
+  "fetcher": "codeberg",
+  "repo": "ashton314/citar-typst",
+  "unstable": {
+   "version": [
+    20260301,
+    2247
+   ],
+   "deps": [
+    "citar"
+   ],
+   "commit": "5ce419484e3bb27d8f3ba116ce9d1fd959fc549b",
+   "sha256": "1kz2blk3dyzc35wp226ax8g6dipvvnsm1q5s4zf9qf1by96k5qd2"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "deps": [
+    "citar"
+   ],
+   "commit": "5ce419484e3bb27d8f3ba116ce9d1fd959fc549b",
+   "sha256": "1kz2blk3dyzc35wp226ax8g6dipvvnsm1q5s4zf9qf1by96k5qd2"
+  }
+ },
  {
   "ename": "citeproc",
   "commit": "20aa56e9a4809cee1082224b1b4e65921a48bda1",
@@ -14309,8 +14364,8 @@
   "repo": "yuya373/claude-code-emacs",
   "unstable": {
    "version": [
-    20250919,
-    1908
+    20260227,
+    1055
    ],
    "deps": [
     "markdown-mode",
@@ -14318,13 +14373,13 @@
     "transient",
     "vterm"
    ],
-   "commit": "56cccf63709b305bfd74ab72f20bd9d3b12f7d09",
-   "sha256": "0hvmvp5yq0pidb5mry68pc0lirz3b61cyh25am60432xdkq2pv74"
+   "commit": "0c3019819ce870619d4425cebf7286e03e531c66",
+   "sha256": "08l8pg2v7gi25nvijbxfazqw9syqkkjbrqld3hz5h7w1nyiwp35q"
   },
   "stable": {
    "version": [
     0,
-    7,
+    8,
     1
    ],
    "deps": [
@@ -14333,8 +14388,8 @@
     "transient",
     "vterm"
    ],
-   "commit": "56cccf63709b305bfd74ab72f20bd9d3b12f7d09",
-   "sha256": "0hvmvp5yq0pidb5mry68pc0lirz3b61cyh25am60432xdkq2pv74"
+   "commit": "0c3019819ce870619d4425cebf7286e03e531c66",
+   "sha256": "08l8pg2v7gi25nvijbxfazqw9syqkkjbrqld3hz5h7w1nyiwp35q"
   }
  },
  {
@@ -14451,11 +14506,11 @@
   "repo": "NicholasBHubbard/clean-kill-ring.el",
   "unstable": {
    "version": [
-    20250926,
-    1623
+    20260306,
+    2122
    ],
-   "commit": "60172fc644d68c55b1c15c7fe1a09a63589a1d43",
-   "sha256": "0sxfx0nr8v82ibdy55xbpq063hmw2pq78pc84464fpr35gw3yz26"
+   "commit": "23ce71747f7440eff6368ed045133c3ae694b6fb",
+   "sha256": "0jric8ff8w8bc2g26sqzhmwrwlzv1dg9jqpgp4db8nm9vlzbv9q0"
   }
  },
  {
@@ -14846,11 +14901,11 @@
   "repo": "erickgnavar/cloak-mode",
   "unstable": {
    "version": [
-    20230130,
-    613
+    20260309,
+    1455
    ],
-   "commit": "ca0896dfd0a0ee549150233ebd96aa0f65b56afb",
-   "sha256": "1ih51q5sc2gri2lyy2qi3w6jijr5khcr4whnv8g34v8xq6pyrxys"
+   "commit": "ba182aafebe901aeb33f879058381866d0076186",
+   "sha256": "0xvqf14b7wxz1vkb7s5b6yn6d2lrgj2xdnmwv3bqhj6gh467r6c3"
   }
  },
  {
@@ -15028,20 +15083,20 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20260220,
-    1418
+    20260318,
+    1740
    ],
-   "commit": "4bccd24fc680238f8d29fee1629401f620d50ca6",
-   "sha256": "0jagkbm0qssxgj342rva9bcwya5r3w7ihzdsbyyqkdvi468vyq2d"
+   "commit": "9b6098e276f16a8f57dada1a4f93016df9409314",
+   "sha256": "09g6syjfprm1y0izm5s466p7wqzbyvi5rp2l54fl34lxa6bjhly8"
   },
   "stable": {
    "version": [
     5,
-    21,
+    22,
     0
    ],
-   "commit": "f1cd680918d6e3c28247b54fb199e186ef9cfd9d",
-   "sha256": "0h9qcdvdcl72231wm4x31nbwsihj4bwd179y2gxi6mr2q9yzbm1z"
+   "commit": "6314697ed8042db9341a11d1a330c305a3c36f37",
+   "sha256": "134hqp438x6mnxhxnz4dbx1939101mb3ky3zh4h98jq6swd74zhl"
   }
  },
  {
@@ -15052,26 +15107,26 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20260219,
-    2144
+    20260303,
+    2116
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "b9a648b148487677323c853d1c600be4e65d9351",
-   "sha256": "1ya14scpv4yrjymy51x68r6m5wk58rzp5nm64g98xly0cfr5p91p"
+   "commit": "6314697ed8042db9341a11d1a330c305a3c36f37",
+   "sha256": "134hqp438x6mnxhxnz4dbx1939101mb3ky3zh4h98jq6swd74zhl"
   },
   "stable": {
    "version": [
     5,
-    21,
+    22,
     0
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "f1cd680918d6e3c28247b54fb199e186ef9cfd9d",
-   "sha256": "0h9qcdvdcl72231wm4x31nbwsihj4bwd179y2gxi6mr2q9yzbm1z"
+   "commit": "6314697ed8042db9341a11d1a330c305a3c36f37",
+   "sha256": "134hqp438x6mnxhxnz4dbx1939101mb3ky3zh4h98jq6swd74zhl"
   }
  },
  {
@@ -15145,11 +15200,11 @@
   "repo": "clojure-emacs/clojure-ts-mode",
   "unstable": {
    "version": [
-    20260223,
-    1813
+    20260317,
+    731
    ],
-   "commit": "f47fefb5d7d6fed24314ae317acf4d0fb96dccd6",
-   "sha256": "0pkhnz6c24bqdsavc61hpahn1m9h7nr8flyk0l9fl9i03dld77sh"
+   "commit": "54fda4909344f0deed0f60d7a845caab74b22054",
+   "sha256": "1768x5bag27y0lm375hibz64dxwazh422c4lhqrsfkv9admkxvxr"
   },
   "stable": {
    "version": [
@@ -15400,20 +15455,20 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20260127,
-    1603
+    20260317,
+    1329
    ],
-   "commit": "53ae242d55f89bee1f44ecc6e2fc460ae0f92f20",
-   "sha256": "0p93lkbqcmsmrvpsa7xs8iagm9lv69x725l55yq6vqcq8jyikx7k"
+   "commit": "84aeddb4ea8211e0e9321789a7c8a75ee236f7b9",
+   "sha256": "0jrsfx40g7ngvj9h76p66jsrpk8ps6081a0dm1qzkwy23zgwi9zx"
   },
   "stable": {
    "version": [
     4,
-    2,
-    3
+    3,
+    0
    ],
-   "commit": "53ae242d55f89bee1f44ecc6e2fc460ae0f92f20",
-   "sha256": "0p93lkbqcmsmrvpsa7xs8iagm9lv69x725l55yq6vqcq8jyikx7k"
+   "commit": "84aeddb4ea8211e0e9321789a7c8a75ee236f7b9",
+   "sha256": "0jrsfx40g7ngvj9h76p66jsrpk8ps6081a0dm1qzkwy23zgwi9zx"
   }
  },
  {
@@ -15749,19 +15804,19 @@
   "repo": "f4ban/codespaces.el",
   "unstable": {
    "version": [
-    20260224,
-    403
+    20260305,
+    2229
    ],
-   "commit": "16e5fc290532847c1dc3ced23533376880e44267",
-   "sha256": "02izh145v7b05il9vqdqyi3lmacpimvvy4ihiwnfjmzddlvm5cra"
+   "commit": "33161d6ac6fd3b57df896f8969566f50f37bd3ce",
+   "sha256": "1rdb313na34pacn5slvi01ggcv9j2mbhzvra43nvjq30dxxahdh0"
   },
   "stable": {
    "version": [
     0,
-    1
+    3
    ],
-   "commit": "c4757e73e845895e8368fe621fa2bb2bd5a6d49c",
-   "sha256": "0yg2v8q7w5siyrq5jfsdjm8a4jx9mqlqyw6k69snsj95kzgj11g6"
+   "commit": "33161d6ac6fd3b57df896f8969566f50f37bd3ce",
+   "sha256": "1rdb313na34pacn5slvi01ggcv9j2mbhzvra43nvjq30dxxahdh0"
   }
  },
  {
@@ -16934,15 +16989,15 @@
   "repo": "emacs-eask/company-eask",
   "unstable": {
    "version": [
-    20260224,
-    1651
+    20260301,
+    1017
    ],
    "deps": [
     "company",
     "eask"
    ],
-   "commit": "748c53fe1530c7b75682d78128f85326e41432d6",
-   "sha256": "1w0vj9ivm4lhxvrwfaarb2jqcc40n4nqysrzsdn9hwbzwz421caz"
+   "commit": "94447ebd18b0003d0941ec1e7d027c8d95216411",
+   "sha256": "0wji1p43vsnpr3gpvxy434kzyxrs4ciivi96jgnjsn2rp4w2b1lb"
   },
   "stable": {
    "version": [
@@ -18467,11 +18522,11 @@
   "repo": "jamescherti/compile-angel.el",
   "unstable": {
    "version": [
-    20260224,
-    27
+    20260320,
+    121
    ],
-   "commit": "4d9d1db237189720eb72aff24c05ba18ebe06423",
-   "sha256": "1x1j0pz8lhlzbs1iarxh3xix6m93yjz4iidf9pmbqm0r1r6s6yd5"
+   "commit": "ebb50b50122ff373e850e7f95b1873e7a4a19f85",
+   "sha256": "02lasff691gx0kykamqkfv9rn9agz22446q32ws5qvz4qr6nh6ph"
   },
   "stable": {
    "version": [
@@ -18882,6 +18937,21 @@
    "sha256": "09vq7hcsw4027whn3xrnfz9hkgkakva619hyz0zfgpvppqah9n1p"
   }
  },
+ {
+  "ename": "conflict-buttons",
+  "commit": "10af558c496c5f7ca335d21d063ad92ed644f76d",
+  "sha256": "0issgwldwx26mjx1md7459rpq01a5mw5v3aa27q21za5dbzpydfq",
+  "fetcher": "git",
+  "url": "https://git.andros.dev/andros/conflict-buttons.el",
+  "unstable": {
+   "version": [
+    20260223,
+    740
+   ],
+   "commit": "22af851d6a0cdd226ef7ba0db54fa096c8ddf235",
+   "sha256": "04lhpl1fb6ncg2li07szk4yw7ix9xp657q5f72gcm1yxa1fynvnx"
+  }
+ },
  {
   "ename": "conkeror-minor-mode",
   "commit": "1e6aed365c42987d64d0cd9a8a6178339b1b39e8",
@@ -19011,25 +19081,25 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20260205,
-    2051
+    20260309,
+    1542
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d1d39d52151a10f7ca29aa291886e99534cc94db",
-   "sha256": "1ck0g1l11knb9x13jmga1w67r7lfh5ajk6fnwdbd0yxfnkx44gqg"
+   "commit": "f8c2ef57e83af3d45e345e5c14089f2f9973682b",
+   "sha256": "0la70jnf14aqaa23ym5phamjay4l4fy3vmizplljli63q8jf89qk"
   },
   "stable": {
    "version": [
     3,
-    3
+    4
    ],
    "deps": [
     "compat"
    ],
-   "commit": "312f2db1a23ef5428ab9553679147d5ff3a4e57d",
-   "sha256": "1q046nfhikklz137yccsxnak91hdh38gjpl1nbssh0nmqcfgkmvs"
+   "commit": "f8c2ef57e83af3d45e345e5c14089f2f9973682b",
+   "sha256": "0la70jnf14aqaa23ym5phamjay4l4fy3vmizplljli63q8jf89qk"
   }
  },
  {
@@ -20118,8 +20188,8 @@
   "repo": "copilot-emacs/copilot.el",
   "unstable": {
    "version": [
-    20260225,
-    538
+    20260316,
+    2135
    ],
    "deps": [
     "compat",
@@ -20127,23 +20197,23 @@
     "jsonrpc",
     "track-changes"
    ],
-   "commit": "0e1c017162f50dbceb32cd00d4d6d41ddde71b2b",
-   "sha256": "1p3dwn34cb8k6pw2y2dirnp2gymxin4njs0wdcm1n5l2ci1vhrzx"
+   "commit": "c8c06efaa508569e13d7191882ae33435bb14543",
+   "sha256": "1xvhfwgddms0cxhi9pn75vb6qsd6gqfv8s59xjk9ilh57nvwzqfn"
   },
   "stable": {
    "version": [
     0,
-    3,
+    5,
     0
    ],
    "deps": [
+    "compat",
     "editorconfig",
-    "f",
     "jsonrpc",
     "track-changes"
    ],
-   "commit": "b98754712ad05282e1bb392bb35e5918ed35c9b6",
-   "sha256": "0n1kpjkr6vdfpb20x28bsg14piqv9vl0iz0jswc5qm0qgdmi23ah"
+   "commit": "c8c06efaa508569e13d7191882ae33435bb14543",
+   "sha256": "1xvhfwgddms0cxhi9pn75vb6qsd6gqfv8s59xjk9ilh57nvwzqfn"
   }
  },
  {
@@ -20154,8 +20224,8 @@
   "repo": "chep/copilot-chat.el",
   "unstable": {
    "version": [
-    20260123,
-    937
+    20260316,
+    846
    ],
    "deps": [
     "aio",
@@ -20167,8 +20237,8 @@
     "shell-maker",
     "transient"
    ],
-   "commit": "753ebc4ae466c8716be8de0d169393f730c999f6",
-   "sha256": "11f3i27yi5f9v61wmhwl35awidkv7jn285pq4jq9zrwzv8cp6zm6"
+   "commit": "07aa0bce626da5fa656f14474d24b4d01dce7091",
+   "sha256": "0cbl5sw6psyiqrk12h9i2gl2iavi0cday5f0yz1y6dak0nbn88p8"
   },
   "stable": {
    "version": [
@@ -20339,25 +20409,25 @@
   "repo": "minad/corfu",
   "unstable": {
    "version": [
-    20260210,
-    915
+    20260309,
+    1551
    ],
    "deps": [
     "compat"
    ],
-   "commit": "abfe0003d71b61ffdcf23fc6e546643486daeb69",
-   "sha256": "1v8y941pf3q03pva9pma2pykmb8nl9sdl7ydcph798yfcsw0p6xr"
+   "commit": "d2a995c5c732d0fc439efe09440870a9de779a74",
+   "sha256": "0hb9ycq6v28nkx0qbczfks4hz26g1d1bdb48ylxb9pd26irxb9pm"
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
-   "commit": "fbbcdf9578a8fbea4d6956fc3bdf2dcb776b8d8b",
-   "sha256": "0aliis64ifr17xyig99gbh0xczdkdlb4snq5pbrlnrjhzk1cksy4"
+   "commit": "d2a995c5c732d0fc439efe09440870a9de779a74",
+   "sha256": "0hb9ycq6v28nkx0qbczfks4hz26g1d1bdb48ylxb9pd26irxb9pm"
   }
  },
  {
@@ -20754,14 +20824,14 @@
   "repo": "redguardtoo/counsel-etags",
   "unstable": {
    "version": [
-    20251204,
-    1415
+    20260320,
+    524
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "476196a7e82dc118ec2c659658c3fc71d5f2ee60",
-   "sha256": "0bq1v7a05dnf5fv0r5a0zzn1pai9yxvk5ysrwhfc2h5iwh5vlp70"
+   "commit": "292fe179ccfc4a194e1a362d2929280bdf6e76b1",
+   "sha256": "1jd7hxf0np94fxzp0p9nrm2ql8j85zq6a0ivsq3xg4j6wm8bbjbh"
   },
   "stable": {
    "version": [
@@ -21691,11 +21761,11 @@
   "repo": "bbatsov/crux",
   "unstable": {
    "version": [
-    20250421,
-    936
+    20260315,
+    622
    ],
-   "commit": "e42f5558199576628e827a6e3db29eae56f4126a",
-   "sha256": "03gjf43lf4pbr3n0i8di8j2sgcy22i9h4g8pzymgwq2s7mcbdn54"
+   "commit": "69e03917f6fd35e25b9a9dfd02df8ff3643f9227",
+   "sha256": "10gh19372vzcr45pw4hr4g0zmw2pygzhpl640rsw9dminsn8bvkl"
   },
   "stable": {
    "version": [
@@ -22748,6 +22818,21 @@
    "sha256": "1hrxn43wavi1q3djbrqrsv732kzadkpnfm58prqrsv8k010ws886"
   }
  },
+ {
+  "ename": "d2-ts-mode",
+  "commit": "b5eae5d7a4d062fc3da289600eb3f202474f9eee",
+  "sha256": "1kdrx958bmbkfb0n4sgsc2m72alwqwkwz28yypsyba7d01c6qlx8",
+  "fetcher": "github",
+  "repo": "chaploud/d2-ts-mode",
+  "unstable": {
+   "version": [
+    20260301,
+    2339
+   ],
+   "commit": "70891b8d49bbc25cc19ad9b21e3b88bda8fd705d",
+   "sha256": "1znwi68v3i826x1jq5hyd93ahwidpgvkkj98651qpwsrb29867fk"
+  }
+ },
  {
   "ename": "dactyl-mode",
   "commit": "72d503380511d2d6580b9522b6e0bd2d800bdebe",
@@ -22958,11 +23043,11 @@
   "repo": "rails-to-cosmos/danneskjold-theme",
   "unstable": {
    "version": [
-    20251229,
-    1605
+    20260314,
+    2024
    ],
-   "commit": "c0e62d8dfef828d9977b67190dab77a7f9b2c189",
-   "sha256": "1j02p5asqy5lqbkmbw88zvs88zbc7261cml18wy87p42a9ccw74v"
+   "commit": "fc2dee1bb624f3eadaca9c5805ba6cf742b6ab13",
+   "sha256": "1c7ysa2gam6vzcppyphmlz859bj0n2b9wk8qxll9ljlp4b7k5hj2"
   }
  },
  {
@@ -22973,8 +23058,8 @@
   "repo": "jyp/dante",
   "unstable": {
    "version": [
-    20230808,
-    658
+    20260311,
+    705
    ],
    "deps": [
     "company",
@@ -22985,8 +23070,8 @@
     "lcr",
     "s"
    ],
-   "commit": "ca47f8cc1392c7045db7da8b4fafe86b7c044e90",
-   "sha256": "1r6b5z4ipv5bhx153bsc2fn534vni6rnyamq5ldzyzxyb4i3m5dl"
+   "commit": "eed4b8147a1395a3b674577f032321d391cbf19e",
+   "sha256": "1dj6d91knx56mlxk1k7xkydhmb0xwmbdc78n9lzjx11rlxk2c0g4"
   },
   "stable": {
    "version": [
@@ -23181,11 +23266,11 @@
   "repo": "sjrmanning/darkokai",
   "unstable": {
    "version": [
-    20250317,
-    1704
+    20260316,
+    1908
    ],
-   "commit": "2b02bf7687433555fc683d59bb4ff7eb3d9e6858",
-   "sha256": "07zs8a9q4z02bwrci3l3g23f9h5a30hwiw64x0i04py9bix5kk12"
+   "commit": "bd1e2bc33a81b331cc7747cd2f405f793348061d",
+   "sha256": "1rhxy3xj4vayxrjjpsc0k1ynvdig6bvlafwpbyhyvwrlrg95y01n"
   }
  },
  {
@@ -23286,11 +23371,11 @@
   "repo": "nameiwillforget/d-emacs",
   "unstable": {
    "version": [
-    20260224,
-    1036
+    20260315,
+    1520
    ],
-   "commit": "b3ceec1e31953b7925aceb4c081b48bc9a413000",
-   "sha256": "0z3gx15a63cnbfalazx8wjibgf277jrk0n1bpqm3n228dnqyswdl"
+   "commit": "2ab1d67a9970f4f410362921da2781e410d93290",
+   "sha256": "1ksrhk1fpx79avmv01fvirwf2mcpf82kqh4if6qrk3fjc5di68cg"
   }
  },
  {
@@ -23398,17 +23483,17 @@
  },
  {
   "ename": "dashboard",
-  "commit": "ef3c6af6ff5d880e6336f8db32b22b64b182794e",
-  "sha256": "19l7mv57ra3i8bz35zfq0wrrp8mk0bzhng6wqpbf9dax4pq3pnp9",
+  "commit": "19cd96a33b6930799f28a60d5b61a52e0dfec3c2",
+  "sha256": "0hscfkfyl10ycc5k2q9njwmpgray3ck35b9h204rj8r3mj7ymsmz",
   "fetcher": "github",
-  "repo": "emacs-dashboard/emacs-dashboard",
+  "repo": "emacs-dashboard/dashboard",
   "unstable": {
    "version": [
-    20260221,
-    1336
+    20260228,
+    1548
    ],
-   "commit": "13fa459e8d60b83ff6134486d44888e3bdcf291a",
-   "sha256": "0fahi1afkv83swvbb2xh3zvmfzgp5wvnajlml0q7pvkfdgk9lzis"
+   "commit": "64494b6e5d9359586ba17efcebdea62f1992a808",
+   "sha256": "1slawz0vp42vv0p12i695ivxfx1kr3z2iglrxb5kbk16qjxn65kx"
   },
   "stable": {
    "version": [
@@ -23907,11 +23992,11 @@
   "url": "https://salsa.debian.org/emacsen-team/debian-el.git",
   "unstable": {
    "version": [
-    20251227,
-    312
+    20260314,
+    39
    ],
-   "commit": "9637930ced261a08fbc10b83a35786593ae54ad2",
-   "sha256": "15c52nc6ikn689vnkd5klmnk8kgc4x546q9mqch461l0ydja72nz"
+   "commit": "03ce2443bf7434915b7b192fe75c9c58143a4121",
+   "sha256": "1z9janydfi8i9fa3inwb0gvc31ry6hi5fw22y5xwmnhqg56c9y2x"
   },
   "stable": {
    "version": [
@@ -24854,11 +24939,11 @@
   "repo": "johannes-mueller/devcontainer.el",
   "unstable": {
    "version": [
-    20260221,
-    1522
+    20260313,
+    1842
    ],
-   "commit": "6c28f50da80f8242bee90e43abacd9bced552114",
-   "sha256": "0gjbhh1dmq11x5f40qxhwdhppix24nnz5x8ph3pyil53jnsw5s6s"
+   "commit": "5758aece4911a1d5f93f6c4fb2f50491021ebf40",
+   "sha256": "0xwdbbf6w18myxh75xnb1b4vrrm30zywz6czkl3lkr62d5066nzi"
   }
  },
  {
@@ -24959,11 +25044,11 @@
   "repo": "mew/dialog-mode",
   "unstable": {
    "version": [
-    20260221,
-    2125
+    20260225,
+    2119
    ],
-   "commit": "c8f29d6cd7cd4363a7ae1b4912d26acc33fb536d",
-   "sha256": "077kx3vqz6c33pjxm56k4qxkfh6dkmwxxy72vzl02zv8whba7hv0"
+   "commit": "7cc200c954693a4a27c454df1facb172710f8686",
+   "sha256": "089dzhbkrmc92rm7wsva5kdirh7szv3k1jr5wdjzhlifsnz7z34x"
   }
  },
  {
@@ -25186,14 +25271,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20260223,
-    1553
+    20260225,
+    2247
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "bdb36417e3dc990326567803831241199e266844",
-   "sha256": "0yg6aq4vls7qmgk0aj6r4chrs8fh17gpj6zsajq7jz7pilvc7pk7"
+   "commit": "bb9af85441b0cbb3281268d30256d50f0595ebfe",
+   "sha256": "18j5g1n10j8fgkhp24jfn8lra5j6qbml68fr35fp5b6z65l7k9lv"
   },
   "stable": {
    "version": [
@@ -25670,11 +25755,11 @@
   "repo": "jamescherti/dir-config.el",
   "unstable": {
    "version": [
-    20260215,
-    2013
+    20260314,
+    1908
    ],
-   "commit": "765a697d17dbd969c1bb5551f14c6d0524439097",
-   "sha256": "0gn4q8krbim3vlbcw1nzyhv91s2w4d58gqspywpni64i7i18ssmc"
+   "commit": "e2168cb2da83b36d071efec3d4e2ee42a599ed36",
+   "sha256": "10h06ssb0rjrgwh774i8hfzxy506hs5c8h2lrkxrc19lyvcl46x3"
   },
   "stable": {
    "version": [
@@ -25960,25 +26045,19 @@
   "repo": "jidaikobo-shibata/dired-explorer",
   "unstable": {
    "version": [
-    20180607,
-    221
-   ],
-   "deps": [
-    "cl-lib"
+    20260306,
+    522
    ],
-   "commit": "3ade0a31b5340271d05e9bf443f2504960f6c6dd",
-   "sha256": "0lbm326na005k3pa11rqq5nbhvm55dydi2a7fzs3bzlqwbx7d6fq"
+   "commit": "4d36d3ad18a310843f96bd35ff3aabc4406b4854",
+   "sha256": "16alfwscf4rlcwv9gpqcdypfbdiqaldahs6c97vzix3lgrka3vik"
   },
   "stable": {
    "version": [
     0,
-    6
-   ],
-   "deps": [
-    "cl-lib"
+    7
    ],
-   "commit": "3ade0a31b5340271d05e9bf443f2504960f6c6dd",
-   "sha256": "0lbm326na005k3pa11rqq5nbhvm55dydi2a7fzs3bzlqwbx7d6fq"
+   "commit": "4d36d3ad18a310843f96bd35ff3aabc4406b4854",
+   "sha256": "16alfwscf4rlcwv9gpqcdypfbdiqaldahs6c97vzix3lgrka3vik"
   }
  },
  {
@@ -26353,14 +26432,11 @@
   "repo": "xuhdev/dired-quick-sort",
   "unstable": {
    "version": [
-    20250212,
-    2155
-   ],
-   "deps": [
-    "hydra"
+    20260308,
+    2151
    ],
-   "commit": "611acc82919e99ac37ce504934f5e8c605ad7efa",
-   "sha256": "176zr0qcagfcmiqx5hg3vzbw41xfdmc8ws0sr6drc00izl8kj5jp"
+   "commit": "7f01a60997b5fa8c5d572dece9c5db16b1438b9b",
+   "sha256": "06d1q6wjzbrs602wzi30snrfyl5dk8vhnqqwndhminkv7kzhfxjb"
   },
   "stable": {
    "version": [
@@ -26687,14 +26763,14 @@
   "repo": "Boruch-Baum/emacs-diredc",
   "unstable": {
    "version": [
-    20260219,
-    637
+    20260317,
+    2222
    ],
    "deps": [
     "key-assist"
    ],
-   "commit": "c702a9a1df3939424f6033bb8c948dbb163010f5",
-   "sha256": "038sql3chk8ywhryrbrlzsh937vh2wgx2vvkknwqpnxfwza28shk"
+   "commit": "79a6c6631e8b817419f24d7e85a6f8f75d393e5d",
+   "sha256": "1p5cgi0vs4brz9isj62x4xras1hic1ygnxc7n0wql86aar99j783"
   },
   "stable": {
    "version": [
@@ -28112,16 +28188,16 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20260223,
-    1035
+    20260318,
+    1032
    ],
    "deps": [
     "compat",
     "nerd-icons",
     "shrink-path"
    ],
-   "commit": "499a44c0333d70624b75e987029264e684418965",
-   "sha256": "08i9ld44bx60mj976vl8lchp662fsixaffk7mkmklbjbqg175a0k"
+   "commit": "1953aa47a45972cc01a32831abc64f8af42f27f6",
+   "sha256": "1j8k5hbdkg4fsy0a47byfn73a7bqc4dnkysvrwzn5my7s71hf57d"
   },
   "stable": {
    "version": [
@@ -28198,6 +28274,21 @@
    "sha256": "120pcas0l1m6w551qxfcl2fx0aysjqp91nn47zdxrr8rs01654wr"
   }
  },
+ {
+  "ename": "dorgygen",
+  "commit": "418ec79b854c409f8e8328f3b7756091a8a0c9b5",
+  "sha256": "1lf90rf19qavgwwy3ryazyk7i331n1fp3lhxzskny170bldh11dr",
+  "fetcher": "github",
+  "repo": "drghirlanda/dorgygen",
+  "unstable": {
+   "version": [
+    20260226,
+    245
+   ],
+   "commit": "577c93529479b42ee6188652a21c5f02aefe43df",
+   "sha256": "1hfa1m28mvrjm7id7ikjnxs6vj3my8clw8aj3lhl90w0ki6qdvd1"
+  }
+ },
  {
   "ename": "dot-env",
   "commit": "82f93c384afed71679d93333137787885f137705",
@@ -28877,11 +28968,11 @@
   "repo": "gggion/duckdb-query.el",
   "unstable": {
    "version": [
-    20260225,
-    354
+    20260302,
+    1329
    ],
-   "commit": "b81c669859e201c4dcd1303033c0ee81134aca17",
-   "sha256": "0z48vrnv79z7zr579sf8zs4fmxhyv68bps4kx38x5jih1c0cvmdp"
+   "commit": "b93d0b20120d734d7a264bea9ed8b41290345151",
+   "sha256": "1vl1vd3585jrnvrsbm3phxa9c1zhxddfr1cwl5m63vgk0v4l2lcg"
   },
   "stable": {
    "version": [
@@ -28942,28 +29033,23 @@
   "repo": "jacktasia/dumb-jump",
   "unstable": {
    "version": [
-    20260225,
-    556
-   ],
-   "deps": [
-    "dash"
+    20260308,
+    619
    ],
-   "commit": "d194c4777f0a8e970864cd316fc3b93cfc34e6b2",
-   "sha256": "042kd8g4wpvfcb1r43jk46y5hhigh03xj1c2k8w87w0ssnjzfhyf"
+   "commit": "a2285fc46c41b98c1eaf6904d58a0448cfdc920d",
+   "sha256": "0rc7hk62jv79m6djv7wvvk939v6w4b1msyyrqpb81swxi0ijy14x"
   },
   "stable": {
    "version": [
     0,
     5,
-    4
+    5
    ],
    "deps": [
-    "dash",
-    "popup",
-    "s"
+    "dash"
    ],
-   "commit": "f3176fbf9c11b94cf05bd8279399d9536115ff3c",
-   "sha256": "18d2ll5wlll6pm909hiw8w9ijdbrjvy86q6ljzx8yyrjphgn0y1y"
+   "commit": "d345e2198d6b80c01d627af7aa44ab25b9ed8eda",
+   "sha256": "033dyh5i3w0hhdh2g49q4ci71yypiqd6jds6s1vxbqzimyfap73k"
   }
  },
  {
@@ -29008,20 +29094,20 @@
   "repo": "ocaml/dune",
   "unstable": {
    "version": [
-    20260120,
-    2128
+    20260319,
+    225
    ],
-   "commit": "ccdb380ab5714b81f1ba71f7f8acfd792e6200bf",
-   "sha256": "0b6xndnh8c27v84vbv0bl8x3062y9fvbrh92p2hm065qsaj8gr7s"
+   "commit": "26a4d4957cfa4b2d3323e30c8af1b7947c93be71",
+   "sha256": "0vpsyh149jnsvrig0y6wklgdq1z6lr7ka2a8kc0ic2bny1jqpcgz"
   },
   "stable": {
    "version": [
     3,
-    21,
-    1
+    22,
+    0
    ],
-   "commit": "0b5863d9be475453b3cc2bd321fde222af2544d4",
-   "sha256": "1d8llv0ky4dv01bv4hdk57x33b38c28mbawshq3i4p8big3480xl"
+   "commit": "26a4d4957cfa4b2d3323e30c8af1b7947c93be71",
+   "sha256": "0vpsyh149jnsvrig0y6wklgdq1z6lr7ka2a8kc0ic2bny1jqpcgz"
   }
  },
  {
@@ -29859,29 +29945,6 @@
    "sha256": "0bqwn6cd7lrk7f8vgcvclryvlpxvl2bndsmwmbn0zxmvqkdba7l1"
   }
  },
- {
-  "ename": "easy-find",
-  "commit": "cd34aa5ae59811a1b6c15b26c4533fd21e97761b",
-  "sha256": "15xa2xli4nxs5flalf9igmilnkf17pd58785hfw5xy2sdj5jgyhy",
-  "fetcher": "github",
-  "repo": "emacselements/easy-find",
-  "unstable": {
-   "version": [
-    20250629,
-    2002
-   ],
-   "commit": "b67ce974a72263ef9af65f23f89feae852786a64",
-   "sha256": "129v1y47hymxfb2qjar804sl9k5dflbmw8mdjgzm114s4fdbcpzl"
-  },
-  "stable": {
-   "version": [
-    1,
-    0
-   ],
-   "commit": "3145fc113d9d49c4646e3ccf8c8c0a7b4a6d988e",
-   "sha256": "05v7glnzpdp7hyilmznf1r2vxmrmvgnaa4njxqlc8wrq99x6pwd3"
-  }
- },
  {
   "ename": "easy-hugo",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -30050,11 +30113,11 @@
   "repo": "jamescherti/easysession.el",
   "unstable": {
    "version": [
-    20260222,
-    358
+    20260318,
+    1155
    ],
-   "commit": "6198a7b212284600d24a72ff09b911b4f67217da",
-   "sha256": "13xfmalc5i011n427ivkaz52wk36y2lnk0qsv39al6kzzrsvc78f"
+   "commit": "94cb67a85b83f2d7a5f517bba3b020a31e1389e0",
+   "sha256": "01w0ndy5cl3l48prijvhxvkd6l9dwxq4f18p7p38fizrs4wnpvms"
   },
   "stable": {
    "version": [
@@ -30074,28 +30137,28 @@
   "repo": "swflint/emacs-universal-sidecar",
   "unstable": {
    "version": [
-    20251029,
-    1934
+    20260314,
+    1744
    ],
    "deps": [
     "ebdb",
     "universal-sidecar"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   },
   "stable": {
    "version": [
     1,
     9,
-    0
+    2
    ],
    "deps": [
     "ebdb",
     "universal-sidecar"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   }
  },
  {
@@ -30171,8 +30234,8 @@
   "repo": "swflint/emacs-universal-sidecar",
   "unstable": {
    "version": [
-    20251029,
-    1934
+    20260314,
+    1744
    ],
    "deps": [
     "citeproc",
@@ -30180,14 +30243,14 @@
     "universal-sidecar",
     "universal-sidecar-citeproc"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   },
   "stable": {
    "version": [
     1,
     9,
-    0
+    2
    ],
    "deps": [
     "citeproc",
@@ -30195,8 +30258,8 @@
     "universal-sidecar",
     "universal-sidecar-citeproc"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   }
  },
  {
@@ -30237,8 +30300,8 @@
   "repo": "editor-code-assistant/eca-emacs",
   "unstable": {
    "version": [
-    20260224,
-    1849
+    20260320,
+    304
    ],
    "deps": [
     "compat",
@@ -30246,14 +30309,14 @@
     "f",
     "markdown-mode"
    ],
-   "commit": "625ddb5b8f8fe6dd70f88f53c4174158021f23d9",
-   "sha256": "022vw2hs41y1j6nvlbqhkzgfs45cj9h13l4l2pd75g0kjhkb48g8"
+   "commit": "216f4517e02a288d172a906fbed11728bd370431",
+   "sha256": "0f0skzh0ynbf68hw0a1kvk302vfdblzcvxv5nszpw818k8ypy2dk"
   },
   "stable": {
    "version": [
     0,
-    5,
-    0
+    8,
+    1
    ],
    "deps": [
     "compat",
@@ -30261,8 +30324,8 @@
     "f",
     "markdown-mode"
    ],
-   "commit": "7ab3a482d0f53ad5cc06f380a96e8f318bab254b",
-   "sha256": "1liwi44d8ah6lryxzfyxl6wryhr4ck8ya0c5fyf4dgdsm23xz7sg"
+   "commit": "a5cf2f4a15725517e1588d8a1a54bf3b8a56d3a1",
+   "sha256": "0066as5z2jx1iv3blc0cqb7myh2fzjpsyfiic0cqa5sknf6h1r54"
   }
  },
  {
@@ -30610,15 +30673,15 @@
   "repo": "mxpi/edit-metadata",
   "unstable": {
    "version": [
-    20260210,
-    2022
+    20260307,
+    1827
    ],
    "deps": [
     "compat",
     "exiftool"
    ],
-   "commit": "903b6c0d7d8f6550dd91a56cd1cf9d880b5cbded",
-   "sha256": "1xvy86mji2gd6vyjf6xsblzfrkmdz6f802pa2gcqfdaq5jcdrbgy"
+   "commit": "52f7b4818e7a9335fd51bfc6198d8a52e14b2d1f",
+   "sha256": "0v204znmgv69cgcd9nwyrxvha0z1nwlmsp0fpq791a1npp9i1l1r"
   }
  },
  {
@@ -31207,26 +31270,26 @@
   "repo": "kennethloeffler/eglot-luau",
   "unstable": {
    "version": [
-    20260121,
-    919
+    20260226,
+    11
    ],
    "deps": [
     "eglot"
    ],
-   "commit": "6fd1ba044fd1f35785c8cb5fc831878993b0afbb",
-   "sha256": "0ksn3m6ihd0lp7ckldkcz1s7bdcdhkwjyv9mxrizyyllxs1ml4hk"
+   "commit": "cf024fb654e0a38d1de2e3fbd1d7a9cde9936f1e",
+   "sha256": "1xilrpj5brab09diz234pd3x39m96sd63mz7wpxbx8clabrl4hp5"
   },
   "stable": {
    "version": [
     0,
-    2,
+    3,
     0
    ],
    "deps": [
     "eglot"
    ],
-   "commit": "23335f45fb91de606e6971e93179df0fee0fd062",
-   "sha256": "1k43zsw82l07i9va9w9fxhl9cnz1vbpl90m6jvbnrl8fxhzw2kvh"
+   "commit": "cf024fb654e0a38d1de2e3fbd1d7a9cde9936f1e",
+   "sha256": "1xilrpj5brab09diz234pd3x39m96sd63mz7wpxbx8clabrl4hp5"
   }
  },
  {
@@ -31237,26 +31300,26 @@
   "repo": "mwolson/eglot-python-preset",
   "unstable": {
    "version": [
-    20260108,
-    56
+    20260314,
+    404
    ],
    "deps": [
     "eglot"
    ],
-   "commit": "5877dbd06c0fdd6c849e8d7836f7323d39ad9c27",
-   "sha256": "0nwvjg1ld5cs6kfz3gkj1l2fli52ygbka7yvw0bf3r7bg2xjxfxy"
+   "commit": "ade53d8702a6c83ce6b1905624f2e6df319a3f4c",
+   "sha256": "06ysjnj5lic6a3kksjh2vrcrsn81jy5sbsrzbhh5pqy7c8gc2zfh"
   },
   "stable": {
    "version": [
     0,
-    2,
-    3
+    3,
+    0
    ],
    "deps": [
     "eglot"
    ],
-   "commit": "5877dbd06c0fdd6c849e8d7836f7323d39ad9c27",
-   "sha256": "0nwvjg1ld5cs6kfz3gkj1l2fli52ygbka7yvw0bf3r7bg2xjxfxy"
+   "commit": "7737777368d8aa6707c1e6b5e86b9806292eb1a4",
+   "sha256": "1lvzry3637mc9h85bh7b1ydpk4smb6w5mn66q7g908sbdjwmjl28"
   }
  },
  {
@@ -31357,11 +31420,11 @@
   "url": "https://forge.tedomum.net/hjuvi/eide.git",
   "unstable": {
    "version": [
-    20260202,
-    1853
+    20260319,
+    2023
    ],
-   "commit": "ea10bf1b3727087e78921a146a1d7d0bcaf4f8a5",
-   "sha256": "11apdb0c20dfg8qsii87kp8ikpsgzqw92m6klz0dsn8ci5fg5ixh"
+   "commit": "2e7abd954ffa496b3ed0029e60bd0e2ff49125ec",
+   "sha256": "08v0l663a5y43zcfdsjx8jjh62gbb66wmyfxddkpsm1iyhbsidfy"
   },
   "stable": {
    "version": [
@@ -31488,21 +31551,22 @@
  },
  {
   "ename": "ekg",
-  "commit": "88d93c97bc861885f5fd4bf4dd169b1914bb643f",
-  "sha256": "16cwh8ry4gka5f808jvm0xwii7m100kfpdlaw2fmabqv425pipnm",
+  "commit": "713b74aa342d53ce85cc0560bad29d4f13e0db4f",
+  "sha256": "0pl7kvd8bwyaxjcnyx9ic5q90lpmf4mygsakyjnw103daz08hqc3",
   "fetcher": "github",
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20260222,
-    2157
+    20260320,
+    128
    ],
    "deps": [
     "llm",
-    "triples"
+    "triples",
+    "vui"
    ],
-   "commit": "9358c6c71fd8d585c1fabd3612090f83f1526228",
-   "sha256": "0pygcdjzbhb42sjmv55w9jq2ljawmyvqxaq5xwrhrgrlyk26ls4c"
+   "commit": "26203db30d36b54980b095d6b6ddfbfb874cae98",
+   "sha256": "0zjbh5imrrn8rasg45iy9wh715cg8px12c11mlrqlsf97qrblzhq"
   },
   "stable": {
    "version": [
@@ -31518,6 +31582,53 @@
    "sha256": "0qlg1lksj6cy9fj0ag4c5vr0561j8p52si5hbm571xh40f4pjays"
   }
  },
+ {
+  "ename": "ekg-agent",
+  "commit": "713b74aa342d53ce85cc0560bad29d4f13e0db4f",
+  "sha256": "0xfkm93f81zjfqmfbik2xjq6skandai5fp44b3kcv6r6libx5z51",
+  "fetcher": "github",
+  "repo": "ahyatt/ekg",
+  "unstable": {
+   "version": [
+    20260319,
+    1530
+   ],
+   "deps": [
+    "ekg",
+    "futur"
+   ],
+   "commit": "df6e11d3df6bfd026fd514de22a863cdc2e4cc5e",
+   "sha256": "04hd8x9yqwrv8xcd3ic2imqbpc5rh8sx1i3jxy3rvxg3my73cnfa"
+  }
+ },
+ {
+  "ename": "ekg-denote",
+  "commit": "713b74aa342d53ce85cc0560bad29d4f13e0db4f",
+  "sha256": "0b4hxfgynjsb19j37j3bbz92m9p8k05wadqrfl2pc18z3yclin87",
+  "fetcher": "github",
+  "repo": "ahyatt/ekg",
+  "unstable": {
+   "version": [
+    20260309,
+    212
+   ],
+   "deps": [
+    "denote",
+    "ekg"
+   ],
+   "commit": "07c630b3227bf8714728d021b4641055def18b31",
+   "sha256": "15cqim8cahaxw030jh78flb73f8n2b9zyrk65lzfndzavqfbjc2m"
+  },
+  "stable": {
+   "version": [
+    0,
+    8,
+    0
+   ],
+   "commit": "f2c52383fe58802807436994709a6f453354690a",
+   "sha256": "0qlg1lksj6cy9fj0ag4c5vr0561j8p52si5hbm571xh40f4pjays"
+  }
+ },
  {
   "ename": "el-autoyas",
   "commit": "890ec47013f1638d3b12f2d08118bf64c104be2b",
@@ -31681,20 +31792,20 @@
   "repo": "meedstrom/el-job",
   "unstable": {
    "version": [
-    20260222,
-    1009
+    20260306,
+    643
    ],
-   "commit": "5af4975c176477cfe5f864bb9b402d8a8f2a074a",
-   "sha256": "14hq3xc0q6knxdr3c19pi4g7j3s0l85nzbbg4vrhpbyfg6ix0zif"
+   "commit": "8b21c8f9a47a71102bf4ec08504b044aeab880fe",
+   "sha256": "1lwnb2kyg524jr1xannylxm3c660lgxmzgiskcydpds2ygddw3q1"
   },
   "stable": {
    "version": [
     2,
     7,
-    3
+    4
    ],
-   "commit": "5af4975c176477cfe5f864bb9b402d8a8f2a074a",
-   "sha256": "14hq3xc0q6knxdr3c19pi4g7j3s0l85nzbbg4vrhpbyfg6ix0zif"
+   "commit": "5ce8bdf4886ee275d56a238a9786296ee4697500",
+   "sha256": "17khgfcrzvd8vn7fypd72im2dwqnplqf7ilkkxgzqbhq7fnmhfmk"
   }
  },
  {
@@ -32178,11 +32289,11 @@
   "repo": "casouri/eldoc-box",
   "unstable": {
    "version": [
-    20251218,
-    435
+    20260309,
+    1639
    ],
-   "commit": "595262ec8ff56e8f86ef77d8e69339e84117e5f0",
-   "sha256": "0vbapkdra82hnirgwbbpp6qczfsag9jyi078cf921cyqzfh8cfkn"
+   "commit": "8847b1aac2133e8a8211e728807fdd20d332298c",
+   "sha256": "1218a8jhbhyw6vhm53m7i4ra3zn0xl1x8pvjllpa97axjbcs15g9"
   },
   "stable": {
    "version": [
@@ -32270,28 +32381,28 @@
   "repo": "huangfeiyu/eldoc-mouse",
   "unstable": {
    "version": [
-    20260130,
-    1352
+    20260318,
+    1025
    ],
    "deps": [
     "eglot",
     "posframe"
    ],
-   "commit": "e66dba299ed381bfafeb0f430418fdd737ef6922",
-   "sha256": "1n99l37l8n2fdb1077161wvv22sxhyb5yisj0hcbffzn2pgrdwwd"
+   "commit": "0fdde5461ecf688f75b8b379713b335d25af81f8",
+   "sha256": "1gpxd4njbk38z0p8qv8bm7g5zv88x0045czgv1fpc5nzsvbd5jkd"
   },
   "stable": {
    "version": [
     3,
     0,
-    3
+    5
    ],
    "deps": [
     "eglot",
     "posframe"
    ],
-   "commit": "e66dba299ed381bfafeb0f430418fdd737ef6922",
-   "sha256": "1n99l37l8n2fdb1077161wvv22sxhyb5yisj0hcbffzn2pgrdwwd"
+   "commit": "16378de8ccb157186646a73fcfaf13a3b89dddac",
+   "sha256": "0kpc6pv8a66l1pamb1ck5i3rjyq9kynia6yjcpa2p7wikzwi2wih"
   }
  },
  {
@@ -32428,14 +32539,14 @@
   "repo": "davidshepherd7/electric-operator",
   "unstable": {
    "version": [
-    20250524,
-    1712
+    20260314,
+    1325
    ],
    "deps": [
     "dash"
    ],
-   "commit": "7caf4955a6470cb61c743ab0fd9d4a8d8b15367b",
-   "sha256": "0vq1x8r9cbpk3wicpjyf6bqx7v0asdh80xr68mirwihkmx1fd6zf"
+   "commit": "ef39e07158cdfc1c2a461287fef17972d1985b0c",
+   "sha256": "0lkp0mvd97rxbwvfb22ykrz7djz54wmwqgqxlaqpd3c2lx4isr64"
   },
   "stable": {
    "version": [
@@ -32584,6 +32695,38 @@
    "sha256": "0yq93abyadzrmcd40pi06wcr4jg9ddhlz2phg0wjypprqvv4q49z"
   }
  },
+ {
+  "ename": "elfeed-ai",
+  "commit": "3e6caead122659bbdf67f9b0383821ce7b2e40ad",
+  "sha256": "01syjazww7w36vbk0dayrlczd8mj5yw4psib8c438jylgakj8smf",
+  "fetcher": "github",
+  "repo": "danielfleischer/elfeed-ai",
+  "unstable": {
+   "version": [
+    20260301,
+    1831
+   ],
+   "deps": [
+    "elfeed",
+    "gptel"
+   ],
+   "commit": "10c8f39e3304eca2d6fabb3b06d252d0c0c0bdaa",
+   "sha256": "1khpyj1vd4dfxi3jlar04jwqikk0w5q4q0mwr43b3xiswkzkcwfx"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    0
+   ],
+   "deps": [
+    "elfeed",
+    "gptel"
+   ],
+   "commit": "10c8f39e3304eca2d6fabb3b06d252d0c0c0bdaa",
+   "sha256": "1khpyj1vd4dfxi3jlar04jwqikk0w5q4q0mwr43b3xiswkzkcwfx"
+  }
+ },
  {
   "ename": "elfeed-autotag",
   "commit": "11425f3533d452f1f7f412b1dbe617be9dcbf225",
@@ -34858,10 +35001,10 @@
  },
  {
   "ename": "emms-soundcloud",
-  "commit": "5855698f1ed096cce7def653e7b0b73ef7f244a1",
-  "sha256": "13vpcgqhhxhvgf22jpqidb9a1q4l1x9m8kfdv9ba9h009xf2a1pi",
+  "commit": "166edd9abf198b3a9fbc6418f9a092ab1c45c98d",
+  "sha256": "0ah3y3js702wcdv09qvlxy9yylgywvp7j1523408xzzs357gi2ra",
   "fetcher": "github",
-  "repo": "ozanmakes/emms-soundcloud",
+  "repo": "ozanvos/emms-soundcloud",
   "unstable": {
    "version": [
     20131221,
@@ -35281,15 +35424,15 @@
   "repo": "jamescherti/enhanced-evil-paredit.el",
   "unstable": {
    "version": [
-    20260114,
-    1535
+    20260314,
+    1908
    ],
    "deps": [
     "evil",
     "paredit"
    ],
-   "commit": "af4a8a8883842ec7ede17a53bb4f0102eb531371",
-   "sha256": "1k05l0lj90w0kgk8q0b1v1findbf63jf2prs972j00488684q5qy"
+   "commit": "11521019d4800f4de2a2ac460a48eba013ad89b6",
+   "sha256": "0px209sgx7lzlybbaw28l71zcgbynb95gwyb7xnis37mb4m6w589"
   },
   "stable": {
    "version": [
@@ -35424,16 +35567,16 @@
   "repo": "cfclrk/environ",
   "unstable": {
    "version": [
-    20260130,
-    1135
+    20260313,
+    1407
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "fae49380dd859c63c333b80c3bda7bd497e92d91",
-   "sha256": "1w695z5b1xyz498c9nbq49p5fqi74f222652nybli863ah99m7pk"
+   "commit": "697878b084b74401ba8183f5272cd464d3647ee6",
+   "sha256": "02ils74gsffzzbpf831g49k8sh81ibqn4irlxa57m57gnr1ixjna"
   },
   "stable": {
    "version": [
@@ -35602,8 +35745,8 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20260217,
-    1917
+    20260301,
+    1302
    ],
    "deps": [
     "closql",
@@ -35611,14 +35754,14 @@
     "emacsql",
     "llama"
    ],
-   "commit": "f0ae7cd28d036850fe6cb18b47742b8e892e5c09",
-   "sha256": "1z3xgc1rsn7qg1yhxwryyk41xh1ac3wxxkcvysq8h7r05kcyahwn"
+   "commit": "fc3cba38a416ec4e26a7d8eb7bc5ee910e67aa73",
+   "sha256": "1im5di9rgvirzlnkfns6sv6wrn2sfb7k98f4i4b29kh7jwrrwzax"
   },
   "stable": {
    "version": [
     4,
     1,
-    3
+    4
    ],
    "deps": [
     "closql",
@@ -35626,8 +35769,8 @@
     "emacsql",
     "llama"
    ],
-   "commit": "7758de6c8b6d56829b134be751562b1f885d311b",
-   "sha256": "1v7ln90529wqxvcwph7pyz21rr0l30pbfdjbcl4yyyqvza52wv8g"
+   "commit": "fc3cba38a416ec4e26a7d8eb7bc5ee910e67aa73",
+   "sha256": "1im5di9rgvirzlnkfns6sv6wrn2sfb7k98f4i4b29kh7jwrrwzax"
   }
  },
  {
@@ -35638,30 +35781,30 @@
   "repo": "emacscollective/epkg-marginalia",
   "unstable": {
    "version": [
-    20260201,
-    1511
+    20260301,
+    1306
    ],
    "deps": [
     "compat",
     "epkg",
     "marginalia"
    ],
-   "commit": "1fda65cebc0d53319f2972ae52d182bdf5470702",
-   "sha256": "0mi0rgj5ivzam1ac70yiasr9hss47fmwh8dc683nlpdi18mv8vk8"
+   "commit": "d6ccf20529c39652968d1b017fae78404ac191fb",
+   "sha256": "1qchlg0aimljbxsa641lgscyqlbyjch6p1lyaa9gffmc1jgslzn2"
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
     "epkg",
     "marginalia"
    ],
-   "commit": "1fda65cebc0d53319f2972ae52d182bdf5470702",
-   "sha256": "0mi0rgj5ivzam1ac70yiasr9hss47fmwh8dc683nlpdi18mv8vk8"
+   "commit": "d6ccf20529c39652968d1b017fae78404ac191fb",
+   "sha256": "1qchlg0aimljbxsa641lgscyqlbyjch6p1lyaa9gffmc1jgslzn2"
   }
  },
  {
@@ -35786,11 +35929,20 @@
   "repo": "tani/eprolog",
   "unstable": {
    "version": [
-    20250826,
-    238
+    20260308,
+    1503
    ],
-   "commit": "69e34857d0434fdae6ac19d2ad0ce0d030259bb9",
-   "sha256": "12v7lyzj5lcqxakhw8xg07w55yp1skdr0ivp3kn9mgp979i7f2wj"
+   "commit": "6eff9942d3de603109101f3d74e30aac495203f6",
+   "sha256": "1c0dmsgvj299ahh75mk03a860bqqabgkvsv7vylpvcqmbl2aw6fi"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    2
+   ],
+   "commit": "6eff9942d3de603109101f3d74e30aac495203f6",
+   "sha256": "1c0dmsgvj299ahh75mk03a860bqqabgkvsv7vylpvcqmbl2aw6fi"
   }
  },
  {
@@ -35801,20 +35953,20 @@
   "repo": "alex-iam/epx",
   "unstable": {
    "version": [
-    20250607,
-    1427
+    20260306,
+    1300
    ],
-   "commit": "91d7b924981f3a8f300ae7f420972022faed4b99",
-   "sha256": "1pccks3cvb8fc02g643dkyrqvq8w81kmi2m4ivpc6icw9x8hidxl"
+   "commit": "300aa795f6ff130b1a21aa637c1831b8aa866d6a",
+   "sha256": "1vm1hk5pkmkw5lw0y9qm10n84n0pzb8yx5ds6xngkyirdz3fkjc2"
   },
   "stable": {
    "version": [
     0,
-    3,
-    1
+    4,
+    0
    ],
-   "commit": "91d7b924981f3a8f300ae7f420972022faed4b99",
-   "sha256": "1pccks3cvb8fc02g643dkyrqvq8w81kmi2m4ivpc6icw9x8hidxl"
+   "commit": "300aa795f6ff130b1a21aa637c1831b8aa866d6a",
+   "sha256": "1vm1hk5pkmkw5lw0y9qm10n84n0pzb8yx5ds6xngkyirdz3fkjc2"
   }
  },
  {
@@ -36337,40 +36489,6 @@
    "sha256": "0201x9f6v0s6fma9ybbwrkgwjilizj5n24kcwj3pg6rf9dzy1jya"
   }
  },
- {
-  "ename": "erk",
-  "commit": "4bcf4535681f284b16b6e80bd3c31fab4376085b",
-  "sha256": "0pk0yfn3d86x26j0lia1b2k81al7h64p312b4k5jxapavjnm19jf",
-  "fetcher": "github",
-  "repo": "positron-solutions/elisp-repo-kit",
-  "unstable": {
-   "version": [
-    20231227,
-    1449
-   ],
-   "deps": [
-    "auto-compile",
-    "dash",
-    "license-templates"
-   ],
-   "commit": "0d9906415a649caff2df7b4b1b3f8f6cc337032a",
-   "sha256": "01cwc63zh7ma4ar793mpzmai1jylgds3zhdp1fc3q2ff8w3h8rzf"
-  },
-  "stable": {
-   "version": [
-    0,
-    5,
-    3
-   ],
-   "deps": [
-    "auto-compile",
-    "dash",
-    "license-templates"
-   ],
-   "commit": "49611de3ed000b5872c63270dd66efa0e6bf76c9",
-   "sha256": "1fq1fsgs0dklal5d3gxbb8anaw9kgixpcjzyvvia7lxzlfc7chqv"
-  }
- },
  {
   "ename": "erlang",
   "commit": "f9103b6c58996e75c0e5c23fc0fb12afd65424c0",
@@ -36388,11 +36506,11 @@
   "stable": {
    "version": [
     28,
-    3,
-    2
+    4,
+    1
    ],
-   "commit": "b74eae92e1dee97d57a9ab3ea3c36e8b701a9ca6",
-   "sha256": "0vg0m11rcaz2bv5f4fj7zskqdgppzgfpqjrwnnwfabf0k3q6f7pv"
+   "commit": "c8fca7e34e4db5d977ccf292cc2490ddb05b5879",
+   "sha256": "1fg4qb6iz9qld75c0va6wcsp9j2i23rcrlygd7wd6rgh48vip7nh"
   }
  },
  {
@@ -36403,14 +36521,14 @@
   "repo": "erlang/emacs-erlang-ts",
   "unstable": {
    "version": [
-    20251107,
-    814
+    20260318,
+    902
    ],
    "deps": [
     "erlang"
    ],
-   "commit": "959907d26d32f7d23bdcbb6f9d06ccb2a5db54c3",
-   "sha256": "11qncwybc4ph4pjjlr8mw46z7i7n7vb37bw2pjr3xb629kgv2hmn"
+   "commit": "6538670e7aca2d11c7d98afaf38a4d37a9f1bbe1",
+   "sha256": "1375lr3zissvb3nnmy611l2bfh4gyaiws17z8bdrsqkyi611lily"
   },
   "stable": {
    "version": [
@@ -37509,11 +37627,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20260203,
-    1633
+    20260314,
+    1643
    ],
-   "commit": "bfe892db15e94387f70319efdc55710dc3660d2f",
-   "sha256": "0lrj27wf1rm6yi60dsmzy7c4533wk0xch1ww06y20b59hhnbccsj"
+   "commit": "62cef9175ddb31236eeb426bb0479496b2952197",
+   "sha256": "0b7z09gn0gc4dyi9cbvyx5mcwmfzmip51ygnjwqm54bgzxwwkv62"
   },
   "stable": {
    "version": [
@@ -38415,15 +38533,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20260125,
-    1403
+    20260305,
+    1708
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "d052ad2ec1f6a4b101f873f01517b295cd7dc4a9",
-   "sha256": "1q9w1wwlfcvw9xhpcv56qx9y6g2wrfrl1mcs2gzbds9qb2nszf7y"
+   "commit": "0c63456ae73520839b66c3985de9bfabd38b835f",
+   "sha256": "00jjs2py2836z3450nq1v2p6fv1i1dhalkd9yy2qg366jddc074r"
   },
   "stable": {
    "version": [
@@ -40089,11 +40207,11 @@
   "repo": "meain/evil-textobj-tree-sitter",
   "unstable": {
    "version": [
-    20260106,
-    1232
+    20260310,
+    405
    ],
-   "commit": "38e6cc59c29a1d86030364bccd89b78b44054396",
-   "sha256": "1y4p897jsdxh7s70znfnava6c4wzkxr4dgda263nwcsv4276n9ij"
+   "commit": "7f58008a82c70eb1c6c5761db499f0be0db9d6cb",
+   "sha256": "0nfaz4vdghyaf0k8b35ssqif4fdisylqs55v1v0a8ss114r96b26"
   },
   "stable": {
    "version": [
@@ -41372,11 +41490,11 @@
   "repo": "WJCFerguson/emacs-faff-theme",
   "unstable": {
    "version": [
-    20260209,
-    2337
+    20260312,
+    2354
    ],
-   "commit": "216b52467e2fbbc61b746c28b5d0bc001345a8eb",
-   "sha256": "18brbllyv8vmnanjl382qpkyf4156n7vv43mhr472fjl4qvkr34l"
+   "commit": "2b33d31857c73fd1d48a4814a83d885dd4c00569",
+   "sha256": "0xcdxy44i98mr8wyp4rw9pmjrpmpv57wl3b4vzsiljpdnwpgpwmr"
   },
   "stable": {
    "version": [
@@ -41472,11 +41590,11 @@
   "repo": "ideasman42/emacs-fancy-fill-paragraph",
   "unstable": {
    "version": [
-    20260218,
-    1058
+    20260319,
+    1338
    ],
-   "commit": "68e3e903ec9406958151b3edbef3e96896be5c27",
-   "sha256": "0g5wjlyilljxzsh7b0ql3c09bq077z2swyclz7mg01q1frx11ng0"
+   "commit": "f8df0c2cb21ff5dbc5fef1ccc873b916e9b39fab",
+   "sha256": "0silj6hv3gkxx7j3ip3kwkmx96dpcf0gn5vfd49km4cxn7p5l6ji"
   }
  },
  {
@@ -42899,8 +43017,8 @@
   "repo": "martianh/fj.el",
   "unstable": {
    "version": [
-    20260224,
-    918
+    20260301,
+    1331
    ],
    "deps": [
     "fedi",
@@ -42908,13 +43026,13 @@
     "tp",
     "transient"
    ],
-   "commit": "835050814e6ab5bc68763793be86b6a99bdf247a",
-   "sha256": "1ih9ynjpb1z0jk4dy5g9zjdbl5wa1rqpbqi205qba8jg6vw17bvn"
+   "commit": "ab4e168a635024714266b3c04a843a403563ede2",
+   "sha256": "0cfzw9shd6jjir9zqcqbsz8vidsvs609a58aakh54dylngp52qmh"
   },
   "stable": {
    "version": [
     0,
-    31
+    33
    ],
    "deps": [
     "fedi",
@@ -42922,8 +43040,8 @@
     "tp",
     "transient"
    ],
-   "commit": "835050814e6ab5bc68763793be86b6a99bdf247a",
-   "sha256": "1ih9ynjpb1z0jk4dy5g9zjdbl5wa1rqpbqi205qba8jg6vw17bvn"
+   "commit": "ab4e168a635024714266b3c04a843a403563ede2",
+   "sha256": "0cfzw9shd6jjir9zqcqbsz8vidsvs609a58aakh54dylngp52qmh"
   }
  },
  {
@@ -42979,11 +43097,11 @@
   "repo": "Prgebish/flash",
   "unstable": {
    "version": [
-    20260225,
-    801
+    20260308,
+    621
    ],
-   "commit": "faa32ab3486668b62b7f4bf86411fd694720dab5",
-   "sha256": "00bq95pqw1adlnhfg7sjpi07sq2pczkxsc5fa0slw0hg5mjd9ii8"
+   "commit": "42fbc5883fd802df97cae842c403deba4c433d45",
+   "sha256": "18jbcqp844s1cvra2xw9nq9fw3g3y0jwyi1bxlm4f8s8g97bfvxd"
   }
  },
  {
@@ -44737,8 +44855,8 @@
   "repo": "flycheck/flycheck-haskell",
   "unstable": {
    "version": [
-    20241119,
-    1046
+    20260319,
+    1949
    ],
    "deps": [
     "dash",
@@ -44747,8 +44865,8 @@
     "let-alist",
     "seq"
    ],
-   "commit": "0977232112d02b9515e272ab85fe0eb9e07bbc50",
-   "sha256": "0sxqxskflnhx1n83knm817j5l4svx9szkfy5yzsfwm7gnn7piixs"
+   "commit": "dca624b528978ca47b387d34d9aca8b6a42bc011",
+   "sha256": "0z79phc3rnwvr29h7yipw5si9yxxkcf77x8lvzsg45ih4fh7bywq"
   },
   "stable": {
    "version": [
@@ -46347,11 +46465,11 @@
   "repo": "jamescherti/flymake-ansible-lint.el",
   "unstable": {
    "version": [
-    20260215,
-    2013
+    20260320,
+    13
    ],
-   "commit": "580ae9b179aab4ee4b90c07be0b82a80f314ccf8",
-   "sha256": "1xzp56b4f9jia24a7wn4kv8ki38wi2962b0yw2r5xp7im2xm5izi"
+   "commit": "359a11d3e1a9f1cd131aa85edd1c5feb3fcee38b",
+   "sha256": "1jlnnxdxq94ndcbi62xgy6g2nijzqllg40ijxby1kn7slp5bn91x"
   },
   "stable": {
    "version": [
@@ -46386,14 +46504,14 @@
   "repo": "jamescherti/flymake-bashate.el",
   "unstable": {
    "version": [
-    20260215,
-    2013
+    20260314,
+    1906
    ],
    "deps": [
     "flymake-quickdef"
    ],
-   "commit": "128f24cbaae9e6bb749169bf5a8e0acfe179c3cb",
-   "sha256": "0qylzvx330klvadvdm60lihbl20yh1yfy7byj5w5n7549ckiz161"
+   "commit": "f60c17c8f4b8c9059f615e0895656de65ffb21dd",
+   "sha256": "1xqi111ilcqk3lj3xhkvlzj11vc58as0gia8pli9p5cidmyl8djk"
   },
   "stable": {
    "version": [
@@ -46425,17 +46543,17 @@
  },
  {
   "ename": "flymake-clippy",
-  "commit": "0a17820e6383af31230cd2853b58ce38e44208e0",
-  "sha256": "09zkmrn580cdbywz0qrhpylw15m9l1rgfq6kngj6wcsznrl501a7",
+  "commit": "97f662357b3c9ef5e0c38d93a0b9c101f536e23e",
+  "sha256": "1mrjmkay6wdb46salg867r7wvw8shykvdbdgxrlx16mq2ynk2sxg",
   "fetcher": "github",
-  "repo": "mgmarlow/flymake-clippy",
+  "repo": "mak-kirkland/flymake-clippy",
   "unstable": {
    "version": [
-    20231102,
-    1616
+    20250323,
+    234
    ],
-   "commit": "62c670c19e575a0d7dd723cbd195c18de60bb494",
-   "sha256": "16bhyssaqmg3sw34ilp9h8kwfp45jrirday0pwr1qvx2skdfry5m"
+   "commit": "38aeda6a8f4090b00f3c7fdb5188f80e04c556de",
+   "sha256": "01g1xcmv7br9g16p573hvqsmr6i3w1d2asb9nnizz3cf84p9kv2c"
   }
  },
  {
@@ -48591,8 +48709,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20260208,
-    1639
+    20260316,
+    2109
    ],
    "deps": [
     "closql",
@@ -48607,8 +48725,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "5c005c085dda7258696aded59983482e228654a3",
-   "sha256": "0qgy5pziq70mdjmg5vyzf9vbnyw6sf2xq8xyl4bvy1zyq5hhw20x"
+   "commit": "f46e2be47ae89b18a0d6bb4496e60e72aa7a0df1",
+   "sha256": "1n4am4v64s64pzxwsim67yx9p74gsr8pqi32z8rd0mkazpj1kzq0"
   },
   "stable": {
    "version": [
@@ -48699,15 +48817,15 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20241126,
-    829
+    20260312,
+    1136
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "fd9c013f5f8094fef99ddabde07d9041737b8454",
-   "sha256": "17cdnncilrqwa4x72vzbcpgx24d8zi9ng3fdpv89ffwbx5s4ny0r"
+   "commit": "d44bf536fdae83ad7a798565e21f59c02e461c47",
+   "sha256": "14wjms8q2pjbwain5gimfcalvxp6vfa1wwv2cb6wr11qdb64n9rd"
   },
   "stable": {
    "version": [
@@ -48784,14 +48902,14 @@
   "repo": "larsbrinkhoff/forth-mode",
   "unstable": {
    "version": [
-    20251027,
-    730
+    20260315,
+    803
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "8f526ed38b52404c0ce55df6df5c8cbbc8f1de69",
-   "sha256": "17n7mcixa4glcz1pfrb1jrx470zx3bjdxfp5bnvgyrm1gg7pgnzz"
+   "commit": "4450a3a5629b579f5d2045d0d8aec84193e9a31f",
+   "sha256": "1ab0lj1lnyrl4mai3xb9w9mxw8hk8l0kf52jx722lw14lhgavlr5"
   }
  },
  {
@@ -49341,11 +49459,11 @@
   "repo": "pdo/frimacs",
   "unstable": {
    "version": [
-    20250809,
-    723
+    20260308,
+    1807
    ],
-   "commit": "8f94c8389c559dee33ae271d97e4efa2fffbc47c",
-   "sha256": "012vx1v7mfp91isrlj49sm7ilyl5n7dgxrdr7l9v2v6zxcvdrkvr"
+   "commit": "e1f1599c6144e697b41059369f4d6010eca9019f",
+   "sha256": "0kw19l7sbk5h0xskavgfbbb6qzz3bmb3gs9zpiq6pfc5cp007sq8"
   }
  },
  {
@@ -51103,8 +51221,8 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20260217,
-    1835
+    20260316,
+    1811
    ],
    "deps": [
     "compat",
@@ -51112,14 +51230,14 @@
     "llama",
     "treepy"
    ],
-   "commit": "f87acd5c01f20d3d67ef5926b5e7230726ced835",
-   "sha256": "0l61hnc15s7q0s74xxfl7v3cdxnsalzpc6gr7jfj1hp12lmqa47p"
+   "commit": "42ebf0971f7d2702a71c9461ec235b1ca136aded",
+   "sha256": "04ms75ppnxxhd2kffxxnr8zn79n8wzcc76jhgcr9a0irpsx5fr60"
   },
   "stable": {
    "version": [
     5,
     0,
-    3
+    4
    ],
    "deps": [
     "compat",
@@ -51127,8 +51245,8 @@
     "llama",
     "treepy"
    ],
-   "commit": "278d9fb5f3f673a4ecfe551faeacc0dfd5de0783",
-   "sha256": "0bw8m3i05r6bm8drapxf8ldg71wgymkr15adl43lckp37kl7npyj"
+   "commit": "c22858596c1f5a1f5b439e475e7ba0e6a2e1718b",
+   "sha256": "1vcfpbaladkcnyzwgn4p62fszs2xj7gri8viznblrn0xsxlxrx22"
   }
  },
  {
@@ -53043,32 +53161,26 @@
   "url": "https://git.thanosapollo.org/gnosis",
   "unstable": {
    "version": [
-    20260224,
-    1202
+    20260316,
+    521
    ],
    "deps": [
-    "compat",
-    "emacsql",
-    "org-gnosis",
-    "transient"
+    "compat"
    ],
-   "commit": "efac49bb1c55779d41d1f0aa22a0fb18486b6722",
-   "sha256": "1fz7a08vfzw93gh6ikqpghk1b1pzllm8m5ryx3ng1r6lc4ql56ch"
+   "commit": "27d7370e9006c8cadd186df3e253f8fe33f6081e",
+   "sha256": "1mk7xaw2q1bagiybqcq3441sr1gyhzshhbc8ih1h1gbfvdqiimsc"
   },
   "stable": {
    "version": [
     0,
-    7,
+    9,
     0
    ],
    "deps": [
-    "compat",
-    "emacsql",
-    "org-gnosis",
-    "transient"
+    "compat"
    ],
-   "commit": "54660aabfa3200663053dd0063f2c215ef674ddb",
-   "sha256": "0a8bsmvj6wckq9fjpnqa9ccml4fwbia7415j4wrqbza6a9svilrx"
+   "commit": "27d7370e9006c8cadd186df3e253f8fe33f6081e",
+   "sha256": "1mk7xaw2q1bagiybqcq3441sr1gyhzshhbc8ih1h1gbfvdqiimsc"
   }
  },
  {
@@ -54841,15 +54953,15 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20260222,
-    120
+    20260319,
+    737
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "d221329ee3aa0198ad51c003a8d94b2af3a72dce",
-   "sha256": "1ffh2mwy9znjd0v9mh065lv122xg4nlnkbxwjfrsaqn1j1q2xc0c"
+   "commit": "bbfbd711fae64b079f7057d71772805edeb00a3d",
+   "sha256": "1f0j8r8iw1c00vqxlz63gisgxzjxb9cf6v8534njxivfny5c42m4"
   },
   "stable": {
    "version": [
@@ -54874,8 +54986,8 @@
   "repo": "karthink/gptel-agent",
   "unstable": {
    "version": [
-    20260213,
-    750
+    20260318,
+    709
    ],
    "deps": [
     "compat",
@@ -54883,8 +54995,8 @@
     "orderless",
     "yaml"
    ],
-   "commit": "8ba9056da2341468192e6417d47cb50e26636e97",
-   "sha256": "1si6sxvcczpjcrzgig1030faxgkl34zkrn08b71hd807flmpyqik"
+   "commit": "33a391871596c997c3dbce7f9f14457a94dd6c3c",
+   "sha256": "150bgsn1849y2p1hdkcyllvj59inydwhfqi0m2jwsw0jy0gk7qz8"
   }
  },
  {
@@ -54992,16 +55104,16 @@
   "repo": "ArthurHeymans/gptel-forge-prs",
   "unstable": {
    "version": [
-    20251216,
-    923
+    20260318,
+    1114
    ],
    "deps": [
     "forge",
     "gptel",
     "magit"
    ],
-   "commit": "6aa4183a1eba89172e40c518c0c22c4b772fc393",
-   "sha256": "181pvwwifxijm2qjczsl0ahf68qldncasff8rhkazxi5y21vdw19"
+   "commit": "aed2bbd21a359770a7739f18f34837ec8d0add24",
+   "sha256": "01p9n7515xn1blssv04lfb1yqm9g2zvjf9npqm3szmqrnxr88c0g"
   }
  },
  {
@@ -55494,15 +55606,15 @@
   "repo": "michelangelo-rodriguez/greader",
   "unstable": {
    "version": [
-    20260103,
-    2206
+    20260306,
+    515
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "66a405e49df0421e4d3b8cd4fc81716a949a9568",
-   "sha256": "18hzfz4an0kl2n538qf6qy14diw2yr5bna1lafvz92spz3wyzs6w"
+   "commit": "249959b6290cc97324a2cf5cbea5b2e44168afd4",
+   "sha256": "19jiahmn6cjjfr7ny604cqidwp49018q5w3avgssq93px8h4qdsa"
   }
  },
  {
@@ -56120,20 +56232,20 @@
   "repo": "bormoge/guava-themes",
   "unstable": {
    "version": [
-    20260222,
-    1518
+    20260319,
+    710
    ],
-   "commit": "1a8e3aa0f999a378344da0cf82ee843773526f9c",
-   "sha256": "1v562mb08nqhingdba4vcyjhqxwgqrmpaz3ai3j9mn1dwh6h6iak"
+   "commit": "bf357646d9c1333d719a1dd99566db315daeec2a",
+   "sha256": "1idh5nkxlgv5rp8b3lljjjq72ai6d34v7jv0igi8fbyczvlklh9m"
   },
   "stable": {
    "version": [
     0,
     11,
-    0
+    7
    ],
-   "commit": "1a8e3aa0f999a378344da0cf82ee843773526f9c",
-   "sha256": "1v562mb08nqhingdba4vcyjhqxwgqrmpaz3ai3j9mn1dwh6h6iak"
+   "commit": "eb62db7cc682f9366db780d8b25b44c62706c631",
+   "sha256": "1kj25ld6dq8g2ibj2v4hmp0083f1m7sa31k0kz42f5a0n8rakspz"
   }
  },
  {
@@ -56226,8 +56338,8 @@
   "repo": "guix/emacs-guix",
   "unstable": {
    "version": [
-    20260116,
-    1554
+    20260310,
+    758
    ],
    "deps": [
     "bui",
@@ -56237,8 +56349,8 @@
     "magit-popup",
     "transient"
    ],
-   "commit": "72833603ee54c7a8d955415869a332419680ca50",
-   "sha256": "14639wg2717yawj4qhmmzvirrvjy0s1jw2j9wgyzc21h7hl016pz"
+   "commit": "43151aa6902c7122e919d3ed688fd484ec004feb",
+   "sha256": "0zj4369i667z9v9lmmhc0zyfhia7xss5127p2hspi513mg415wsn"
   },
   "stable": {
    "version": [
@@ -56504,6 +56616,24 @@
    "sha256": "1kb34jm81jyp2lv0558c6q109pjb38vxrncq4qaq0b8zir8qcr3y"
   }
  },
+ {
+  "ename": "hackernews-modern",
+  "commit": "e796eac3820c9f400dcb51025f32fca2b105d656",
+  "sha256": "1ma5y3iinyhv6pyh7wn467vdlqap26nakk5zq9f9n3396hqnfppy",
+  "fetcher": "git",
+  "url": "https://git.andros.dev/andros/hackernews-modern-el",
+  "unstable": {
+   "version": [
+    20260223,
+    1814
+   ],
+   "deps": [
+    "visual-fill-column"
+   ],
+   "commit": "e0972d950b028ee7b6030dcc44265357e5c4108d",
+   "sha256": "12b28fprximbsv9s582anlzwfgj8xrpx9km01ai8w0jr9sbvmwql"
+  }
+ },
  {
   "ename": "haki-theme",
   "commit": "64a51bb9463da89c974b1dfaec56f62138d2f78d",
@@ -56902,20 +57032,20 @@
   "repo": "grafov/hare-mode",
   "unstable": {
    "version": [
-    20251002,
-    1915
+    20260316,
+    1559
    ],
-   "commit": "bd7e2e8b1437a45b60d6dc053ef26f47ec1436db",
-   "sha256": "0l31q53h3spw5g5fwa238dryxs563644gzgv1gcpshjda8dnmibf"
+   "commit": "7c757157502d916932bbc7668e1606a67e6b3b22",
+   "sha256": "0ga7wxl1mlfmnpfgqazjifp65126lnw0q55zz071n6ljcvvs0wgk"
   },
   "stable": {
    "version": [
     0,
-    2,
+    3,
     0
    ],
-   "commit": "bd7e2e8b1437a45b60d6dc053ef26f47ec1436db",
-   "sha256": "0l31q53h3spw5g5fwa238dryxs563644gzgv1gcpshjda8dnmibf"
+   "commit": "7c757157502d916932bbc7668e1606a67e6b3b22",
+   "sha256": "0ga7wxl1mlfmnpfgqazjifp65126lnw0q55zz071n6ljcvvs0wgk"
   }
  },
  {
@@ -57407,20 +57537,20 @@
   "repo": "mgmarlow/helix-mode",
   "unstable": {
    "version": [
-    20251125,
-    2011
+    20260313,
+    2319
    ],
-   "commit": "95720173db4b0d4a4fab17aa8413700484c92a77",
-   "sha256": "17migiz73riw4xyq2hl6i8fn0v3gzb30vh7djd3cvqw3z3wslp73"
+   "commit": "682049dbc0616f5f9737db3aad2aa1caacf71727",
+   "sha256": "1i41z8jqy7sm4cn1wm54xnkvfng8nkc499clk66vqppzjjrq8gnw"
   },
   "stable": {
    "version": [
     0,
-    8,
+    9,
     0
    ],
-   "commit": "32e01acddc582ae9eb27eabda974ce12996a9bb8",
-   "sha256": "12frkqmv0qbs4rqxdazki6xvhdb6ykr4xsrzk8ljlj19dniawhd8"
+   "commit": "f3f724ab2c933811a779e0cd6917829ab9e2de3c",
+   "sha256": "0rbchgcg3xkmia8qxh7v3mf0ijpzs7jx3g76dcc1zcpzj2kx46h5"
   }
  },
  {
@@ -58499,6 +58629,25 @@
    "sha256": "0icf0jdyd86w2sfkv499gbc579zypyc8lh9dgh3vcm6jp9fk0sc2"
   }
  },
+ {
+  "ename": "helm-eca",
+  "commit": "e3fa928cb92c5b69a0aba8d785e43bacc2d2a1af",
+  "sha256": "0vdanbqkhzpl0zdlim8d43pkxa811h1a98n1yn4zqspbxpx5m000",
+  "fetcher": "github",
+  "repo": "PalaceChan/helm-eca",
+  "unstable": {
+   "version": [
+    20260228,
+    137
+   ],
+   "deps": [
+    "eca",
+    "helm"
+   ],
+   "commit": "34402f053cf6f42b77ff20bbd0891160605cc20e",
+   "sha256": "1rarzjycz361mrhjw7xn1azr2rlpgmzipy9rw4wkyn2c869aq6sk"
+  }
+ },
  {
   "ename": "helm-elfeed",
   "commit": "79a43fffadf3e0116a5628b37157d7b67a2266b2",
@@ -63879,11 +64028,11 @@
   "url": "https://git.savannah.gnu.org/git/hyperbole.git",
   "unstable": {
    "version": [
-    20260220,
-    247
+    20260319,
+    1323
    ],
-   "commit": "8af4e68a25623dbe5134053cdadb0c5b06beec9f",
-   "sha256": "1w2h299v8z6gzcw91nl1gcb27p9mixkxqsxnkwgz8c0an1zz8i0j"
+   "commit": "fd1c0b04c2ca6b6a62e0bd311a31e0221200834b",
+   "sha256": "1z3ypc60wd4dbilm3xz10ga6jc7dqcwmx2fp0xb91n6zngpfdc7r"
   },
   "stable": {
    "version": [
@@ -65487,14 +65636,14 @@
   "repo": "petergardfjall/emacs-immaterial-theme",
   "unstable": {
    "version": [
-    20260219,
-    749
+    20260315,
+    922
    ],
    "deps": [
     "modus-themes"
    ],
-   "commit": "4d2920d48f07a7681b9fb98cf27f60bd1611c265",
-   "sha256": "0rd3djmpns1d76i1xrrbaixhzbpnhjj2q7q1cvbxsg6pqc0agavy"
+   "commit": "0c8c8f44a76c6171723f7f4111d990b237349a13",
+   "sha256": "011xcz59zbk2bqih33fmlws18izr5hvh3ik2jvckvc4agyrj4dvc"
   },
   "stable": {
    "version": [
@@ -65980,26 +66129,26 @@
   "repo": "clojure-emacs/inf-clojure",
   "unstable": {
    "version": [
-    20260220,
-    1437
+    20260227,
+    658
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "be5e9bd90775b35c8bc2ecb118d6af9a521b2d81",
-   "sha256": "19idc5383h2m6ia4zc4mcrhxdh2zlshqm6wxwh9bxqn7gb0hag8b"
+   "commit": "4d3b8fae32caf91e0f9432004bbe861f54ce9c0c",
+   "sha256": "05m4mf94f4lbn317h2zas50aqfbczigskx660g4zvzahyphjfszn"
   },
   "stable": {
    "version": [
     3,
-    3,
+    4,
     0
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "bdef6110a3d051c08179503207eadc43b1dd4d09",
-   "sha256": "0jcp8w4k37cfivwp1486znf7pz24fikic9qcc05ik0a31iqwna0h"
+   "commit": "4d3b8fae32caf91e0f9432004bbe861f54ce9c0c",
+   "sha256": "05m4mf94f4lbn317h2zas50aqfbczigskx660g4zvzahyphjfszn"
   }
  },
  {
@@ -66382,11 +66531,11 @@
   "repo": "jamescherti/inhibit-mouse.el",
   "unstable": {
    "version": [
-    20260215,
-    2013
+    20260314,
+    1908
    ],
-   "commit": "cffda3c6fe4f662e1438a347259d914db410f2dd",
-   "sha256": "0zylxqiyywllljxjy13cxflnpnklhlx75fqgmdyw2qvf75sby4zy"
+   "commit": "93d7e3f3dc2a869f025f743e9fc0bedf1aaa82f0",
+   "sha256": "1s958as7d46ha1pa7v1fik5pqvqxajry3v476pa6sf5l9glx3a2c"
   },
   "stable": {
    "version": [
@@ -67602,11 +67751,11 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20260213,
-    1157
+    20260318,
+    1355
    ],
-   "commit": "11649c347107cba5f7ef8fd67ad8e77bc3b2472c",
-   "sha256": "0y78pj15yj08a3gndin91vf222wsbg7fzn01gng1cc6cd91hhhhx"
+   "commit": "1005bff8a700b92dc464f770aff8a0db5b4a1c0b",
+   "sha256": "1ydkzq9hmbwc8xrg5i2j779fwmd7zrhyq6x9xzqlpf6k1j4jcgq5"
   },
   "stable": {
    "version": [
@@ -69436,25 +69585,25 @@
   "repo": "minad/jinx",
   "unstable": {
    "version": [
-    20260206,
-    847
+    20260309,
+    1544
    ],
    "deps": [
     "compat"
    ],
-   "commit": "75e8e4805fe6f4ab256bd59bec71464edbc23887",
-   "sha256": "10yrk5kd3ms27k48m8n8gwg83v557knamb9m1nyfgqhgb5h41vi8"
+   "commit": "61bed3f77d37ae02100e8a2ec1cfb849d649fa5d",
+   "sha256": "116kah9l2bw3a6a8hgvqb9bqb388m63j5603vlybgafkra46gjwl"
   },
   "stable": {
    "version": [
     2,
-    6
+    7
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b412673dec759131fe0abb346998b55225fbe771",
-   "sha256": "1rkgp1j4pc9i2305fjs20nrvn11dg22rj5vmwf4520baj7asd8m3"
+   "commit": "61bed3f77d37ae02100e8a2ec1cfb849d649fa5d",
+   "sha256": "116kah9l2bw3a6a8hgvqb9bqb388m63j5603vlybgafkra46gjwl"
   }
  },
  {
@@ -69465,8 +69614,8 @@
   "repo": "unmonoqueteclea/jira.el",
   "unstable": {
    "version": [
-    20260218,
-    721
+    20260315,
+    1613
    ],
    "deps": [
     "magit-section",
@@ -69474,8 +69623,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "b578426e7f4d6d4c41a41788053e88e6a5290f84",
-   "sha256": "0hiv8ynygnqv2b5d7s43zab8d75fc34n06jvlm0wscjkq8rkmnkm"
+   "commit": "1b1a43600ca138f3f8e56481bea6f629a4d877ec",
+   "sha256": "0qghm4a013ir1rhd3ifcr6h4rjidz83x5xlfjn5gjlhs2y205gqy"
   },
   "stable": {
    "version": [
@@ -70304,11 +70453,11 @@
   "repo": "taku0/json-par",
   "unstable": {
    "version": [
-    20260131,
-    913
+    20260307,
+    1319
    ],
-   "commit": "1c0e363a8d28bf66187d082c97370c2fa11adfcc",
-   "sha256": "00jig26gjvbfyiixlmbw2wxspnif73hwrwh9j2firj0kvvmq1zzc"
+   "commit": "a90a7e1bb878d2534a490366504dd716b5be6054",
+   "sha256": "1m1hv17p2dxm3rl1gj83fkrnmmmd3c8qmbn57mj53kpcdqjqmf17"
   },
   "stable": {
    "version": [
@@ -70951,8 +71100,8 @@
   "repo": "emacs-jupyter/jupyter",
   "unstable": {
    "version": [
-    20251201,
-    1512
+    20260307,
+    35
    ],
    "deps": [
     "cl-lib",
@@ -70961,8 +71110,8 @@
     "websocket",
     "zmq"
    ],
-   "commit": "de89cbeca890db51ba84aee956658f89aaa0b642",
-   "sha256": "09mcnl4piynzynjad7zy35rp6qn35xh1zrfc7kyws8qmii3561db"
+   "commit": "3b9caed3e4cc5f4bc0348eb65d17098de76904e4",
+   "sha256": "19gkwj6jiaj1py5yqf690lvmpnrdq4dxij85nyx558ryxgxx4n3k"
   },
   "stable": {
    "version": [
@@ -71027,11 +71176,11 @@
   "repo": "leon-barrett/just-ts-mode.el",
   "unstable": {
    "version": [
-    20251121,
-    1841
+    20260319,
+    1513
    ],
-   "commit": "9dd136bc809de85fa66a4665312eb0f55b1c8094",
-   "sha256": "0gmimdy2isfmyf622926y3w0a0fxm1q98ry0lbqjjvhfq9i2h3mc"
+   "commit": "94f788eccb13cd3ade827af5612ffe3cad5fddf0",
+   "sha256": "0rzgj007bjjlrgknhsdpk7vfhqpp9r1yxkhsj2a4ijg3rxw9s802"
   }
  },
  {
@@ -71042,8 +71191,8 @@
   "repo": "psibi/justl.el",
   "unstable": {
    "version": [
-    20260207,
-    411
+    20260228,
+    1147
    ],
    "deps": [
     "f",
@@ -71051,8 +71200,8 @@
     "s",
     "transient"
    ],
-   "commit": "36e5d5194bfc1ae4bd10663a4533546f0cec6d90",
-   "sha256": "0az6pkjjqlrh6l8rqdrij0nx4bsb3haw3p6jdlvb0qn620rq5glr"
+   "commit": "4a149c0ad91f60c4d4338e7aa0676ad792a52eca",
+   "sha256": "01wg76330lcff8bd83ym65yhbbwp48yrr2crafn2bdlncgd4whqy"
   },
   "stable": {
    "version": [
@@ -71610,11 +71759,11 @@
   "repo": "CodeAwareness/kawa.emacs",
   "unstable": {
    "version": [
-    20260217,
-    2240
+    20260307,
+    808
    ],
-   "commit": "713cb959fe82bbc7ca6d96cce7d5779e74f7839c",
-   "sha256": "0wsav2pm095smbbzpvnbvswnsc0cn4fr01fxw4anj838psvhsnyq"
+   "commit": "2aa16e40aaf044c27a7c79dfd5a3fe6656875979",
+   "sha256": "097ngsf9px7anhq1qjdd01y48m3mnkj7k3dmllgq066yj6vl930i"
   }
  },
  {
@@ -71659,11 +71808,11 @@
   "repo": "carldotac/kdeconnect.el",
   "unstable": {
    "version": [
-    20231029,
-    2250
+    20260315,
+    2359
    ],
-   "commit": "2548bae3b79df23d3fb765391399410e2b935eb9",
-   "sha256": "1qfy9hav2gzp4p1ahf0lvxig047wk9z9jnnka198w8ii78il1r8l"
+   "commit": "daee28249b852cc52f4f32d35704a97af5cc4b7d",
+   "sha256": "1bavmbjj06ymw54459gpf5zglk3n9g71nngw5bpx18dhkr0n6gb8"
   }
  },
  {
@@ -72048,14 +72197,14 @@
   "repo": "tarsius/keymap-utils",
   "unstable": {
    "version": [
-    20260101,
-    1836
+    20260315,
+    2122
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a3c94ce2c191eb990f9789456b82bf4870af04a0",
-   "sha256": "0ylbnlpgiwjb8g02ncr2r5d70hdkml6sl35gmv7b5yvpzki3jlnw"
+   "commit": "66f82bcb51e9f0e6749c0571db5baf61b51513b5",
+   "sha256": "0vr3avyfgh4xwbcgza2wismyimx8nqnsr9d75m5z5i11rh4p1zfm"
   },
   "stable": {
    "version": [
@@ -72445,11 +72594,11 @@
   "repo": "jamescherti/kirigami.el",
   "unstable": {
    "version": [
-    20260219,
-    1821
+    20260310,
+    1418
    ],
-   "commit": "fa7a52aa87592b86ace66869099d4b34129136db",
-   "sha256": "1srmrjc48kswkwnmcgljhymiqsbl3immy8hc8gamrqsxbdp7rznw"
+   "commit": "59d6aff6e3f160522072e36e9d3eb1b26668c4e6",
+   "sha256": "1dk12s9byfq80r34kjyyn45qnb89rpilfmrv6mngafmq2h0kvn6m"
   },
   "stable": {
    "version": [
@@ -72579,14 +72728,14 @@
   "repo": "benotn/kkp",
   "unstable": {
    "version": [
-    20250608,
-    1431
+    20260306,
+    1633
    ],
    "deps": [
     "compat"
    ],
-   "commit": "1a7b4f395aa4e1e04afc45fe2dbd6a045871803b",
-   "sha256": "0p0bz0d4qhjms833hb8xprzbizapddjc3pzibhvzwd5qpln1q9ib"
+   "commit": "73957230ffdd3dedf16f4436f61471bd1365abf6",
+   "sha256": "1j5igiys8asjg0v18flc7p71xjynqi7v8s06qgkac8djvjamd4lh"
   }
  },
  {
@@ -72965,8 +73114,8 @@
   "repo": "abrochard/kubel",
   "unstable": {
    "version": [
-    20260223,
-    1935
+    20260226,
+    2054
    ],
    "deps": [
     "dash",
@@ -72974,8 +73123,8 @@
     "transient",
     "yaml-mode"
    ],
-   "commit": "e2664f040eb71dba8ba2cbd4fccfe64842f0efb5",
-   "sha256": "0s9dv3g0l5wqxhl5vaiqj1i2hm18f7pvmyq31gqzvkl9v2k5x4f9"
+   "commit": "e32ee261fc5f20110c82746e6d106ada8411b813",
+   "sha256": "0dv9jsdp5maq0x55nzi00qnibszcvy309jl7lnx3lz0cwd40srb3"
   },
   "stable": {
    "version": [
@@ -73023,48 +73172,6 @@
    "sha256": "1a724p9xcl1x50bxrhyyriza3wmcm1q9ljflf9ba5fgl2vrvcw5h"
   }
  },
- {
-  "ename": "kubernetes",
-  "commit": "570bde6b4b89eb74eaf47dda64004cd575f9d953",
-  "sha256": "01430ql2z9fdhbadqacbl437vbf4fhcsanysf0d37i0aggjm9hag",
-  "fetcher": "github",
-  "repo": "kubernetes-el/kubernetes-el",
-  "unstable": {
-   "version": [
-    20250330,
-    1936
-   ],
-   "deps": [
-    "dash",
-    "magit-popup",
-    "magit-section",
-    "request",
-    "s",
-    "transient",
-    "with-editor"
-   ],
-   "commit": "938ef502414d093de827bf7f11bdb30843878a37",
-   "sha256": "1z0cadv3kyw3drd971zqisk4qw5hm1y9lwbs9g4g5626ys13wl5r"
-  },
-  "stable": {
-   "version": [
-    0,
-    18,
-    0
-   ],
-   "deps": [
-    "dash",
-    "magit-popup",
-    "magit-section",
-    "request",
-    "s",
-    "transient",
-    "with-editor"
-   ],
-   "commit": "b155d64aa72bd1175770db3518a67a347caa36dd",
-   "sha256": "169wyzkm7s260q1f61nkr9ys827disa2gj1shchz52g2qwxp9212"
-  }
- },
  {
   "ename": "kubernetes-evil",
   "commit": "870901c45fb35384953568a972aa36ad445e1ad9",
@@ -74125,11 +74232,11 @@
   "repo": "conao3/leaf.el",
   "unstable": {
    "version": [
-    20241018,
-    516
+    20260302,
+    652
    ],
-   "commit": "69c9b057cdeee560450c1d04a9a058235ecff0f7",
-   "sha256": "0jgdwx1g7k4dkbr1sp7y8vk1x9nbsav8sm35xh1j1r62mznlcpsf"
+   "commit": "b49e68613b8efba89c702141f49ad9b4460a7204",
+   "sha256": "16527xiddc9vnvvsghsy8gspcv431cn0z099aayjc9c1adxjr5v5"
   },
   "stable": {
    "version": [
@@ -74400,16 +74507,16 @@
   "repo": "kaiwk/leetcode.el",
   "unstable": {
    "version": [
-    20250417,
-    1453
+    20260312,
+    515
    ],
    "deps": [
     "aio",
     "log4e",
     "s"
    ],
-   "commit": "7f1d6804ed3b9de98d2737e1eab275cd9cbcdb16",
-   "sha256": "0id54jbcva1nnxb84sbg9pfs182fljrm127yw6qz83kmskgw9gas"
+   "commit": "716d47702eb4f044cfa096a4306149012a85785e",
+   "sha256": "0imamrp08ya1jpw1mgzq0zp2s9ckxlbsgs6pakjk06p4j3h9zw8n"
   },
   "stable": {
    "version": [
@@ -74566,11 +74673,11 @@
   "repo": "drghirlanda/lesim-mode",
   "unstable": {
    "version": [
-    20230627,
-    1350
+    20260318,
+    1318
    ],
-   "commit": "74bffc63058f64b3399e685cf0fe0a8f18cc491e",
-   "sha256": "1mwr5y9lr3rj91h2fzl70aasivrkkyv280vk7qs8ja63six8pg9b"
+   "commit": "8524702bcf9285c60066d38b4e9935b5bf053d38",
+   "sha256": "0v8hzp7mqwzxv4w1x4jjwcx79pnypa2d5lzwqhdhqq87ry8iy83v"
   }
  },
  {
@@ -74596,6 +74703,21 @@
    "sha256": "1rkjamdy2a80w439vb2hhr7vqjj47wi2azlr7yq2xdz9851xsx9f"
   }
  },
+ {
+  "ename": "let-completion",
+  "commit": "cc03e93e452b9a1663622d1d5d5dc83fd9430394",
+  "sha256": "1wv0k09q4k690bx6r24rphhddxv2vdmkaqdbvyyc9qhqxjcjix4w",
+  "fetcher": "github",
+  "repo": "gggion/let-completion.el",
+  "unstable": {
+   "version": [
+    20260308,
+    2258
+   ],
+   "commit": "491edec864d9120ccdaaa20a903d0cf5da67f9be",
+   "sha256": "1ps4y1wyw9v4kdlb7nbcs80556z9vpr91w10hr007wc9mpnrn1il"
+  }
+ },
  {
   "ename": "letcheck",
   "commit": "d6a0937f704e33bbb9ea8f101cd87c44e8050afb",
@@ -75276,11 +75398,11 @@
   "repo": "Judafa/linkin-org",
   "unstable": {
    "version": [
-    20251116,
-    1638
+    20260313,
+    2013
    ],
-   "commit": "1ce63411cc48a89a5b430516f7670f8af208047d",
-   "sha256": "1vassrpml46ralpwx6cffffas2v95xj1qsbni92fzvjs5wiybxxi"
+   "commit": "daab39c4e3dc5d77c55630e26f8b0339ae218dd1",
+   "sha256": "0iy6vipdf74ggz14brnj3hljq75kj2dfg49vlv0p85x0a5aacv1y"
   }
  },
  {
@@ -75452,6 +75574,36 @@
    "sha256": "0rxqam6cgi404m8n45mw73j3jdd2gb3iwpmyyixbv3cxfb7y1b0l"
   }
  },
+ {
+  "ename": "lisp-chat",
+  "commit": "e2591d611386b9d179c0c01dd026eb6c44a2b3f2",
+  "sha256": "0hwl6iwsmlfik5yliwpj5p0jw81wsngmdmcn71mhkcfz4fbzqmkz",
+  "fetcher": "github",
+  "repo": "ryukinix/lisp-chat",
+  "unstable": {
+   "version": [
+    20260315,
+    225
+   ],
+   "deps": [
+    "websocket"
+   ],
+   "commit": "1479a989508f2963f7b773b9133fbe1d34d559c4",
+   "sha256": "0agxcwjh2ri459zc1b4lxn8r3nm66zmckq694s4xphszp5fs3sqr"
+  },
+  "stable": {
+   "version": [
+    0,
+    8,
+    0
+   ],
+   "deps": [
+    "websocket"
+   ],
+   "commit": "1479a989508f2963f7b773b9133fbe1d34d559c4",
+   "sha256": "0agxcwjh2ri459zc1b4lxn8r3nm66zmckq694s4xphszp5fs3sqr"
+  }
+ },
  {
   "ename": "lisp-docstring-toggle",
   "commit": "0f7139a3ab88df2237fc068644d08ef5c00c8709",
@@ -75785,6 +75937,24 @@
    "sha256": "0mr0king5dj20vdycpszxnfs9ch808fhcz3q7svxfngj3d3671wd"
   }
  },
+ {
+  "ename": "lit-ts-mode",
+  "commit": "e2d0dee2b51ffc65f12b519c35c3e5e16d8a2d23",
+  "sha256": "0k724ziy4528dcivxgb4s0223k4v1bvahq3cwlv24cbbwa1p6s22",
+  "fetcher": "github",
+  "repo": "ispringle/lit-ts-mode",
+  "unstable": {
+   "version": [
+    20260224,
+    2121
+   ],
+   "deps": [
+    "template-literals-ts-mode"
+   ],
+   "commit": "9dae586c13b28c467cda462c767d10e2ade3658f",
+   "sha256": "0z67934bjpb58sp1n6s41689l5nw1kn7hz3x3pf6msjyd1phrrxx"
+  }
+ },
  {
   "ename": "litable",
   "commit": "74f2190b653907985e49a96ded986ab11b4946d7",
@@ -76055,11 +76225,11 @@
   "repo": "donkirkby/live-py-plugin",
   "unstable": {
    "version": [
-    20260222,
-    40
+    20260227,
+    509
    ],
-   "commit": "e3d1436a7c279084587b40534f96cfd33aff25b4",
-   "sha256": "0rvnanq6dslnkx6vyb20sn6hsbzqa2rfcabws9dy9dyig98ahnf9"
+   "commit": "7655ee7a7294cd486fd02603d76061c1c773e058",
+   "sha256": "1z2g2b0dsf5br3q8i3hb1l3h3gzqk1a9iyjqpmf4kc0w8xw9gjch"
   },
   "stable": {
    "version": [
@@ -76169,26 +76339,26 @@
   "repo": "tarsius/llama",
   "unstable": {
    "version": [
-    20260217,
-    2104
+    20260301,
+    1253
    ],
    "deps": [
     "compat"
    ],
-   "commit": "de61773fc378d40f478f8daf67543a51889ecded",
-   "sha256": "12a7k3qkjycksni7cl99bx9fw6fglnxga4jzzgh942si1p31mmc2"
+   "commit": "d430d48e0b5afd2a34b5531f103dcb110c3539c4",
+   "sha256": "07rjfjk01gd4jqk38wc0a2vrsk15p8sx0varqbhjdyns7w2xs1d7"
   },
   "stable": {
    "version": [
     1,
     0,
-    3
+    4
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2a89ba755b0459914a44b1ffa793e57f759a5b85",
-   "sha256": "1fcribk74shqz757b8i4cybpia7j3x886lxfa5vlzxc3wwlf3x37"
+   "commit": "d430d48e0b5afd2a34b5531f103dcb110c3539c4",
+   "sha256": "07rjfjk01gd4jqk38wc0a2vrsk15p8sx0varqbhjdyns7w2xs1d7"
   }
  },
  {
@@ -76748,7 +76918,16 @@
   "unstable": {
    "version": [
     20260225,
-    807
+    1826
+   ],
+   "commit": "0b013df2611d13f88e59a5d3007677d2e34d7b5e",
+   "sha256": "1sb0aic5y30r2wbd2kcj2jyps5sy163h9rmskgdf550h9xh5ap47"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
    ],
    "commit": "068b03d0047a4cba674dd3463b05fb5fd4a51e19",
    "sha256": "1jgwa59ac5mrc80m8gybsqcxl22328nl37rl9yzxvb9vy169kp5s"
@@ -76842,8 +77021,8 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20260222,
-    1609
+    20260309,
+    304
    ],
    "deps": [
     "compat",
@@ -76851,8 +77030,8 @@
     "seq",
     "stream"
    ],
-   "commit": "07ff6c900fbe9fd218a5602974507e81c3165f6d",
-   "sha256": "0s6znxib8fn7abj6wlhqlvqxam7r8cyrh2070b6kja3i52bjan43"
+   "commit": "b78b88173df00cf95cda401a6d3b0872dce8aa08",
+   "sha256": "156r43kpfk2kdkgj7m6pk4pql4y9vsj5igwni00dzr437y74sb2p"
   },
   "stable": {
    "version": [
@@ -77223,8 +77402,8 @@
   "repo": "emacs-lsp/lsp-java",
   "unstable": {
    "version": [
-    20251118,
-    1411
+    20260312,
+    1356
    ],
    "deps": [
     "dap-mode",
@@ -77236,8 +77415,8 @@
     "request",
     "treemacs"
    ],
-   "commit": "094593d9c13d6d0b03d526d46e7fb0ee28c29afc",
-   "sha256": "16xsxrjaznj9hki35v2z3i29ylbd9nk62km40spa10xrlljlwch5"
+   "commit": "0a9f4d0b3ddf300bc9ca7546f5bed288bdfc8377",
+   "sha256": "1rc9fy27kzgs6hdp7j9ybzmzxmcdj63jzwzsxfzlm8pqp1y8xkcb"
   },
   "stable": {
    "version": [
@@ -77456,8 +77635,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20260224,
-    1434
+    20260316,
+    2146
    ],
    "deps": [
     "dash",
@@ -77468,8 +77647,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "3e55ca80712d66f2fc38bad514b5e2521751433d",
-   "sha256": "1mj015973i8s146cx93vni80wjqlvlr5is0qvzxin6s9vghfv1hl"
+   "commit": "197f56bf7a38b564cc5dec26d66b5f494da39783",
+   "sha256": "1r0ndan2z1j46bp46x3dfszmc13v8l846izjf0ai0988hgb5cvwv"
   },
   "stable": {
    "version": [
@@ -78309,14 +78488,14 @@
   "repo": "amake/macports.el",
   "unstable": {
    "version": [
-    20250529,
-    2306
+    20260313,
+    58
    ],
    "deps": [
     "transient"
    ],
-   "commit": "f1a4a103ca6a0c32669b3f9e689889e6ccec2bc1",
-   "sha256": "0a7grxadi9vyyndb30j7zvrbqyrpn9n72a92n2j9xddmvqalf8hj"
+   "commit": "6de6616e6aeb762dfd287f72c09efce15e8c26f4",
+   "sha256": "1vdaj37rqwxcqcxdafsh2sxnj6mi86mllzhcld64biv1q6kj4k1d"
   }
  },
  {
@@ -78548,8 +78727,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20260221,
-    1634
+    20260319,
+    2236
    ],
    "deps": [
     "compat",
@@ -78560,8 +78739,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "0376b01d7d2036666dc3e0bc318a235fd88a2686",
-   "sha256": "15llbr0nl4kk2p42wd702kaghdjym93hwwffkfx6c9dwi8vp6cm3"
+   "commit": "c7b0342dc71fdc32c49a68168018b386746b3e5c",
+   "sha256": "11xxp8bc6alz505b2cnwb42x726z96a5alf21nq56s2qjr2vw5mh"
   },
   "stable": {
    "version": [
@@ -78590,14 +78769,14 @@
   "repo": "magit/magit-annex",
   "unstable": {
    "version": [
-    20240811,
-    1850
+    20260315,
+    126
    ],
    "deps": [
     "magit"
    ],
-   "commit": "9db0bc61461f222106c7ae3d8cd6d3de1f1b143f",
-   "sha256": "0gbrn80xcwhfav962hjv6lhx444b81jknzj22zb8d5piqfpg8rvc"
+   "commit": "8ac55bdaab50cc1a5124d586ec79abadc3ca7b76",
+   "sha256": "1n02wh1cbvmbzshr5qda7y0avaynz1qi351jm6k35qy5yfmbx84l"
   },
   "stable": {
    "version": [
@@ -78612,6 +78791,24 @@
    "sha256": "0gbrn80xcwhfav962hjv6lhx444b81jknzj22zb8d5piqfpg8rvc"
   }
  },
+ {
+  "ename": "magit-browse-commit",
+  "commit": "26c20074fd0a481cce8365bb59ab083130d1c90b",
+  "sha256": "1cmkx0wwq5ywpc4p3xb2clnf7p5d63hdgyybn3x10ncrnsikcl3n",
+  "fetcher": "github",
+  "repo": "bbw9n/magit-browse-commit",
+  "unstable": {
+   "version": [
+    20260311,
+    511
+   ],
+   "deps": [
+    "magit"
+   ],
+   "commit": "aedf47b76642566de7992f3d6834c7fc8b77d68c",
+   "sha256": "0wh6d1q9gdx7y8j0k65y3zq6k6zi6lizgl4ixjawpsfzqhv7hcay"
+  }
+ },
  {
   "ename": "magit-commit-mark",
   "commit": "962f7c87d0630399ea388f25ec5792fa2f2b4489",
@@ -78961,14 +79158,14 @@
   "repo": "magit/magit-imerge",
   "unstable": {
    "version": [
-    20240811,
-    1933
+    20260315,
+    29
    ],
    "deps": [
     "magit"
    ],
-   "commit": "e9955c3b4dac2661f67d9882ed3367471e529cfc",
-   "sha256": "0wv37c6rjnmvba14p1zw2fvs698fxj3ka9nhlk1d7bg6wsyscr99"
+   "commit": "c7853332260298688f8f13cf8e5fdee932d7acae",
+   "sha256": "0fvsc6x6mjs1y5k6pg14ch18133hkqa75i30r1rj3y2m085wcvfw"
   },
   "stable": {
    "version": [
@@ -79345,14 +79542,14 @@
   "repo": "magit/magit-tbdiff",
   "unstable": {
    "version": [
-    20250915,
-    2109
+    20260315,
+    55
    ],
    "deps": [
     "magit"
    ],
-   "commit": "f77cffb98dae726f011b133db8936df9ac4a657a",
-   "sha256": "1cl1y7bb9jsl02vhhgsbqrsbi447z0a21h9344r1zaxspaajal3p"
+   "commit": "e7391536e23a0d6d28cc4b153db3f446a51da8b7",
+   "sha256": "10kcqcamg4jf24kdsp7zah8v9rvjs7a76ryq98vyx8hxkfx9qs4z"
   },
   "stable": {
    "version": [
@@ -79507,15 +79704,15 @@
   "repo": "hrishikeshs/magnus",
   "unstable": {
    "version": [
-    20260225,
-    413
+    20260316,
+    405
    ],
    "deps": [
     "transient",
     "vterm"
    ],
-   "commit": "56cec058a0e368c77c727577d3e1453d0ae7b6bc",
-   "sha256": "1xzimslbf52vnc34gxhgl33949s5vr4x35hcs30ln3h5lmv427r0"
+   "commit": "a22c090df03321cc94514d670075ccac3f1988e8",
+   "sha256": "1aa1gixic1vkqnn4b74w65ym9q2wmk26ydc6z86z946c17k26zlx"
   }
  },
  {
@@ -79998,25 +80195,25 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20260220,
-    1149
+    20260309,
+    1545
    ],
    "deps": [
     "compat"
    ],
-   "commit": "142e4da1bd76dc5bdbbfd15532571b8a271e680e",
-   "sha256": "18f58v9pa7sa3552jpwma1j9z0ypi3409byprxaisvbqsdwzq4xi"
+   "commit": "d28a5e5c1a2e5f3e6669b0197f38da84e08f94a0",
+   "sha256": "12gz095kmlj5xvx6709jl388x16724hivnncan9s52yf8rfjnlbm"
   },
   "stable": {
    "version": [
     2,
-    9
+    10
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0d08fbea0f1182627891240780081ba528c1348b",
-   "sha256": "0l77djsjamfnn8064gb2z9m3wxcyxcfnfyk5sjm8w82hqd73410f"
+   "commit": "d28a5e5c1a2e5f3e6669b0197f38da84e08f94a0",
+   "sha256": "12gz095kmlj5xvx6709jl388x16724hivnncan9s52yf8rfjnlbm"
   }
  },
  {
@@ -80147,6 +80344,21 @@
    "sha256": "1j37x4rqx2syhrmv1iwq3r3myc01jsczszm7bja3rj156hc6fqz0"
   }
  },
+ {
+  "ename": "markdown-indent-mode",
+  "commit": "4db56e6c593ddacef9de4126209f66e6cfe28335",
+  "sha256": "05gfyy87g30j86kwkna0mp24b9bla016yg8k5x4vvr1mv8p8wmr9",
+  "fetcher": "github",
+  "repo": "whhone/markdown-indent-mode",
+  "unstable": {
+   "version": [
+    20260308,
+    1640
+   ],
+   "commit": "44aa4ddb57c0a0787302ae4ed3e054d9af12004d",
+   "sha256": "1a3nd1ljqw2f3nkv3h1czhx0w5pm1a441d87prfg23fqc6ym70p6"
+  }
+ },
  {
   "ename": "markdown-mermaid",
   "commit": "e99f7e1c90d6fe954e292e4df1655a17fc7cba1c",
@@ -80173,19 +80385,19 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20260209,
-    459
+    20260315,
+    350
    ],
-   "commit": "9de2df5a9f2f864c82ec112d3369154767a2bb49",
-   "sha256": "190ydqc3m9wyd5qpnic20axr3kbj0crwghn0gqjprq8b00qh7f3a"
+   "commit": "877d943cc344661c85b222a6c60737f4cc816084",
+   "sha256": "0yglw0768zrpzk4fs1vpy0mwis27sb3595p0xwnd7d5l404dnvwj"
   },
   "stable": {
    "version": [
     2,
-    7
+    8
    ],
-   "commit": "1c7aecba67cc478ca3f6bd7899dc06956e4762f4",
-   "sha256": "1w6y18bg0fpvb5xwr827ynzbj0f0nh3dms3n0xq6hg38dcyly46b"
+   "commit": "f5d520b3ee7722dd2231ab586ba51d8eb166e49b",
+   "sha256": "05xcmp744sm1cp38zal5sqzj463igbsfhjn7vhgpzd97df95h9mp"
   }
  },
  {
@@ -80273,6 +80485,30 @@
    "sha256": "11p486r79rklfqad7ar9cbyg4czla59fl0zcc0asa5zgdav17mww"
   }
  },
+ {
+  "ename": "markdown-table-wrap",
+  "commit": "2f8402b4772fbfc093fff5467075967d6a55dfa1",
+  "sha256": "1jmd21ynahs2nzxa1kfnpbcd7ff2n9z1gk1x177iyh9iq3hr3dhr",
+  "fetcher": "github",
+  "repo": "dnouri/markdown-table-wrap",
+  "unstable": {
+   "version": [
+    20260318,
+    1614
+   ],
+   "commit": "afc8214c6a2109891c5adf5ee7f75b8d8a2c4a35",
+   "sha256": "0n21p6r3bdnpj611m79qlipr54rwk3sbg2bqqcybb9qnx8sfwl3g"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
+   ],
+   "commit": "afc8214c6a2109891c5adf5ee7f75b8d8a2c4a35",
+   "sha256": "0n21p6r3bdnpj611m79qlipr54rwk3sbg2bqqcybb9qnx8sfwl3g"
+  }
+ },
  {
   "ename": "markdown-toc",
   "commit": "4db1e90be8e34d5ad0c898be10dfa5cd95ccb921",
@@ -80533,14 +80769,14 @@
   "repo": "deirn/mason.el",
   "unstable": {
    "version": [
-    20260209,
-    1847
+    20260308,
+    338
    ],
    "deps": [
     "s"
    ],
-   "commit": "fe149182385e1f4c957c783e7c78fa6dc837809f",
-   "sha256": "0ydijn049lwjnhfd558n5bpy0hxrg17cgav54d4pfbhk2xvcp97j"
+   "commit": "13762996bb91a6abc667d56878da47b2e7ba409e",
+   "sha256": "0vw91fsc1x1vwdd2djlhp51z0l7i7vycdypn8crfb6sbzkdp5bp0"
   }
  },
  {
@@ -80551,28 +80787,28 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20251201,
-    1553
+    20260318,
+    1725
    ],
    "deps": [
     "persist",
     "tp"
    ],
-   "commit": "3c00418bfbb13f450551c28a97f8870e8ce3fef9",
-   "sha256": "09vv8gb7pnk4js9n44fpch69x0a3bs1ajixfli2fq7lfdwsphvls"
+   "commit": "703f3645417f545df2d2cd07731d5f99ca347229",
+   "sha256": "02mhwihzr72vxlx4a2ls849wsich1h0vkrwkyk7v6gna48078ah2"
   },
   "stable": {
    "version": [
     2,
     0,
-    7
+    13
    ],
    "deps": [
     "persist",
     "tp"
    ],
-   "commit": "1ac040c113c061c173206658657cdee708001471",
-   "sha256": "1yv9qvxbx1p62451mx6mbacy7a24pl91i778bwlgwfvkcyb0ihbp"
+   "commit": "703f3645417f545df2d2cd07731d5f99ca347229",
+   "sha256": "02mhwihzr72vxlx4a2ls849wsich1h0vkrwkyk7v6gna48078ah2"
   }
  },
  {
@@ -80702,6 +80938,21 @@
    "sha256": "0y8mk22jklj0bappvfjmkz8cf9j9ppsbgp770fvc6m62xf544jlx"
   }
  },
+ {
+  "ename": "mathprog-ts-mode",
+  "commit": "076a5aca4148170e8237793df55a0c0262d08d4d",
+  "sha256": "18n7g0i59jw2y1i9xhbaqxvbjwqmzava76pwiphvr7bym2ynb0sl",
+  "fetcher": "github",
+  "repo": "smoeding/mathprog-ts-mode",
+  "unstable": {
+   "version": [
+    20260225,
+    1548
+   ],
+   "commit": "a45ccc2a252aaeb34fbd2c180d8b428bb38bebc1",
+   "sha256": "0jwh5v7c56wsyxksrvmm64gwvlb3v73vs2avp9v3y4hgwb4fbwb8"
+  }
+ },
  {
   "ename": "matlab-mode",
   "commit": "9f8a242497f554bb87e5069d12b2c1a79d479c06",
@@ -80710,20 +80961,20 @@
   "repo": "mathworks/Emacs-MATLAB-Mode",
   "unstable": {
    "version": [
-    20260222,
-    2111
+    20260315,
+    1223
    ],
-   "commit": "67dad7af8a04723593fe096d416b21690ce65e31",
-   "sha256": "1v20rqzs24wz7jc5r3i8akw0cyqj47k3c20n769mb19xjrad8k4a"
+   "commit": "f21e88655823e25c6f72c38c6e508a5dada17088",
+   "sha256": "0174yi7r4qwcgpb46i9szx1b2qc20wkp1laxj00r564119sv1m0r"
   },
   "stable": {
    "version": [
     8,
     1,
-    1
+    2
    ],
-   "commit": "e6923314f3ffb291e45ece6b1ce08a0961e31adb",
-   "sha256": "0x34gqpcx1k387h3kn3gam1n2x79idqiq44vcrr98ims2zix812g"
+   "commit": "f21e88655823e25c6f72c38c6e508a5dada17088",
+   "sha256": "0174yi7r4qwcgpb46i9szx1b2qc20wkp1laxj00r564119sv1m0r"
   }
  },
  {
@@ -80983,11 +81234,11 @@
   "repo": "laurynas-biveinis/mcp-server-lib.el",
   "unstable": {
    "version": [
-    20260116,
-    1406
+    20260319,
+    1344
    ],
-   "commit": "8c494fbb79cc7aba789d5ca583e3736345b39a15",
-   "sha256": "00fq3bgpir2c7ppjp1nnb75xzrfaa9pksxscqhb1pkqpkd52ka6d"
+   "commit": "69722cd8f6e2c6bb1beb921f0a44a0d71a01902f",
+   "sha256": "01gmsqkgy1ldh37d524nvbz00myz4bszc9hgy4wwda8pv56wwq5g"
   },
   "stable": {
    "version": [
@@ -81014,6 +81265,30 @@
    "sha256": "1llwvcbwfj5mw100rx2hp8vcr7kawpl18nvy6vxl6brqw7ka0d2s"
   }
  },
+ {
+  "ename": "md-ts-mode",
+  "commit": "69bc1fb84360608953e53a37633e1369d09b4a11",
+  "sha256": "1q0w6klbviymh67ia039bjf0yhvr4hm6j3hz276wdkzvd5i973xq",
+  "fetcher": "github",
+  "repo": "dnouri/md-ts-mode",
+  "unstable": {
+   "version": [
+    20260309,
+    11
+   ],
+   "commit": "209f7b89383169ad759ba6bec8642d3fc15ce212",
+   "sha256": "0fiblwqn66xp38n50mca9zcmrxassmxqiyfmn86gwp4zcfbifx9i"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    0
+   ],
+   "commit": "209f7b89383169ad759ba6bec8642d3fc15ce212",
+   "sha256": "0fiblwqn66xp38n50mca9zcmrxassmxqiyfmn86gwp4zcfbifx9i"
+  }
+ },
  {
   "ename": "md4rd",
   "commit": "48d4a3b3337e16e68631409d1de0ce67ae22b837",
@@ -81128,11 +81403,11 @@
   "repo": "hexmode/mediawiki-el",
   "unstable": {
    "version": [
-    20251123,
-    1653
+    20260303,
+    2008
    ],
-   "commit": "cf091148fd8fcf17d81bc5ad556ae18c839f6507",
-   "sha256": "199vkks9adkw7rvac960sz2625n0pa7zr2bixrb552dvh29c1lxc"
+   "commit": "e7b229450ac5383c4cde2639836cb0dc99220127",
+   "sha256": "1ygiq0xvxm5jgx9l50wicviq4j6b02ss2fydzkaz47zsffr8mhk2"
   },
   "stable": {
    "version": [
@@ -81152,11 +81427,11 @@
   "repo": "ideasman42/emacs-meep",
   "unstable": {
    "version": [
-    20260114,
-    2349
+    20260316,
+    742
    ],
-   "commit": "a9ddd7bb069115353d41ec352427509b07fa634f",
-   "sha256": "05v6s022apmv5ag5lvahh5z5lhajjh5h2n0rbmgr9cx8mws99364"
+   "commit": "f11d4436f7e39dfaf82020a390917102e3fd8d27",
+   "sha256": "1mg8rmlrkcp2ckkhzrx10dxs1bmhhnh33yn56q9bfakqnnzbpnj4"
   }
  },
  {
@@ -81579,11 +81854,11 @@
   "repo": "abrochard/mermaid-mode",
   "unstable": {
    "version": [
-    20260217,
-    1737
+    20260306,
+    2210
    ],
-   "commit": "3b972164bf6a20b2f51607791b1e593ffa1e63cc",
-   "sha256": "0v9z7a4g5s7b2wrc3105bfr6wzilczvzv14vrwa3cpjdhyd8gdbi"
+   "commit": "127fad71666faacf4e962a1498f3fe08910cc6c4",
+   "sha256": "0nr89nnk3gwwm8ij9n49afmc384s3lrxzfmip47q4i03z40dkh38"
   }
  },
  {
@@ -81877,11 +82152,11 @@
   "repo": "kazu-yamamoto/Mew",
   "unstable": {
    "version": [
-    20251127,
-    544
+    20260310,
+    511
    ],
-   "commit": "505fa0a42dd16a361bd08030318725ddc8bd8954",
-   "sha256": "1pvdwwzh0v0i013dg1g76zw5dkmc49s5i64a5wqrw2nbjjn6wrm8"
+   "commit": "9cbe1f910f3b8909caa28af588c05d243e2f8f8a",
+   "sha256": "145zyrdqiazw6g92y92agy60fxhbvqm7bp5ysg969qwgmqsjd8kw"
   },
   "stable": {
    "version": [
@@ -82230,14 +82505,14 @@
   "repo": "eki3z/mini-echo.el",
   "unstable": {
    "version": [
-    20251203,
-    1147
+    20260225,
+    1510
    ],
    "deps": [
     "hide-mode-line"
    ],
-   "commit": "3a490395652ff7938129f84c7154996672244baf",
-   "sha256": "1y40xffpakq7b8wrbvhcncrhvd006h44avms5nzyypisvcdmjvbf"
+   "commit": "d5e5ab763184d0eac2b3dc72e1aac4a7b2e6762f",
+   "sha256": "1j09w2br0r8szfhs7x3pgizfvlf8bi69kw49bkdv5l9700pb3rsl"
   },
   "stable": {
    "version": [
@@ -82619,15 +82894,15 @@
   "repo": "milanglacier/minuet-ai.el",
   "unstable": {
    "version": [
-    20260203,
-    254
+    20260318,
+    505
    ],
    "deps": [
     "dash",
     "plz"
    ],
-   "commit": "dd8301f05dce2c5c536947a6b9bd262a81018e69",
-   "sha256": "12fsxwg6800954rf58ihnh7c3ka86yy4km0vs418m7b29fm5x7g3"
+   "commit": "1d94d7bea657e5b17b135ec232aeb2d77cf0c5da",
+   "sha256": "1mmxlww28yrzvaqd1n4g05rmniq1x6ywsdd75ap85p7g4cbiqn19"
   },
   "stable": {
    "version": [
@@ -83398,11 +83673,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20260222,
-    643
+    20260320,
+    617
    ],
-   "commit": "b45b0d8a7c1e8b9679eea7ec366207280e4f89ed",
-   "sha256": "08wn814p3izbxg6cjdzczxvd44vc3d7kqx65pfaiwnya9iwply8n"
+   "commit": "e5fb7f2229a0f825332360f4d3ad916f632c086f",
+   "sha256": "1gwb5y8faif334b7kgrdamr7dq1ib7nvhamlzc6l8rxk6nyx17xi"
   },
   "stable": {
    "version": [
@@ -83422,11 +83697,11 @@
   "repo": "kuanyui/moe-theme.el",
   "unstable": {
    "version": [
-    20260211,
-    617
+    20260304,
+    1519
    ],
-   "commit": "4d779e8af108cd0b2867a9145453ce1dd46678df",
-   "sha256": "1fzn02w8997g6klq7xnr7pcschg1zj2jb44s1iaxbsq6ngvwivpj"
+   "commit": "075f91acc2a7ad722bdda0ab945a7fb0f7c4565f",
+   "sha256": "1z3whsgjj404dxylgz430l0n8j9kbjab87phy6g8q2pqciailbd8"
   },
   "stable": {
    "version": [
@@ -83619,11 +83894,11 @@
   "repo": "dawidof/emacs-monokai-theme",
   "unstable": {
    "version": [
-    20170630,
-    2048
+    20260303,
+    647
    ],
-   "commit": "f342b6afc31f929be0626eca2d696ee9fab78011",
-   "sha256": "1lgsqrwf21b0rh4x8nmj08a46ld7dkq4jhwxi1fi7a9xhmi2yd4i"
+   "commit": "864ab2c8c32e50f0ec6f1563107152814e4a0e38",
+   "sha256": "1ii961vl8r4wc1dx0vn17sc45vpqsabwlamdh8g5yd0cjgfdk2b6"
   }
  },
  {
@@ -84615,20 +84890,20 @@
  },
  {
   "ename": "mu-cite",
-  "commit": "f9103b6c58996e75c0e5c23fc0fb12afd65424c0",
-  "sha256": "15g09apnaja71iyy379p3ic4vxm492vdbw4i40s5cmx9mr7bjmb0",
+  "commit": "7e2b1ce2a242f396cc9c713e3d086eeee53c4a6d",
+  "sha256": "1m63s4xzknpl9kkx11387fp1vxpx3sn168x74vsr7y3d44f0gg7n",
   "fetcher": "github",
-  "repo": "ksato9700/mu-cite",
+  "repo": "cvs-m17n-org/MU-CITE",
   "unstable": {
    "version": [
-    20190803,
-    439
+    20260309,
+    2341
    ],
    "deps": [
     "flim"
    ],
-   "commit": "b2c83bbce4646d100b942f0f0de0877a8d47298c",
-   "sha256": "1kg4l88k4gwv7zczmbgxzpmifkbklf3yzlk849igs01z4jvh2bkc"
+   "commit": "01345683477c6802f437a63ae2df3d8df1665f6d",
+   "sha256": "0arj87kfhw8h3g8vhi7arhmdv97vvawacqpck7rwrylfb65mz5ch"
   }
  },
  {
@@ -85387,6 +85662,30 @@
    "sha256": "1nxsbvhh99kwbgaxzmraryayppfmci2grg591zj8yhdh6d3l1jmj"
   }
  },
+ {
+  "ename": "mutype",
+  "commit": "82175956b313686f820a4f1d4c60aea4157341df",
+  "sha256": "067d1a24fkxf28dy2j12bfzknf6n7al3nx4ki0qymsfx0ar4xbm5",
+  "fetcher": "github",
+  "repo": "suxiaogang223/mutype",
+  "unstable": {
+   "version": [
+    20260310,
+    330
+   ],
+   "commit": "731c4ce4c72850ac18e35f8739b229343fb15582",
+   "sha256": "15wd6b685k0592jl8xb2qqf4k6q5fixc0fgzcn1fcwzfdk15ls9h"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "commit": "74e59fece04af2a27f965c3ef1e5ed863eecf2b3",
+   "sha256": "1cdd3mjxc6xx5qqd03iz2anfpbciccciwwjd3x62vrbn1nswxh66"
+  }
+ },
  {
   "ename": "mvn",
   "commit": "7fabdb05de9b8ec18a3a566f99688b50443b6b44",
@@ -85429,11 +85728,14 @@
   "repo": "alezost/mwim.el",
   "unstable": {
    "version": [
-    20181110,
-    1900
+    20260227,
+    705
+   ],
+   "deps": [
+    "seq"
    ],
-   "commit": "b4f3edb4c0fb8f8b71cecbf8095c2c25a8ffbf85",
-   "sha256": "0l3k611gp9g2x2vfmh92wnhnda81dslpwwpb8mxmzk308man77ya"
+   "commit": "e44a7a0a76262d7000b726bfa848cc62e21d7985",
+   "sha256": "0r3map8dmrzfsi7qjhv4j3bv3ljngm3cddc19dxj10w4fgkxrs9l"
   },
   "stable": {
    "version": [
@@ -85708,20 +86010,20 @@
   "repo": "mekeor/nael",
   "unstable": {
    "version": [
-    20260222,
-    33
+    20260309,
+    1253
    ],
-   "commit": "fbfb6757365cbde89d7ae0b56727315db15d31e4",
-   "sha256": "13pm7l895n8h7980l1prfcpcdl923dvkqvjf5gqz8kv95d5bb0fx"
+   "commit": "c1d349746731bbff6bf1887c51eb7a1f3bea5c4c",
+   "sha256": "08j5fl6rydr9nvffqgzwjm9zzbwfwzy11p6k9psxwl30j39b0z2z"
   },
   "stable": {
    "version": [
     0,
     8,
-    2
+    3
    ],
-   "commit": "fbfb6757365cbde89d7ae0b56727315db15d31e4",
-   "sha256": "13pm7l895n8h7980l1prfcpcdl923dvkqvjf5gqz8kv95d5bb0fx"
+   "commit": "c1d349746731bbff6bf1887c51eb7a1f3bea5c4c",
+   "sha256": "08j5fl6rydr9nvffqgzwjm9zzbwfwzy11p6k9psxwl30j39b0z2z"
   }
  },
  {
@@ -85732,28 +86034,28 @@
   "repo": "mekeor/nael",
   "unstable": {
    "version": [
-    20260222,
-    33
+    20260309,
+    1253
    ],
    "deps": [
     "lsp-mode",
     "nael"
    ],
-   "commit": "fbfb6757365cbde89d7ae0b56727315db15d31e4",
-   "sha256": "13pm7l895n8h7980l1prfcpcdl923dvkqvjf5gqz8kv95d5bb0fx"
+   "commit": "c1d349746731bbff6bf1887c51eb7a1f3bea5c4c",
+   "sha256": "08j5fl6rydr9nvffqgzwjm9zzbwfwzy11p6k9psxwl30j39b0z2z"
   },
   "stable": {
    "version": [
     0,
     8,
-    2
+    3
    ],
    "deps": [
     "lsp-mode",
     "nael"
    ],
-   "commit": "fbfb6757365cbde89d7ae0b56727315db15d31e4",
-   "sha256": "13pm7l895n8h7980l1prfcpcdl923dvkqvjf5gqz8kv95d5bb0fx"
+   "commit": "c1d349746731bbff6bf1887c51eb7a1f3bea5c4c",
+   "sha256": "08j5fl6rydr9nvffqgzwjm9zzbwfwzy11p6k9psxwl30j39b0z2z"
   }
  },
  {
@@ -86378,20 +86680,20 @@
   "repo": "bbatsov/neocaml",
   "unstable": {
    "version": [
-    20260224,
-    1902
+    20260319,
+    2010
    ],
-   "commit": "410db808ad69516fd4314ea7ec6779eb9b6c6894",
-   "sha256": "07g82vxln7z80f3if5lq4xkiik1v2llgzws86s3ljab78mpvalrv"
+   "commit": "1a4a388150ebfc90b2826d2fe5623703ed18472c",
+   "sha256": "0dr0cbs500zq5pnh9l65y4bgxp8jlvrnw7s87ll18ar46nsqfa2h"
   },
   "stable": {
    "version": [
     0,
-    2,
+    5,
     0
    ],
-   "commit": "4218ba706816659708e2f9cc56fa224dac090e19",
-   "sha256": "148r4cacdxji3gch10ir835i3212i54v6dv30h6r8hrp6g50rwq8"
+   "commit": "15fdd57bf7999de871cb707a72fe5b1a37979602",
+   "sha256": "1zr06gcc13mjyry2bcp6zzfcv60hvw5fsga6v2bzljqnm0r666xs"
   }
  },
  {
@@ -87597,26 +87899,26 @@
   "repo": "emacscollective/no-littering",
   "unstable": {
    "version": [
-    20260205,
-    1529
+    20260310,
+    2100
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ec8b6b76e6a8e53fa5e471949021dee68f3bc2e6",
-   "sha256": "0k5bwga4zja33xvqc7399bqizsx9npigdl00cgza4h40j371i4gv"
+   "commit": "24002d52785b5feb2313dfabc49d0006b8ba5ba0",
+   "sha256": "12kzc5y93hf8bg9bl7hymf91x3406vnrrxihh1x1fd47krh2n352"
   },
   "stable": {
    "version": [
     1,
     8,
-    4
+    5
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7d8fd72222b77ffaaaf8a32eedebb1f546d2441f",
-   "sha256": "1y30330vpqj1n5ylnmcl5kgp7c8r4mb80ilf9j2ip8x864shirpj"
+   "commit": "3b1d39d6b37f1f6f7dbda46712e40bc700ac79d2",
+   "sha256": "0yx70zcsfcimjn23svvbv3js3h4ingpxsxdkddqsj47ji4npys0n"
   }
  },
  {
@@ -87877,20 +88179,20 @@
   "repo": "hhamud/noir-ts-mode",
   "unstable": {
    "version": [
-    20240331,
-    137
+    20260318,
+    1735
    ],
-   "commit": "eb399cc69a3229f4141e193f98efead51d9b3cc8",
-   "sha256": "1nv2ccbsww7vkpxx0i5ds655ihkqxa1mvc6wq2lnla845j3mrpd8"
+   "commit": "64af37811e0ab91ab1bc333d0961e15b66356944",
+   "sha256": "0ji22grv56dwhn0p7h80yz06sn7ipdiv1p07f4ivw6f2s7cpqzkh"
   },
   "stable": {
    "version": [
     1,
     0,
-    0
+    1
    ],
-   "commit": "7da52cf95dc1f6fed5829ad4757da2e47f73bd72",
-   "sha256": "1hhhspkxpgr8sa12bvahq4i4dl3apjwar2ais6lkpplknqzr2ddw"
+   "commit": "64af37811e0ab91ab1bc333d0961e15b66356944",
+   "sha256": "0ji22grv56dwhn0p7h80yz06sn7ipdiv1p07f4ivw6f2s7cpqzkh"
   }
  },
  {
@@ -88093,11 +88395,11 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20260124,
-    2329
+    20260314,
+    2247
    ],
-   "commit": "ad789ba474581619be9f25838fa3d96d38a8d0c1",
-   "sha256": "083i587rjaasn3ffvpg38py2a41k8dgcqm3qyn77j40h30a35y3w"
+   "commit": "094744b3f6f5c6831b6555d1fe75709abf1d1279",
+   "sha256": "15j79zmdsa85ji84d9iglha511dlz56qll76177kiaxzbpgrdcmb"
   },
   "stable": {
    "version": [
@@ -88240,16 +88542,16 @@
   "repo": "tarsius/notmuch-transient",
   "unstable": {
    "version": [
-    20260101,
-    1843
+    20260306,
+    1530
    ],
    "deps": [
     "compat",
     "notmuch",
     "transient"
    ],
-   "commit": "a1e18fa9202248c3c6264147bd0e82cda0a03a53",
-   "sha256": "014j9nga950bil2q0iwbrkyr6gl90hwcjfmfg9jjlci6l8mbwk7c"
+   "commit": "3195a5523dbbce04751b23762845a73f0100172b",
+   "sha256": "1ivv45qik89nrv87hsv2yphh557w482wh20429y3cp3akj9kxa4c"
   },
   "stable": {
    "version": [
@@ -88632,20 +88934,20 @@
   "repo": "kickingvegas/numeri",
   "unstable": {
    "version": [
-    20250907,
-    2357
+    20260304,
+    2239
    ],
-   "commit": "625694f596d8f54be8ba8f2a8002287f4cd4f6de",
-   "sha256": "1z8m4v3s8dp9rfmkkmhlh9pz2sdhjfdgq09rp2bkkzw6802d9gsd"
+   "commit": "a6a7c0ab050e6bda191372792572096d3fe33134",
+   "sha256": "13i45nrvamzd6ng2zk0ajad5w6rc3pls1vjr92xhib1p04hvkxvn"
   },
   "stable": {
    "version": [
     1,
-    0,
+    1,
     0
    ],
-   "commit": "625694f596d8f54be8ba8f2a8002287f4cd4f6de",
-   "sha256": "1z8m4v3s8dp9rfmkkmhlh9pz2sdhjfdgq09rp2bkkzw6802d9gsd"
+   "commit": "a6a7c0ab050e6bda191372792572096d3fe33134",
+   "sha256": "13i45nrvamzd6ng2zk0ajad5w6rc3pls1vjr92xhib1p04hvkxvn"
   }
  },
  {
@@ -88820,11 +89122,11 @@
   "repo": "Anoncheg1/emacs-oai",
   "unstable": {
    "version": [
-    20260224,
-    39
+    20260313,
+    1633
    ],
-   "commit": "ef1a4ee5b7737734482bb2c6d3a9800d89a6fbcb",
-   "sha256": "1sbiipikac2ganbh4h0hcd46baxypb80wrkw3f7k964aql4q14hp"
+   "commit": "6aecd99588cf069fe024c7dd23d594c6fcdeabe6",
+   "sha256": "0dawi28rxd3pqa5z3n85i7wjd08x8a78yis4z5w77khj1wj9919l"
   },
   "stable": {
    "version": [
@@ -90701,11 +91003,11 @@
   "repo": "gynamics/oboe.el",
   "unstable": {
    "version": [
-    20260217,
-    604
+    20260311,
+    1431
    ],
-   "commit": "7829d308063b512531a32ac3dda9c31ef6eb68d2",
-   "sha256": "0ml3brzgpihvydhg344xp4ca5v1fih3cw40qzpdi7vvrnvnkdny3"
+   "commit": "8205f2c6ea747179382423ec5317b70126faaeb2",
+   "sha256": "0fbh6511s07b4rbx53h7yhfjp8hy57wpgq0ws872ic1r6wf5p1kp"
   }
  },
  {
@@ -90773,20 +91075,20 @@
   "repo": "tarides/ocaml-eglot",
   "unstable": {
    "version": [
-    20260126,
-    1618
+    20260317,
+    617
    ],
-   "commit": "67d74e1d110e573926baae8e0b6878f645d87961",
-   "sha256": "06hll9dp8fziqqrzc44dcp5af6p92q7yxpnfwbdcf3gwkzpv8laq"
+   "commit": "24b314f03cb170cd9fb709324ec3bfa6e5968f14",
+   "sha256": "1iiqwakiq1rfljab46sxfdzgy04d8m956z53g57yb3716ygp3rfw"
   },
   "stable": {
    "version": [
     1,
-    2,
+    3,
     0
    ],
-   "commit": "7ce2c083987d14cdefec5c05c5361e2a01607865",
-   "sha256": "0jlfvcgix7awlv31xwbmacz3a3rzz4lnk5vky1gj9yqw9pp5llr7"
+   "commit": "69d4951ee449fc8981134258cada85dd59412855",
+   "sha256": "1yfwdfl0kbbdfwy4scxfzgric141sx1dncxm75ya85cc28k96cda"
   }
  },
  {
@@ -90812,20 +91114,20 @@
   "repo": "ocaml-ppx/ocamlformat",
   "unstable": {
    "version": [
-    20251024,
-    1250
+    20260317,
+    1629
    ],
-   "commit": "809492a6044557239ed1e1c2f78eec602f068ea4",
-   "sha256": "0a1mk6gf6bgbnrkikpcgyk3l1vvrv1zaczzhg3l447nbrgy9vl06"
+   "commit": "195e470387ecdcfb0f9ce309b0d8d17807bde25d",
+   "sha256": "107pprrxyvxv23pp0753k82qydhjz5jwir209mgs3r93vhn0fd7v"
   },
   "stable": {
    "version": [
     0,
-    28,
-    1
+    29,
+    0
    ],
-   "commit": "809492a6044557239ed1e1c2f78eec602f068ea4",
-   "sha256": "0a1mk6gf6bgbnrkikpcgyk3l1vvrv1zaczzhg3l447nbrgy9vl06"
+   "commit": "195e470387ecdcfb0f9ce309b0d8d17807bde25d",
+   "sha256": "107pprrxyvxv23pp0753k82qydhjz5jwir209mgs3r93vhn0fd7v"
   }
  },
  {
@@ -91242,11 +91544,11 @@
   "repo": "captainflasmr/ollama-buddy",
   "unstable": {
    "version": [
-    20260224,
-    1546
+    20260319,
+    1910
    ],
-   "commit": "13ddf8ae8905e4c02a087f10806a9adf191d21e4",
-   "sha256": "00206dbyxqy1s0z0jrg3vbgcjbrmk3gqwnvg0smgj5jhafk2bxv1"
+   "commit": "cc9fc377ef81e4f0120d8917ef503170149caf6c",
+   "sha256": "1kycdbfp80gmdvf235ciqf9z1b4zp0c8xs7ib2kjiqyhcyr3vsv2"
   },
   "stable": {
    "version": [
@@ -92552,21 +92854,21 @@
   "repo": "will-abb/org-aws-iam-role",
   "unstable": {
    "version": [
-    20260207,
-    1643
+    20260308,
+    1750
    ],
    "deps": [
     "async",
     "promise"
    ],
-   "commit": "4c6cdde1efd1f33a4e2434db7af7617ce590e90c",
-   "sha256": "16d92ckk4dk4dgpj0wcw79wnls4r8mfkx2j6pipphp8qr8fi8xmd"
+   "commit": "0175d5ac66f43f8d32db64a04421fddf57e10af7",
+   "sha256": "0p1lcchdnmkk9xa2rl1l6dz6nwsb71xq2lbk4ivblmlyqckc1l5n"
   },
   "stable": {
    "version": [
     1,
     6,
-    5
+    6
    ],
    "deps": [
     "async",
@@ -92929,14 +93231,11 @@
   "repo": "drghirlanda/org-change",
   "unstable": {
    "version": [
-    20240318,
-    2003
-   ],
-   "deps": [
-    "org"
+    20260227,
+    224
    ],
-   "commit": "e944bb4a0943cdd06abd9032e6e6cbd34424ea42",
-   "sha256": "0gpdrli91rmjvngvddmivq41by60jiha7xmxidsr0lq961q1nrvi"
+   "commit": "1da8d9384c42f559d41d6564e90c03c28b777387",
+   "sha256": "17h0rv7gdv3lhfw2cp8d6hqcqwh7lk5dbk1141sk55vxnh45f7l7"
   }
  },
  {
@@ -93603,11 +93902,11 @@
   "repo": "guanyilun/org-elp",
   "unstable": {
    "version": [
-    20210329,
-    1535
+    20260308,
+    1628
    ],
-   "commit": "36b5ab2ed3fa3b5917f058e3acf8dff2df69efae",
-   "sha256": "00qbabnac6i994ilrq1b7li1211ikc0frm5ilfafmh9v0y9k2spa"
+   "commit": "4a80371945c529a8765552cb589720518d2e3c3b",
+   "sha256": "075cydlbx5a2p9fnyvdcjm4w9cbzwqx26bkdc0n6pf0ng92zhycc"
   },
   "stable": {
    "version": [
@@ -93661,6 +93960,36 @@
    "sha256": "1fckdl9dz13rfl69cq87i5ksw51j6n84fpvbj3qvi3iwfhgbs83j"
   }
  },
+ {
+  "ename": "org-eval",
+  "commit": "1d6fc540301e2917bdab89af1ed37d6bf10acfd4",
+  "sha256": "06xpajkmn9x9r3sazfznzk5fci7h4f5wbqs9ns0i3xsj0hbij237",
+  "fetcher": "github",
+  "repo": "skx/org-eval",
+  "unstable": {
+   "version": [
+    20260316,
+    820
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "013ecc4a6aca3527e1bd0faa44ea88ad4c02ecf1",
+   "sha256": "14x7rqf4iaxi7wivmv3x752pd0ffc7gv4wsfsf7z4c4x1aavbrvl"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    5
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "013ecc4a6aca3527e1bd0faa44ea88ad4c02ecf1",
+   "sha256": "14x7rqf4iaxi7wivmv3x752pd0ffc7gv4wsfsf7z4c4x1aavbrvl"
+  }
+ },
  {
   "ename": "org-evil",
   "commit": "17a4772d409aa5dbda5fb84d86c237fd2653c70b",
@@ -93911,8 +94240,8 @@
   "repo": "Trevoke/org-gtd.el",
   "unstable": {
    "version": [
-    20260222,
-    2
+    20260303,
+    1359
    ],
    "deps": [
     "compat",
@@ -93922,14 +94251,14 @@
     "org-edna",
     "transient"
    ],
-   "commit": "79ee241426a4266814743f0bcfe934fcb496b1fa",
-   "sha256": "1586v4jmpxdgpny0fz167vy01mnpav41qdkbgjla3fdvzqmbp853"
+   "commit": "1b93028024f587b3da133b4bcae473f92bb60bb6",
+   "sha256": "0y4rjjxbwgczv3g2mpakx36hp5zbvwkmh9s4594r2vi5mlfllmh5"
   },
   "stable": {
    "version": [
     4,
     6,
-    0
+    1
    ],
    "deps": [
     "compat",
@@ -93939,8 +94268,8 @@
     "org-edna",
     "transient"
    ],
-   "commit": "79ee241426a4266814743f0bcfe934fcb496b1fa",
-   "sha256": "1586v4jmpxdgpny0fz167vy01mnpav41qdkbgjla3fdvzqmbp853"
+   "commit": "1b93028024f587b3da133b4bcae473f92bb60bb6",
+   "sha256": "0y4rjjxbwgczv3g2mpakx36hp5zbvwkmh9s4594r2vi5mlfllmh5"
   }
  },
  {
@@ -94527,15 +94856,15 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20260218,
-    1347
+    20260303,
+    1255
    ],
    "deps": [
     "nerd-icons",
     "qrencode"
    ],
-   "commit": "68183f5f8ca66ac0c5636132a4ed72807daa6f95",
-   "sha256": "0c1ij0j9147rxsjj3zv4lgfvy2v2b7sr5mp3p90s413nvikln72p"
+   "commit": "e6351a77366c58f4dd6022eda5fe89aa68bccd74",
+   "sha256": "0d30q8hfprxcz4bd4vjv264a1iavs82ilfq9m7wg1kvq3qyqphgq"
   },
   "stable": {
    "version": [
@@ -94620,11 +94949,11 @@
   "repo": "Anoncheg1/emacs-org-links",
   "unstable": {
    "version": [
-    20260220,
-    2318
+    20260318,
+    1645
    ],
-   "commit": "8f9b49d66244c0ef423389a9a0440c9888ebc5fa",
-   "sha256": "1b9spgz5b1lc4bcnzm9dj5g6b8cvffdpdgq6wdqm2f63nfsa7db2"
+   "commit": "fa60c3a7a272ad4227337827f17c13d3cf970b33",
+   "sha256": "1wrw9y7ch461gw8zqwxsc546bx1madagmammmnbz9xdmqg5m3x1l"
   },
   "stable": {
    "version": [
@@ -94748,29 +95077,30 @@
   "repo": "meedstrom/org-mem",
   "unstable": {
    "version": [
-    20260224,
-    1229
+    20260317,
+    1525
    ],
    "deps": [
     "el-job",
     "llama",
     "truename-cache"
    ],
-   "commit": "ebecc2378422c6bec2fe82d3ba5194de303263a6",
-   "sha256": "1z8p5mnsm9prkgj4n8rq5rj61aaz1h9rl6dyqhhrq6yq0kf6h6qn"
+   "commit": "7f85d407804b7f7ca56de23fef3d5599815ba104",
+   "sha256": "0cvyx5s2yk09kz6xsi39rbp9w6qlvmqd1h4fm1xp1hggpqcgjs6g"
   },
   "stable": {
    "version": [
     0,
-    31,
-    2
+    34,
+    1
    ],
    "deps": [
     "el-job",
-    "llama"
+    "llama",
+    "truename-cache"
    ],
-   "commit": "51a834dd6bbf69d8f4e2b479e16e9d9fbfcd3e05",
-   "sha256": "07ny0v6qp6p2lncfnkm6k6s3f4bv9yrf23m99kk8bw6pzihq8awx"
+   "commit": "04abbc49d936dc632672d95851b0b1f2af4c2e3f",
+   "sha256": "1gpx6saj433kc2ibfvdxl0cws96z6b7bspq4y17dgnzg73kfsjpa"
   }
  },
  {
@@ -94876,27 +95206,27 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20260125,
-    1438
+    20260309,
+    1546
    ],
    "deps": [
     "compat",
     "org"
    ],
-   "commit": "b4b5b1c864f1fdf240d1bbd7093529f5a75e8a06",
-   "sha256": "1ky4hwivfvna30kpj01mqzp30hmdh7znmv5jm9mpgjzibv12ilpg"
+   "commit": "f514a2570da0f7a8ff0d72641458dbcf96ccf702",
+   "sha256": "16i1nwdilhpjlphpbwi8vjfwfb721gm0mm37hjx570wx4sskvg30"
   },
   "stable": {
    "version": [
     1,
-    12
+    13
    ],
    "deps": [
     "compat",
     "org"
    ],
-   "commit": "9bbc44cc7e085dea24e96f0cc0332ed7fcf349ca",
-   "sha256": "01p5k85hj677x2vk7j7a88gchp51ybiaj6iqmdhxivmcw3lb6ibi"
+   "commit": "f514a2570da0f7a8ff0d72641458dbcf96ccf702",
+   "sha256": "16i1nwdilhpjlphpbwi8vjfwfb721gm0mm37hjx570wx4sskvg30"
   }
  },
  {
@@ -95112,30 +95442,32 @@
   "repo": "meedstrom/org-node",
   "unstable": {
    "version": [
-    20260223,
-    2314
+    20260309,
+    1528
    ],
    "deps": [
+    "cond-let",
     "llama",
     "magit-section",
     "org-mem"
    ],
-   "commit": "4b1e1899bfd20b8d2bde294b7d3008367d435be0",
-   "sha256": "0q1h4ph2viblr35abkf45f9036n4acdh9wwmzdw9299ahdmy9qrf"
+   "commit": "10ea878528a24ae9bf6903da198f347d093f2b11",
+   "sha256": "1svfniagrb3xak2bnjvz7avdc6dznrssj19kln7fh0q180vibbdq"
   },
   "stable": {
    "version": [
     3,
-    16,
-    0
+    18,
+    3
    ],
    "deps": [
+    "cond-let",
     "llama",
     "magit-section",
     "org-mem"
    ],
-   "commit": "d2dd24fc7264a5f621a4ed55fc4c6450714202df",
-   "sha256": "0nc492plrd0l6qs2a9594gygvyzx7jr96p8ppzy6wy0sl1ys9s45"
+   "commit": "f5b85fb54dfb3c0a4ade14c6dd0dcba475bffca7",
+   "sha256": "02bjbfgy07c24xvb44rsc6zkfbizakfakjfjjjqh8xr5cgrb078i"
   }
  },
  {
@@ -95392,6 +95724,36 @@
    "sha256": "1skyb7ph9i309bx13nwbc065k8r260qhqd67nh4anqd4nyb2xklp"
   }
  },
+ {
+  "ename": "org-people",
+  "commit": "27e1c9d6d951df02a4ea6ee813500f510c4ea5a2",
+  "sha256": "1mrdwfrw18jr1aj0nsj98zsq7l7rc45fs1332pl08n6ckc4mmmi6",
+  "fetcher": "github",
+  "repo": "skx/org-people",
+  "unstable": {
+   "version": [
+    20260319,
+    849
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "b14ce622b9c865e1641b5de2b2575222dd70c0b6",
+   "sha256": "0xj49jsrxkj2zcl78m20v8v3ww6vm0wrka1bvcir2nhkh9y4hyzn"
+  },
+  "stable": {
+   "version": [
+    2,
+    9,
+    0
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "b14ce622b9c865e1641b5de2b2575222dd70c0b6",
+   "sha256": "0xj49jsrxkj2zcl78m20v8v3ww6vm0wrka1bvcir2nhkh9y4hyzn"
+  }
+ },
  {
   "ename": "org-picklink",
   "commit": "c6c44a3e5a1c5e4acdf76c4d6f2f4b695aa6938e",
@@ -95529,16 +95891,16 @@
   "repo": "colonelpanic8/org-project-capture",
   "unstable": {
    "version": [
-    20260118,
-    807
+    20260313,
+    1738
    ],
    "deps": [
     "dash",
     "org-category-capture",
     "s"
    ],
-   "commit": "4303dd869b0d638bd09014702803cde50f4e7fed",
-   "sha256": "10vxb0d6b31dmd7xqhr15syzlvzify6qmbz25ca6pp8rjkdkrxjv"
+   "commit": "6a95fb90bcdb7fcdeba9d9421d7c511cea95ef70",
+   "sha256": "11xs7i1zzxs43vq08vyxbp296dii7a468d8d655binqisi9vd92b"
   },
   "stable": {
    "version": [
@@ -95563,8 +95925,8 @@
   "repo": "colonelpanic8/org-project-capture",
   "unstable": {
    "version": [
-    20260118,
-    807
+    20260313,
+    1738
    ],
    "deps": [
     "dash",
@@ -95572,8 +95934,8 @@
     "org-project-capture",
     "projectile"
    ],
-   "commit": "4303dd869b0d638bd09014702803cde50f4e7fed",
-   "sha256": "10vxb0d6b31dmd7xqhr15syzlvzify6qmbz25ca6pp8rjkdkrxjv"
+   "commit": "6a95fb90bcdb7fcdeba9d9421d7c511cea95ef70",
+   "sha256": "11xs7i1zzxs43vq08vyxbp296dii7a468d8d655binqisi9vd92b"
   },
   "stable": {
    "version": [
@@ -95599,15 +95961,16 @@
   "repo": "colonelpanic8/org-project-capture",
   "unstable": {
    "version": [
-    20260118,
-    807
+    20260313,
+    1738
    ],
    "deps": [
     "helm",
+    "helm-org",
     "org-projectile"
    ],
-   "commit": "4303dd869b0d638bd09014702803cde50f4e7fed",
-   "sha256": "10vxb0d6b31dmd7xqhr15syzlvzify6qmbz25ca6pp8rjkdkrxjv"
+   "commit": "6a95fb90bcdb7fcdeba9d9421d7c511cea95ef70",
+   "sha256": "11xs7i1zzxs43vq08vyxbp296dii7a468d8d655binqisi9vd92b"
   },
   "stable": {
    "version": [
@@ -96036,20 +96399,20 @@
   "repo": "TomoeMami/org-repeat-by-cron.el",
   "unstable": {
    "version": [
-    20260225,
-    212
+    20260303,
+    726
    ],
-   "commit": "cc5aabc3c8667836d0bf05d351e0a21bee677f4e",
-   "sha256": "1b1jrkg19kfinjqh2jnl6n7qa48hyp3fvsnjr60v1g41rlfcshmz"
+   "commit": "9a382e817dc63d5f8a6c74bd9d9233a14f1f3c96",
+   "sha256": "188ax1qyjgaz5qj5w1g67hnn7xg9m55j6ymqhd1gks52z0g67cyf"
   },
   "stable": {
    "version": [
     1,
     1,
-    1
+    6
    ],
-   "commit": "cc5aabc3c8667836d0bf05d351e0a21bee677f4e",
-   "sha256": "1b1jrkg19kfinjqh2jnl6n7qa48hyp3fvsnjr60v1g41rlfcshmz"
+   "commit": "9a382e817dc63d5f8a6c74bd9d9233a14f1f3c96",
+   "sha256": "188ax1qyjgaz5qj5w1g67hnn7xg9m55j6ymqhd1gks52z0g67cyf"
   }
  },
  {
@@ -96223,15 +96586,15 @@
   "repo": "yad-tahir/org-roam-latte",
   "unstable": {
    "version": [
-    20260213,
-    555
+    20260315,
+    900
    ],
    "deps": [
     "inflections",
     "org-roam"
    ],
-   "commit": "28df5361d8b90b1ee739a11c6c1accdcb58cb08d",
-   "sha256": "18g8whpi4327ccm3zxxx0fb0kdbvcrv445fdxm9fbhz701qz0dzr"
+   "commit": "6cc41b3e20f8ec7762241774e7235f0e75fc2b7c",
+   "sha256": "00p1ywk5fq8h77p69sbh4jmhy4f2kgd2x8shj7prz8hjfpg4qrhj"
   },
   "stable": {
    "version": [
@@ -96254,8 +96617,8 @@
   "repo": "ahmed-shariff/org-roam-ql",
   "unstable": {
    "version": [
-    20251217,
-    2009
+    20260320,
+    0
    ],
    "deps": [
     "dash",
@@ -96264,8 +96627,8 @@
     "s",
     "transient"
    ],
-   "commit": "420ce9b5a28c8e9c9583cb88142e83d905e06c96",
-   "sha256": "0wiabpv2yly08inwabkd52dvd2ag9nvdk5ifxrdp7kqqw4nramz2"
+   "commit": "a1ce63cabf6a9352098750fcbc4a719f676717be",
+   "sha256": "022dwbi8vc04ylrmh3nqs55smgkpkf3dz77bzpam3hx4zibjqzgw"
   },
   "stable": {
    "version": [
@@ -97853,14 +98216,14 @@
   "repo": "colonelpanic8/org-window-habit",
   "unstable": {
    "version": [
-    20260204,
-    1025
+    20260309,
+    29
    ],
    "deps": [
     "dash"
    ],
-   "commit": "4d23ef0994770b7d233e11dca9bbf1b1a5479c45",
-   "sha256": "19rfrkwxmj7iy9yh4l64kxg37242pw8nl9218lldxra9rxp02g3z"
+   "commit": "6d6ccdc7528c4eaf820bfceac8c4de7c7eaa07bd",
+   "sha256": "1fv72yxgqp5rgpr2qfx09v30k5kimfvsx2i41hngcvnhp2xxplyc"
   },
   "stable": {
    "version": [
@@ -98235,8 +98598,8 @@
   "repo": "magit/orgit",
   "unstable": {
    "version": [
-    20260201,
-    1458
+    20260301,
+    1255
    ],
    "deps": [
     "compat",
@@ -98244,14 +98607,14 @@
     "magit",
     "org"
    ],
-   "commit": "39cb93b283c1b4ac05025eb17a43ccc623e44686",
-   "sha256": "1sa710pqd4mzhw9mf8jbrkcj8qyx9sv67ky01ixynim412zgizps"
+   "commit": "4fb91faff3bf32dac5f6f932654c280cd1f190f7",
+   "sha256": "1qa07q41383f79iv4r5ykxrb1fs2drk6h3qxkb3z7ymhjfbcifli"
   },
   "stable": {
    "version": [
     2,
     1,
-    1
+    2
    ],
    "deps": [
     "compat",
@@ -98259,8 +98622,8 @@
     "magit",
     "org"
    ],
-   "commit": "24c8fe48c477d561c2ce1720223f8c5aec664f4e",
-   "sha256": "0p1k171nmzscnzfrlc3paq94gbx46f52fx7djkr88xv7cgd5qgw4"
+   "commit": "4fb91faff3bf32dac5f6f932654c280cd1f190f7",
+   "sha256": "1qa07q41383f79iv4r5ykxrb1fs2drk6h3qxkb3z7ymhjfbcifli"
   }
  },
  {
@@ -98516,11 +98879,11 @@
   "repo": "tbanel/orgaggregate",
   "unstable": {
    "version": [
-    20260220,
-    1007
+    20260312,
+    1015
    ],
-   "commit": "32d78921e9068d607eda97143dd0eb9208a3c4e4",
-   "sha256": "0ibjm9j818aqhdvn18625wqgvkl9ivh2s6rc5plv94hhy2y9p257"
+   "commit": "8e6849888d2a35979dbd4295bf7478ae8057a6a1",
+   "sha256": "0mzaagfzsgj9wzg8pj7kg0jgkpgrhqj36v2gdfl3cvlz4yshvpjv"
   }
  },
  {
@@ -98561,11 +98924,11 @@
   "repo": "tbanel/orgtbljoin",
   "unstable": {
    "version": [
-    20260217,
-    1139
+    20260319,
+    917
    ],
-   "commit": "bd9edf54bdd55d1d33b8c6fb51a7f23a78c09355",
-   "sha256": "1clvbp9pb0qfwy3hibsx2a83r3zmhiw7m47cdylnwv61wz640rj9"
+   "commit": "009bf5cb5d93555cb662b0869f5e27482fbf8f8b",
+   "sha256": "0zr7sa2pwd5s7fnx4b46dlvf924rjrjraicjj7zcdp7hrxixzgzv"
   }
  },
  {
@@ -99071,11 +99434,11 @@
   "repo": "jamescherti/outline-indent.el",
   "unstable": {
    "version": [
-    20260219,
-    1358
+    20260314,
+    1908
    ],
-   "commit": "91d6d1c7a15f1c1a9575870ef2f564ad3f053589",
-   "sha256": "0ciijpza9jfwwr9li46babbm9d69zm34y0dks2ka55yw7j4n9n5v"
+   "commit": "812bc835cb45785e1d0f3bc88157bc4af11f55a8",
+   "sha256": "1arfvfh8nk8957qmhd9cs5prh9pf15iqxq92n96iii84r1pa1v60"
   },
   "stable": {
    "version": [
@@ -99901,15 +100264,15 @@
   "repo": "tomalexander/orgmode-mediawiki",
   "unstable": {
    "version": [
-    20230425,
-    115
+    20260303,
+    2050
    ],
    "deps": [
     "cl-lib",
     "s"
    ],
-   "commit": "fa4954c12ab339ac8adf2830141390e71ee13067",
-   "sha256": "199q2vjmlzqshhby28yw8qm6zmc79126nrl3sl25yffm7vl0f36m"
+   "commit": "af145cea598105967c72b730c6eb01175c2b1fef",
+   "sha256": "189lzhrbg3qv3lyx801cwqqa82drwilm99nm651lyjw0x543zw0m"
   }
  },
  {
@@ -100661,14 +101024,14 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20260216,
-    2011
+    20260301,
+    1635
    ],
    "deps": [
     "compat"
    ],
-   "commit": "9da4218d5b260e0d5e9dad1c0b4fcea3bbb13cde",
-   "sha256": "0fmpy9292cch8pwsr4n05cxn2cslii0m9fcnlyrs3kk19ydkycdw"
+   "commit": "de5b4dada04d85c4df7a424e23a9e637669e4e1e",
+   "sha256": "09m87nd7w327scvjcyv07qgpdz3bqb5cjwlnp6v3q572l2zy2j6p"
   },
   "stable": {
    "version": [
@@ -101674,20 +102037,20 @@
   "repo": "rnadler/password-menu",
   "unstable": {
    "version": [
-    20250608,
-    2335
+    20260307,
+    1603
    ],
-   "commit": "071f4b2fc596946f5284689da15263f8bd33957a",
-   "sha256": "0b2p2ll4bmci553g2dccaawph0v4r097ck3yb5ghja6vqd4ljc4r"
+   "commit": "722469f033e01ea7ebe8abb456375c335576b812",
+   "sha256": "1q492xaif292fma15lz7jjkfvl7navfbgnx8iv24cq4yi8nha0v8"
   },
   "stable": {
    "version": [
     0,
-    1,
-    1
+    2,
+    0
    ],
-   "commit": "071f4b2fc596946f5284689da15263f8bd33957a",
-   "sha256": "0b2p2ll4bmci553g2dccaawph0v4r097ck3yb5ghja6vqd4ljc4r"
+   "commit": "722469f033e01ea7ebe8abb456375c335576b812",
+   "sha256": "1q492xaif292fma15lz7jjkfvl7navfbgnx8iv24cq4yi8nha0v8"
   }
  },
  {
@@ -101993,20 +102356,20 @@
   "repo": "jamescherti/pathaction.el",
   "unstable": {
    "version": [
-    20260215,
-    2013
+    20260318,
+    1159
    ],
-   "commit": "8a7c00b050e5f847f126c58889c5114336f5b744",
-   "sha256": "0kid65lzg9z45j8bpdgz171g3bp4dplfa73aiwn742hvz6dx71b5"
+   "commit": "9bc480c454ce615e48c7e83235bcb75b93eeac59",
+   "sha256": "1l3q34dm1yd8q5wlll5szywr7mxwzkfnj3rffrkjlsl9svalqypm"
   },
   "stable": {
    "version": [
     1,
     0,
-    0
+    1
    ],
-   "commit": "97d22e6ba7f7b90ab30411c43ce61696cb1ce7bd",
-   "sha256": "06n0avdm8xqfz2gr4yhqikrr707lxz418sij3hlv50vxvb5qb7vp"
+   "commit": "5082e3492a7f760cda3c2764f4b9a38b18bd44f3",
+   "sha256": "09ckg9l854kk203x08lacdmvhx70gngrv7z6x90lamc5qbc87ddc"
   }
  },
  {
@@ -103731,28 +104094,30 @@
   "repo": "dnouri/pi-coding-agent",
   "unstable": {
    "version": [
-    20260224,
-    1042
+    20260318,
+    2333
    ],
    "deps": [
-    "markdown-mode",
+    "markdown-table-wrap",
+    "md-ts-mode",
     "transient"
    ],
-   "commit": "46677cad30c3daf15e75ecf53a6206ff726ceb14",
-   "sha256": "0fq8g9sqsf5kmyzw4w1jnmmpxa81b62jbpkzzkc1296ai75nl173"
+   "commit": "ee17ad8a1a757912238092771c96d59a9663000b",
+   "sha256": "1892s2iqbpd2xx5sa9ykk512xc753n8vsjw7dqzdvml6nxpg0fv1"
   },
   "stable": {
    "version": [
+    2,
     1,
-    3,
-    5
+    0
    ],
    "deps": [
-    "markdown-mode",
+    "markdown-table-wrap",
+    "md-ts-mode",
     "transient"
    ],
-   "commit": "e6d43f2d936a1fd860ce9439e19b1e07e668c37d",
-   "sha256": "1v0yj95x7yl98qssdsabfqjr338k3xkilhhx7zwgjjqlq0npkp6w"
+   "commit": "f1a37010db89473b6edd81993beb4c1d5dfa300a",
+   "sha256": "1lj86d5s57g9916fc14xvsp6pladk023mzvwccrkypknyrqjlzvk"
   }
  },
  {
@@ -105521,11 +105886,11 @@
   "repo": "polymode/polymode",
   "unstable": {
    "version": [
-    20251217,
-    1327
+    20260302,
+    1043
    ],
-   "commit": "a48648fe2b2e7ca7675ae88ddc2d197c25914eb9",
-   "sha256": "0giv0s0vj2yx49mrkfyg06v9xsl8fnvmvmgn7ghk7dxcnpdqq5wf"
+   "commit": "4604f55cc020c75562526fb76b723e5e242c97c0",
+   "sha256": "1g36ss0ms12ah84dxdbdw0kim6wymrf2hmpsvd7lnszc19ip6zf9"
   },
   "stable": {
    "version": [
@@ -105758,11 +106123,11 @@
   "repo": "karthink/popper",
   "unstable": {
    "version": [
-    20250323,
-    2147
+    20260302,
+    22
    ],
-   "commit": "49f4904480cf4ca5c6db83fcfa9e6ea8d4567d96",
-   "sha256": "0ylgqail51zzml8b8qc2wirpkvwj8317qp67y68rlz4kzi3zjxj2"
+   "commit": "d83b894ee7a9daf7c8e9b864c23d08f1b23d78f6",
+   "sha256": "14xhxpc1dpxq1cgqgyk5x45g308fgbjnkwqbnvyaxkzpidy0xjpz"
   },
   "stable": {
    "version": [
@@ -106061,11 +106426,11 @@
   "repo": "tumashu/posframe",
   "unstable": {
    "version": [
-    20260225,
-    112
+    20260302,
+    251
    ],
-   "commit": "41cc4def6190f100ba50dca51457c38f4f90dfb1",
-   "sha256": "1hk7ma2hs0l0d9ax7skg75g1syv3lpfj37y8kq5yh1i9bfl3p546"
+   "commit": "3a80911b2f45ce6926196930bb7d5cc662c7b3c8",
+   "sha256": "1rq90mrxvkyavz6qyv2dfg9spk1yskwaqiixq8diximmc67xqm4h"
   },
   "stable": {
    "version": [
@@ -107386,14 +107751,14 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20260216,
-    652
+    20260310,
+    858
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f12fdae30a36e3614fa6944969bf37dec9998301",
-   "sha256": "17k271gbq64a9dbi1akp4frrccx7jqcq22xb34fddl28dhrpk49y"
+   "commit": "f8be23b266aec7108fb4b80410623cd50ba8ded9",
+   "sha256": "1gg9mv6sz705x2lgwx4qz13wj20lcc6pv813k2h9ixdk4rxl1il4"
   },
   "stable": {
    "version": [
@@ -108032,11 +108397,11 @@
   },
   "stable": {
    "version": [
-    33,
-    5
+    34,
+    1
    ],
-   "commit": "b6f9284da830b69be787732ffdaa35049d20a088",
-   "sha256": "0wgp1indksx8fp18gg65kmvjb3nk1qz2v7wgr8cykal0jhqk0zvf"
+   "commit": "4b0c3aacf0657fbf38253b38918d3358dd4319ec",
+   "sha256": "07in860f2msc05ywh3di7d1fr6mszr2jxjh6lgm7m0kdqckib8ix"
   }
  },
  {
@@ -108386,11 +108751,11 @@
   "repo": "countvajhula/pubsub",
   "unstable": {
    "version": [
-    20250905,
-    719
+    20260228,
+    646
    ],
-   "commit": "84b57d3a3d166b73dfe79acf254fab2938f473f4",
-   "sha256": "0ys6lnrdl6kyqnzhvip1rw39hk998lkm9vwcv3987v818l256yhq"
+   "commit": "e88732cf6239a2d94fef59b2e32190bf389a576f",
+   "sha256": "0q9pvxbh9gwggzmzyy2qbak251s972rrmkgl7q57z5hjkc4papbc"
   },
   "stable": {
    "version": [
@@ -108556,11 +108921,11 @@
   "repo": "AmaiKinono/puni",
   "unstable": {
    "version": [
-    20241007,
-    1609
+    20260305,
+    1923
    ],
-   "commit": "f430f5b0a14c608176e3376058eb380ab0824621",
-   "sha256": "0kvxll2yx4lh5x04cigdizncp2kbva1iidz9fjnbi8qqfm6pq5qq"
+   "commit": "fe132f803868f325cf6f162139e327b76df9e4c1",
+   "sha256": "0ffjpb0ilhcng1wwmnl1lx7h8v1z0bgsq6wb7x4x2rwsrvqjv9hm"
   }
  },
  {
@@ -109810,16 +110175,16 @@
   "repo": "wavexx/python-x.el",
   "unstable": {
    "version": [
-    20251219,
-    1134
+    20260309,
+    1727
    ],
    "deps": [
     "compat",
     "folding",
     "python"
    ],
-   "commit": "27aefe146c9d4ca1088843053367fbab4f61f418",
-   "sha256": "1lji3j9f52xkj2bczb1pp6gkpbw41chz058zmrb6ipckmpij6n6r"
+   "commit": "c7c1986753f112e3bf0e8f25bf74de1f422a5121",
+   "sha256": "0q9wg3brprlkkf512i8cbqpqd5bavj2cqyb3j4xgdab2amrc6w4v"
   },
   "stable": {
    "version": [
@@ -109930,11 +110295,11 @@
   "repo": "psaris/q-mode",
   "unstable": {
    "version": [
-    20260216,
-    1450
+    20260319,
+    248
    ],
-   "commit": "766e7b58b666de13cd0dced7828c762be92f08cc",
-   "sha256": "1ijmw1dkpsq1i26wifz7yw7bykw0v3byb59wvnmqqi58z5j4lnyf"
+   "commit": "d83124b15200c297a9c34e01994bfd157372264e",
+   "sha256": "1m1ji72m5354s8cmzca5wzvcqvnvaz0v38g37q32cjag1fd3bsd1"
   }
  },
  {
@@ -110542,14 +110907,14 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20260117,
-    1713
+    20260303,
+    1556
    ],
    "deps": [
     "compat"
    ],
-   "commit": "71f27c643dadf70847e447e773760df6df48fe5a",
-   "sha256": "1a2h6hmylh1hih7ndn4avp9x462vgc45pf7w325kd7kkz8m6sy39"
+   "commit": "24cb8e977a05d188756284e46ff7cece2d899f75",
+   "sha256": "00zvqsaav2hr1hllvv7nxbnb4yzkz64val46qp5rb4mf217rlqnz"
   }
  },
  {
@@ -111348,16 +111713,16 @@
   "repo": "realgud/realgud",
   "unstable": {
    "version": [
-    20260128,
-    841
+    20260304,
+    254
    ],
    "deps": [
     "load-relative",
     "loc-changes",
     "test-simple"
    ],
-   "commit": "fe1d6eab69375c704c6861125fa1f4d0d758a5e8",
-   "sha256": "1h86qyfc9d4ch7h1znxbz49kwppgvwwgkhcgh4m24nidwh8hs03z"
+   "commit": "6a3c23764353a5f94a35f212a482b12346ea03d4",
+   "sha256": "08prfarigbbinjp8fgszrky79ss5npf535lqkggqvmb6qb420b2z"
   },
   "stable": {
    "version": [
@@ -112471,11 +112836,11 @@
   "repo": "ideasman42/emacs-repeat-fu",
   "unstable": {
    "version": [
-    20260108,
-    1320
+    20260316,
+    936
    ],
-   "commit": "a08e8774e757202dc1aa453892c88e961b8240d9",
-   "sha256": "1vc6xbihi4rqfiivvl79j2lijkdbvk6b2717byllzyngbrip5i50"
+   "commit": "ffd6b69933e362a29967ed2967f12d474e39f887",
+   "sha256": "15m82baaksj25j4ink3nyqzwmxlk7rsjq8qvsj4v5267vr9qm0fn"
   }
  },
  {
@@ -112740,20 +113105,20 @@
   "repo": "BHFock/repo-grep",
   "unstable": {
    "version": [
-    20260219,
-    1754
+    20260318,
+    2120
    ],
-   "commit": "786259b805bd0617f1e718c1da79a5ef2da5a2ec",
-   "sha256": "1fm9ngjz2pv0218qfxgnnf82m1j9vfkhg98dkrg2jlqlwm4bbxb7"
+   "commit": "a2908fda33afd2b72dea645702568aa9f013b731",
+   "sha256": "1p7mz0mbkz9l3xmlf4hyisprq3mfxivkzm9jcfhg9mcbg49023iy"
   },
   "stable": {
    "version": [
     1,
-    5,
-    3
+    8,
+    0
    ],
-   "commit": "786259b805bd0617f1e718c1da79a5ef2da5a2ec",
-   "sha256": "1fm9ngjz2pv0218qfxgnnf82m1j9vfkhg98dkrg2jlqlwm4bbxb7"
+   "commit": "a2908fda33afd2b72dea645702568aa9f013b731",
+   "sha256": "1p7mz0mbkz9l3xmlf4hyisprq3mfxivkzm9jcfhg9mcbg49023iy"
   }
  },
  {
@@ -112906,11 +113271,11 @@
   "repo": "jjlee/rescript-mode",
   "unstable": {
    "version": [
-    20240312,
-    1235
+    20260319,
+    1332
    ],
-   "commit": "e97487a8786dd329593c3a786443a6d987d719e9",
-   "sha256": "0cp8pv9isny0y9s0310y05afci3ars7ibf21y4sqmgadgfnp0qf2"
+   "commit": "b69440f23faae21cfc3530008b440df88840619a",
+   "sha256": "1ljna77pikrh2msark4r4mqx0lmlx74ilid0sxbg5miga02nlrwd"
   }
  },
  {
@@ -113302,11 +113667,19 @@
   "repo": "kmuto/review-el",
   "unstable": {
    "version": [
-    20241210,
-    1258
+    20260311,
+    1218
+   ],
+   "commit": "5b2e01f7e07b0ba6776eb0555ef386026bcb62d0",
+   "sha256": "0z4vld8syk1kql68w6i9rwai460fsvjnrgrbyi7pfsypi947ax1d"
+  },
+  "stable": {
+   "version": [
+    1,
+    23
    ],
-   "commit": "2a297e3e533cd1f9aac85b77a0c549ec36af5ae3",
-   "sha256": "14m7a7ryh34slm2x860ncg6d7ma5xdyvzs79fk92wsid4q0jl9qz"
+   "commit": "5b2e01f7e07b0ba6776eb0555ef386026bcb62d0",
+   "sha256": "0z4vld8syk1kql68w6i9rwai460fsvjnrgrbyi7pfsypi947ax1d"
   }
  },
  {
@@ -114208,11 +114581,11 @@
   "repo": "vs-123/royal-hemlock-theme",
   "unstable": {
    "version": [
-    20260123,
-    1254
+    20260311,
+    434
    ],
-   "commit": "8a4d85a7029866540db5261b33b20223374f26ac",
-   "sha256": "03n3mr97d5l84lck19a3hfzlwscp4v2bbfg6axsdjpzxpy9jpymx"
+   "commit": "1e856571b97f2265654338581e58ee36a6fa81f5",
+   "sha256": "0g7wsmwgm426igg3v49j1i260qfy7nw4abaz4l8ql2kd4lqa9k7m"
   }
  },
  {
@@ -114313,11 +114686,11 @@
   "repo": "Andersbakken/rtags",
   "unstable": {
    "version": [
-    20260207,
-    2156
+    20260303,
+    1816
    ],
-   "commit": "a0b315437da7f17d6c04e33234833e3baa474562",
-   "sha256": "0sb63ysagmndqnymdg4yz8vyzm4kh6r41s73yzzfplza2nd92rhj"
+   "commit": "787fb682a13ca1c131c07ee28603cb1f2544595b",
+   "sha256": "0wcs0g588az1asdbkavac5543kglsvn0xlg8zh9jdj534q6a7n4b"
   },
   "stable": {
    "version": [
@@ -114346,6 +114719,21 @@
    "sha256": "1jfq3vfdjjhww34rc655jzm4cx5pw39y3w1j7a9s0ss1nb56f6dr"
   }
  },
+ {
+  "ename": "rtf-view",
+  "commit": "8f894bffb4838bc711337c2cc51a8b21332c55a5",
+  "sha256": "0r243y6x4cy6fbg0xknh8an94c7yyhzwb46zrybb0m82r8qcpylv",
+  "fetcher": "github",
+  "repo": "danielcmccarthy/rtf-view",
+  "unstable": {
+   "version": [
+    20260319,
+    1915
+   ],
+   "commit": "81197d08020ed07e97f4479963002d81c115b647",
+   "sha256": "1x2zjqyj8apahrsn2dad0n0xjyi44gvarwzjb66cazjf5sbqpjdc"
+  }
+ },
  {
   "ename": "rtm",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -114965,11 +115353,11 @@
   "repo": "rust-lang/rust-mode",
   "unstable": {
    "version": [
-    20260207,
-    424
+    20260227,
+    539
    ],
-   "commit": "f68ddca5c22b94a2de7c9ce20d629cd78d60b269",
-   "sha256": "17fnshvkxdnmca5544l3hlyqk6gv4ibzp1jqcpz3227jd2kac5fx"
+   "commit": "668069ad8b6ca20bd0d2334db1c0d046809affd6",
+   "sha256": "1gw3nl846bkaxp1fcq4ig5gwxrd8374x03r1d7qywbd6k0ac1m0m"
   },
   "stable": {
    "version": [
@@ -115592,11 +115980,11 @@
   "repo": "hvesalai/emacs-sbt-mode",
   "unstable": {
    "version": [
-    20240404,
-    1105
+    20260301,
+    2016
    ],
-   "commit": "cc68728a6ef0600aad369157b3a2d0ce56afba9b",
-   "sha256": "0378c40mx6yfv9cz14sbhck8c1xm4wbj2l7jr0xbq1zj7sp1frc8"
+   "commit": "c353df6aa112c05dde6dc63ccf813c2203cb472b",
+   "sha256": "1cvzjxdmsnb7laqwyvpkfswnl0nkp765398p3azs3kryfd6fsvjx"
   },
   "stable": {
    "version": [
@@ -115684,11 +116072,11 @@
   "repo": "sheepduke/scala-repl.el",
   "unstable": {
    "version": [
-    20240427,
-    1456
+    20260315,
+    730
    ],
-   "commit": "679bdf663e0b32a5a285d6f98daa2e3d5de60289",
-   "sha256": "1qvx7p58fr2v0vpxarliacw97dlw839av4n8chn3g18cw34k7ir0"
+   "commit": "5b7434af94edea2bb9de27fae4cbc3007e7397ea",
+   "sha256": "016c9injazxwmhz9khw8c1sbfnwyis1j7hpc3qi11dwd4gz44k1y"
   }
  },
  {
@@ -116568,11 +116956,11 @@
   "repo": "Anoncheg/selected-window-contrast",
   "unstable": {
    "version": [
-    20260219,
-    1157
+    20260315,
+    1748
    ],
-   "commit": "600319fe8a15da2c330dcbb497474b3e760ae890",
-   "sha256": "08pqx1qfqh2nrbpy3298mmyysxlc6xgm7ydicj9b36dbzifvfxiq"
+   "commit": "4b0e0c42ca343051fd2924b32a47b8c9179432a8",
+   "sha256": "1vpximcsa5kdgq67cagk1zbzyhbgy4cl2m7pbpr0ry64ql2q3bni"
   },
   "stable": {
    "version": [
@@ -117514,20 +117902,20 @@
   "repo": "xenodium/shell-maker",
   "unstable": {
    "version": [
-    20260213,
-    1201
+    20260318,
+    1948
    ],
-   "commit": "a7ff78f8cd29fba9a694b8d7bbee448c7a51472d",
-   "sha256": "1gy09saiqvcpgbcwkj0bmwp9paix5rw9fd7fhbypx93p80mqdcrn"
+   "commit": "55f829d179608a3c4b11e86427713d5be7c4bb58",
+   "sha256": "1qdgay3gh8nnimmhm9zyypfg5li4421my8gm725ixbb0giaz4p5l"
   },
   "stable": {
    "version": [
     0,
-    85,
+    89,
     2
    ],
-   "commit": "a7ff78f8cd29fba9a694b8d7bbee448c7a51472d",
-   "sha256": "1gy09saiqvcpgbcwkj0bmwp9paix5rw9fd7fhbypx93p80mqdcrn"
+   "commit": "ea186d05578a3b005b035df5042dff931aa72cb6",
+   "sha256": "0cvxy8i8zd2ria7z9zc7i0ql9jxf14zsc11nm242wz414mblwmqk"
   }
  },
  {
@@ -119298,8 +119686,8 @@
   "repo": "emacs-slack/emacs-slack",
   "unstable": {
    "version": [
-    20260211,
-    2317
+    20260316,
+    1316
    ],
    "deps": [
     "alert",
@@ -119311,8 +119699,8 @@
     "ts",
     "websocket"
    ],
-   "commit": "cbeb64371416e235a0292ba04c0e8815f761f7c5",
-   "sha256": "0dxi36pa2ffria6yf109fwi8gw7z59b2hflrwlj8871f8ydlgvwx"
+   "commit": "b4a360cdff4ca5e51a1eb9b1503b390423750a2c",
+   "sha256": "10igds0b3ix6vylfh7agjmmzqn09k9gg6kyzl15q0bpyv0p5v4jr"
   }
  },
  {
@@ -119370,14 +119758,14 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20260224,
-    1834
+    20260314,
+    2235
    ],
    "deps": [
     "macrostep"
    ],
-   "commit": "3a8c17e55d485b31eb22b1bd7c92c2f9cfadf92f",
-   "sha256": "1mka4jzlgv4brwn2la1i2xrafn51l01kl95xvg2rrbmb021xm7qd"
+   "commit": "3486e38e24deb3c092145478766d9d15ba8556a1",
+   "sha256": "1x7vdqhns601mnajbrxlqk5z22nvwady2zyj7g70zqapjzi4gdp9"
   },
   "stable": {
    "version": [
@@ -121214,6 +121602,24 @@
    "sha256": "16pwwy297ifmn05c7fb83m6q0v2ysq8i7x218pqnvq37si3br6lp"
   }
  },
+ {
+  "ename": "solo-rpg",
+  "commit": "ea1eb1fdee54f28566c3fee7f4146ab875235d8a",
+  "sha256": "0nzashgd99acvq6zp3zi37mk2k89vh4vwdrqiscilyvxxdmj5i52",
+  "fetcher": "github",
+  "repo": "Enfors/solo-rpg",
+  "unstable": {
+   "version": [
+    20260319,
+    912
+   ],
+   "deps": [
+    "transient"
+   ],
+   "commit": "a64be1367d1b058d7caddd4dfc96a899c4c89d49",
+   "sha256": "1fbir8hq06ag7hqy1b4xxr9dv1f6h9lwchwl4iz6q6iq6i4zh1rf"
+  }
+ },
  {
   "ename": "somafm",
   "commit": "6003d09cefb7da19baa39b6c4a96d265844abbce",
@@ -121589,11 +121995,11 @@
   "repo": "agrif/sourcepawn-mode",
   "unstable": {
    "version": [
-    20230628,
-    1821
+    20260318,
+    957
    ],
-   "commit": "1f100431f34b51c5374ea0dd71146c870555ea82",
-   "sha256": "1iky6hz6la4lbl7v6d9999i4mp0g2kr0w5ccbs8kc44s82j2axcf"
+   "commit": "1278cfe7e411385755b796ac7245ace7d0deb26d",
+   "sha256": "1bh9r4ci57fpg63hbhls0gb800rv6pfzij0jymaxdqkciapqxy0d"
   },
   "stable": {
    "version": [
@@ -121861,11 +122267,11 @@
   "repo": "aglet/sparkweather",
   "unstable": {
    "version": [
-    20260112,
-    1420
+    20260317,
+    828
    ],
-   "commit": "967fbddc81ab04ff11baba9bd6739d74f5bc593a",
-   "sha256": "0m6hxzyh81qsjhikrvwy7nzskjv2zlsqxh4j5ms2mlpxz18ds0kc"
+   "commit": "4197bbbc21e4693b0e258b5a46429285f3419550",
+   "sha256": "0s1gpyybzz46jl5pvfhn3z7w49inr134lz2akgbr7ck6db4qf98m"
   },
   "stable": {
    "version": [
@@ -121960,11 +122366,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20260221,
-    116
+    20260306,
+    122
    ],
-   "commit": "f2b74e37c4293e7d29ce287225a723aed46aa07d",
-   "sha256": "0pv7yr0j7y31wcd6409xw6dcnwlrm0001304cn8r57mshah3hrzh"
+   "commit": "65773b1b0b96c8c35d068da08dd68d6839bbb076",
+   "sha256": "12k7gci3vn84wxnpjlz5628nyvg5dxj14808k3yxxzv5p1vg3gz7"
   }
  },
  {
@@ -122025,25 +122431,25 @@
   "repo": "dakra/speed-type",
   "unstable": {
    "version": [
-    20260220,
-    2305
+    20260318,
+    237
    ],
    "deps": [
     "compat"
    ],
-   "commit": "e27ebe21cf498ffd1718a18a77baa385c0bcca12",
-   "sha256": "1wfdvg3bbp4ajl12id1fa6vpccx5vdckxczrsk0091xb60f9lcqr"
+   "commit": "4acdd8d45c806305e8ca0b07807c8d60f5f8e52b",
+   "sha256": "0rwfp8gfrx0jgn3cl1pshryxr6klhh72lqjgb2ckdlp9jnynig62"
   },
   "stable": {
    "version": [
     1,
-    5
+    6
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f6a42cbd356250e7a257662e3f43c00d1fa8fed9",
-   "sha256": "0bnn4a0fpjh94xykifqy2j82rgapvmlvs0vllq0xcskjbvibmdc8"
+   "commit": "0e22fe420b5e24c2d0571896558b3d92c99f4736",
+   "sha256": "1aqgi20sh30f6bhjsmw921vgsbv9cxpsnpmv4mwqcgnhpa1iyf3z"
   }
  },
  {
@@ -122948,6 +123354,29 @@
    "sha256": "1l49fqd4wh9bkdpb4mk5a1cbl5i3iwc3q690viakhpb4840jmlry"
   }
  },
+ {
+  "ename": "stan-ts-mode",
+  "commit": "a6c4b7c390cd365b0fa396b5db873015bfa6a408",
+  "sha256": "1yr33ihfy51r89bgkyxknj1k2frkxc81cwyzi32l127pz8dhgdar",
+  "fetcher": "github",
+  "repo": "WardBrian/stan-ts-mode",
+  "unstable": {
+   "version": [
+    20260316,
+    1347
+   ],
+   "commit": "211f4cfedbb2edacf042f02ece41c0cc1da5cf34",
+   "sha256": "01mr4kmzdldlhkm6whj8n8d29v8yn56hhz95lmksddg575v2vm0w"
+  },
+  "stable": {
+   "version": [
+    0,
+    1
+   ],
+   "commit": "211f4cfedbb2edacf042f02ece41c0cc1da5cf34",
+   "sha256": "01mr4kmzdldlhkm6whj8n8d29v8yn56hhz95lmksddg575v2vm0w"
+  }
+ },
  {
   "ename": "standard-dirs",
   "commit": "3af817370f249a7e7a04b06ccc850b24c0f4b5bb",
@@ -123611,11 +124040,11 @@
   "repo": "jamescherti/stripspace.el",
   "unstable": {
    "version": [
-    20260215,
-    2013
+    20260315,
+    1547
    ],
-   "commit": "c6360e4643c8ead16fa68488d2116d77208c12f6",
-   "sha256": "165w02mmlv685n1x9ppafsr0x7a5sapdrhylhgpl8rirfvgpc7y2"
+   "commit": "da2f6ffcbd88e43859d8c397753a0fc90b4b8c9f",
+   "sha256": "1jqcsn0fw67qml8mlwms6gs96dc2i8168vi2n4vyiw9pn133q12y"
   },
   "stable": {
    "version": [
@@ -124005,8 +124434,8 @@
   "repo": "kiyoka/Sumibi",
   "unstable": {
    "version": [
-    20260214,
-    1216
+    20260307,
+    127
    ],
    "deps": [
     "deferred",
@@ -124014,13 +124443,13 @@
     "popup",
     "unicode-escape"
    ],
-   "commit": "dbbb06f6c0d5f921e3d5f8c34a2bcb4ec8caff4d",
-   "sha256": "1czh3r3nmail88wcgx334pprzcjf6v5iz1926gvn1a9pssh7xmam"
+   "commit": "9a0b51f9a6b5147228e9c928646cf2843c2f429b",
+   "sha256": "0cnl21ssgzhwg58gi3k3x5513alsyhhrhmsq397adah0z9vsdkgh"
   },
   "stable": {
    "version": [
     5,
-    2,
+    4,
     0
    ],
    "deps": [
@@ -124029,8 +124458,8 @@
     "popup",
     "unicode-escape"
    ],
-   "commit": "dbbb06f6c0d5f921e3d5f8c34a2bcb4ec8caff4d",
-   "sha256": "1czh3r3nmail88wcgx334pprzcjf6v5iz1926gvn1a9pssh7xmam"
+   "commit": "9a0b51f9a6b5147228e9c928646cf2843c2f429b",
+   "sha256": "0cnl21ssgzhwg58gi3k3x5513alsyhhrhmsq397adah0z9vsdkgh"
   }
  },
  {
@@ -124111,20 +124540,20 @@
   "repo": "bbatsov/super-save",
   "unstable": {
    "version": [
-    20231209,
-    1044
+    20260318,
+    1214
    ],
-   "commit": "0298076ea20e5239d485f0029846fc85664ce47f",
-   "sha256": "0bqmy1p7j6dbkyi4j12gpfpg14q4i4llnvxhh8i8z4880q6vbczv"
+   "commit": "dae7cfe4bba83904d1567e14cbbd7ed141ab37a1",
+   "sha256": "1qk0klvzadb4s90nw6sgd86wnyqdx6m8wlaci1r2s3z4zg21y9rm"
   },
   "stable": {
    "version": [
     0,
-    4,
+    5,
     0
    ],
-   "commit": "103d7a4b9f04754e140b34166a1e983cf0f82693",
-   "sha256": "1nypbklgfxyrp55f0dazg9hm7gkqibijd6k4nlb0b0f1rhcm989b"
+   "commit": "c7bcc9d9ce048995b9bb4216069e07209c13aa05",
+   "sha256": "08mvmp87bx5blpc8l89dwxs7kcz9vql1mlzj7jr1hfh9ds1vd602"
   }
  },
  {
@@ -124705,11 +125134,11 @@
   "repo": "dimitri/switch-window",
   "unstable": {
    "version": [
-    20260225,
-    115
+    20260316,
+    257
    ],
-   "commit": "a72cf11d21c1f24924a9faeaa9f5d213d8623141",
-   "sha256": "05wi8bxkx0im5plm00rzl1r70ibzvwmq7lcg8lpg0xlrv9d8vkn2"
+   "commit": "1ccbfa53df499cb31d5ebbe21306cdcc6b06c135",
+   "sha256": "06606mcj2wniqx3h7ki53sgi63kqfjg10ry4wl2z5p0jigyw66vy"
   },
   "stable": {
    "version": [
@@ -124975,11 +125404,11 @@
   "repo": "zk-phi/symon",
   "unstable": {
    "version": [
-    20260218,
-    1909
+    20260301,
+    1008
    ],
-   "commit": "d663045c290f80b77136d6a49f2be0226f01b565",
-   "sha256": "0n4dqxmpa0vk9za991rcm9za90l5b8cqzqjgzj4nr1yj2lip7f72"
+   "commit": "0d580532853999c7f6caa6de8c7acac4c151f340",
+   "sha256": "1bqwacn8hhjr9lmsz1sq6min9qrc9zcmbjj9mmgsm0a39ifszhwk"
   },
   "stable": {
    "version": [
@@ -126124,15 +126553,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20260224,
-    1606
+    20260305,
+    320
    ],
    "deps": [
     "transient",
     "visual-fill-column"
    ],
-   "commit": "feb32c92a2197251e65c8c2d5efb438a2e052ebd",
-   "sha256": "19rrycgq4031cd4wljzfy2drir5b21wzj6df0ljr28qjy5gpnkwm"
+   "commit": "d5a52a1a9f76cc4a4c601b48544d28afa8f55a80",
+   "sha256": "0fpnbbaaffvicpi79qnmck6qrn3zf1ch37j8slw69blg5i3am1wz"
   },
   "stable": {
    "version": [
@@ -126263,25 +126692,25 @@
   "repo": "minad/tempel",
   "unstable": {
    "version": [
-    20260220,
-    1157
+    20260309,
+    1547
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7120539bf047d3748636a7299fd7bca62ab2c74a",
-   "sha256": "17lisxzqnxm22132pdb04fk9dvl983x63x19wy0gcgybsbghzap3"
+   "commit": "add72000e580aaf80e64195412747181fc95d231",
+   "sha256": "0183qyb9cvjkav0v7q3s64gza5yxjd806j9yn0scbxhr1d1pz0lw"
   },
   "stable": {
    "version": [
     1,
-    11
+    12
    ],
    "deps": [
     "compat"
    ],
-   "commit": "8d9a1646fb4014a5d34f3f19b7c894310f06a1e8",
-   "sha256": "08d1qd5k63y24sm082bkvyj48svggbryczz42kwjv6nyw9m3kwid"
+   "commit": "add72000e580aaf80e64195412747181fc95d231",
+   "sha256": "0183qyb9cvjkav0v7q3s64gza5yxjd806j9yn0scbxhr1d1pz0lw"
   }
  },
  {
@@ -126292,14 +126721,14 @@
   "repo": "Crandel/tempel-collection",
   "unstable": {
    "version": [
-    20260102,
-    1417
+    20260227,
+    1133
    ],
    "deps": [
     "tempel"
    ],
-   "commit": "fb5759fbaadde45dd55c2c84dae3ead17212f7e0",
-   "sha256": "0vlnzaxh2cg91csv1mrz7cz9ilgrmsww3ifaqpm7zdfq2g76rm5y"
+   "commit": "6292604c1d5ed0044ce0beb2d46c73697dc66ed3",
+   "sha256": "1nbffii5n07928kahc4cgkfb7f434rld9vm9l9n6h0xxb1vldzwj"
   }
  },
  {
@@ -126733,11 +127162,11 @@
   "repo": "davidshepherd7/terminal-here",
   "unstable": {
    "version": [
-    20250706,
-    1136
+    20260314,
+    1048
    ],
-   "commit": "bcdd467b8689001be3c2249859a68a8784f2db74",
-   "sha256": "0qllaf39yq2x6lpmfd8rdca6k0gfv10y5895j5yyvznmfr91cayz"
+   "commit": "d90bc3e1c8c660e11dba002a1ce1d82940b260b1",
+   "sha256": "1vj29vy0riyds3v413gpqq1jr7npdfnw8fmi69j3n5d656rhzqnd"
   },
   "stable": {
    "version": [
@@ -127046,16 +127475,16 @@
   "repo": "johannes-mueller/test-cockpit.el",
   "unstable": {
    "version": [
-    20260224,
-    1810
+    20260313,
+    1904
    ],
    "deps": [
     "projectile",
     "toml",
     "transient"
    ],
-   "commit": "09b8978bba47c8fcefcde435a93ec63255405f8c",
-   "sha256": "1zvyh6pp6l3slj1qm4zs6vvzjvrfa5f70vk5gx8599cad2c2s12q"
+   "commit": "eaa2c9346085ccf1fb7e7a9430255b50c057ea15",
+   "sha256": "0ahkc3pqm1iym82jvkxrs3jjq4bfj10jq5c88aang5b1xsyglrxw"
   },
   "stable": {
    "version": [
@@ -127574,21 +128003,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20260223,
-    1300
+    20260316,
+    1127
    ],
-   "commit": "22294ff47c55a132e57facf4fd294d5a6759c678",
-   "sha256": "1asv4wqzxy0i7hw8r3gmr4k0w37dz3jx5fbix27ixfyc55m73yll"
+   "commit": "ee54e1eff8d408680029621a22c57087eb46458d",
+   "sha256": "1wf7ap4h4jggc1k1x2cbcy9dfyh3g12fl60nskvm3yi2h9hw7c5x"
   },
   "stable": {
    "version": [
     2026,
-    2,
-    23,
+    3,
+    16,
     0
    ],
-   "commit": "22294ff47c55a132e57facf4fd294d5a6759c678",
-   "sha256": "1asv4wqzxy0i7hw8r3gmr4k0w37dz3jx5fbix27ixfyc55m73yll"
+   "commit": "ee54e1eff8d408680029621a22c57087eb46458d",
+   "sha256": "1wf7ap4h4jggc1k1x2cbcy9dfyh3g12fl60nskvm3yi2h9hw7c5x"
   }
  },
  {
@@ -128653,20 +129082,21 @@
   "repo": "gongo/emacs-toml",
   "unstable": {
    "version": [
-    20260117,
-    104
+    20260316,
+    1129
    ],
-   "commit": "96f79c96b9d7eabdf1a2be306e1b206f84df2ddc",
-   "sha256": "0wpazxc98qwcadgl2s24apysqsyr31f5xbfv623m8mir9bv1fsnx"
+   "commit": "141a5f24ac6e727955393f749217c46c9c497087",
+   "sha256": "1qasp94yi76xwf98nvcjvbyak1325ighcc6ffa7b9j2sk07897v7"
   },
   "stable": {
    "version": [
+    1,
+    0,
     0,
-    2,
     0
    ],
-   "commit": "aa222ff8864f14410a042b822f59c588f6f60b05",
-   "sha256": "00dn0kfqjk8lzh7nyam3brq2vb70nmm32dkpj1nm2hrk4nmw1m4c"
+   "commit": "0b733e42afa655f507ea7a9eb7197345e51c6e74",
+   "sha256": "1fcbbbsgjckvaxa51gc0v18wm3cwg1zr3kh2y3fvziw63bdnwadw"
   }
  },
  {
@@ -128734,11 +129164,11 @@
   "repo": "jamescherti/tomorrow-night-deepblue-theme.el",
   "unstable": {
    "version": [
-    20260215,
-    2013
+    20260314,
+    1909
    ],
-   "commit": "5e688cde3fe91a929a3f36d9311eddc9e0dec0b0",
-   "sha256": "1gbd7qcv78fhm99yi45rl9rl642iz9slv3jhflbh84zj8yamzpdn"
+   "commit": "377fb120128c10929abc12f5d606a146b85372e0",
+   "sha256": "023q97lydjcqjaqw9flrmivvah8b24ahhm0c9q89h8zv99qzrfbd"
   },
   "stable": {
    "version": [
@@ -129346,16 +129776,16 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20260223,
-    946
+    20260317,
+    1412
    ],
    "deps": [
     "compat",
     "cond-let",
     "seq"
    ],
-   "commit": "aa033dc685415a44545552a272212e69db64d8a8",
-   "sha256": "0nka7yrdfjfbpi4gbg7pd982diq5nbb0gf14yx5g1h5nxq01hibz"
+   "commit": "c8e4251fd165acd32e014e6310f2219991bea357",
+   "sha256": "030ppzwfwi32d1rcx3qd77yk5vfx9g2vfx1cj78i6z6ysrxcd50w"
   },
   "stable": {
    "version": [
@@ -129824,26 +130254,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20260222,
-    2023
+    20260316,
+    32
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "57f9644e8485c8037e5bb506347029ce5b340695",
-   "sha256": "0msi526f5rbl0pgilf1ymynir9zxpipb27l46698imwhnp5acz6g"
+   "commit": "adddf398dd86631362fb7489bce10ef256d38f63",
+   "sha256": "0j264b08sfg4zbwinr87mc9pg4ahcaxki21kf3mq1zqa65ld8645"
   },
   "stable": {
    "version": [
     0,
     13,
-    27
+    34
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "57f9644e8485c8037e5bb506347029ce5b340695",
-   "sha256": "0msi526f5rbl0pgilf1ymynir9zxpipb27l46698imwhnp5acz6g"
+   "commit": "adddf398dd86631362fb7489bce10ef256d38f63",
+   "sha256": "0j264b08sfg4zbwinr87mc9pg4ahcaxki21kf3mq1zqa65ld8645"
   }
  },
  {
@@ -130247,20 +130677,20 @@
   "repo": "volrath/treepy.el",
   "unstable": {
    "version": [
-    20240930,
-    728
+    20260313,
+    916
    ],
-   "commit": "651e2634f01f346da9ec8a64613c51f54b444bc3",
-   "sha256": "0y34sb1b3sgkn3kfsw0hxv9sw4xshizyynbnbica6vdckfvxdnqn"
+   "commit": "28f0e2c2c75ea186e8beb570a4a70087926ff80b",
+   "sha256": "0z91vd12gikgb6207sz45fhcmhkl5hqbxjbzcaqpkznfgsq95f7j"
   },
   "stable": {
    "version": [
     0,
     1,
-    2
+    3
    ],
-   "commit": "3ac940e97f3d03e48ca9d7fcd74916a9b01c72f3",
-   "sha256": "0pmrpij80m5kgcr8bw36r8wllgppasw08vn3ghwvis9srpaq75cn"
+   "commit": "28f0e2c2c75ea186e8beb570a4a70087926ff80b",
+   "sha256": "0z91vd12gikgb6207sz45fhcmhkl5hqbxjbzcaqpkznfgsq95f7j"
   }
  },
  {
@@ -130473,26 +130903,26 @@
   "repo": "meedstrom/truename-cache",
   "unstable": {
    "version": [
-    20260224,
-    1123
+    20260305,
+    246
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6536896f9b16218c0b85fc624b160e2b7f169f0d",
-   "sha256": "1cdrjy72wxpch63jsxkd37zhfzkk0pmdgyh5cjlkv58a0rfzg9bj"
+   "commit": "6540dd050c0db1e73e03dfa6fe253dd5fb03b579",
+   "sha256": "09xjwyy388gc8bg3jvr21jaahfapfrr9jjiclq8qqx93pxz4lvfz"
   },
   "stable": {
    "version": [
     0,
     3,
-    0
+    7
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6536896f9b16218c0b85fc624b160e2b7f169f0d",
-   "sha256": "1cdrjy72wxpch63jsxkd37zhfzkk0pmdgyh5cjlkv58a0rfzg9bj"
+   "commit": "6540dd050c0db1e73e03dfa6fe253dd5fb03b579",
+   "sha256": "09xjwyy388gc8bg3jvr21jaahfapfrr9jjiclq8qqx93pxz4lvfz"
   }
  },
  {
@@ -131526,20 +131956,20 @@
   "repo": "jamescherti/ultisnips-mode.el",
   "unstable": {
    "version": [
-    20260215,
-    2013
+    20260316,
+    2218
    ],
-   "commit": "a33c16dca1f8669db7132500cedab959a271a62b",
-   "sha256": "1z4vd29x5qz7gc50v614py9kp2iym1nd6i92i1him2g53ddhhzh1"
+   "commit": "892560e050a7faa343bc5fa6d7b73c602d86b85f",
+   "sha256": "1gpgcyh4697v760kjjjwq0v89p18k8c77caa5q7jqy501362f3yx"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
-   "commit": "035cacccebe1629eca5ce24fd6f597a4e5453d23",
-   "sha256": "085cw9yx2ybvn1sxl8y1jjvyzaqbkz2liv35jgzn41l8c6y16qyl"
+   "commit": "17b62058aceeb593d3241a9eda2cc12638162862",
+   "sha256": "1500jqha8x0n77k66cn0j5m83wd26p52bsz9jakxlg8zlvwbh6m4"
   }
  },
  {
@@ -131709,11 +132139,11 @@
   "repo": "ideasman42/emacs-undo-fu",
   "unstable": {
    "version": [
-    20260108,
-    323
+    20260308,
+    1131
    ],
-   "commit": "b4ce5ed20c1cf0591e497e6998a7634a172726fa",
-   "sha256": "0km2kw1h49pnl1ja6fz83qkvcd3d5dnj0ckqw69p5d5p1jy9m64l"
+   "commit": "5684ef2aef5f60176472916b21869cf221e018cc",
+   "sha256": "1px6c5x4kigiyv65f5p9r4kzdaf6l2npzhrznaydi6r15rx8ydil"
   }
  },
  {
@@ -132121,14 +132551,14 @@
   "repo": "tbanel/uniline",
   "unstable": {
    "version": [
-    20260222,
-    905
+    20260318,
+    811
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "36107e509f9da67738e38e41531f046cedf67159",
-   "sha256": "1wzv3gwfzfbaca82ykbxbg7cpffsby2szjwsk65qcif5cacfw397"
+   "commit": "2916cabe8e9c588a612fd896d0be4611bd1ad4e8",
+   "sha256": "0gzv7xkwr1bz0498vkbp6i1byxk3rkmxb46m78ndb48s7f234wz4"
   }
  },
  {
@@ -132271,26 +132701,26 @@
   "repo": "swflint/emacs-universal-sidecar",
   "unstable": {
    "version": [
-    20260114,
-    112
+    20260314,
+    1744
    ],
    "deps": [
     "magit-section"
    ],
-   "commit": "f908972efcbb6c7318c13671f94e5e5e69a45166",
-   "sha256": "1c88hnlcich9m2hjgh8ly797qp6dx40nfp63iwqzk4mhasy3vrzb"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   },
   "stable": {
    "version": [
     1,
     9,
-    0
+    2
    ],
    "deps": [
     "magit-section"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   }
  },
  {
@@ -132301,26 +132731,26 @@
   "repo": "swflint/emacs-universal-sidecar",
   "unstable": {
    "version": [
-    20251029,
-    1934
+    20260314,
+    1744
    ],
    "deps": [
     "citeproc"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   },
   "stable": {
    "version": [
     1,
     9,
-    0
+    2
    ],
    "deps": [
     "citeproc"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   }
  },
  {
@@ -132331,30 +132761,30 @@
   "repo": "swflint/emacs-universal-sidecar",
   "unstable": {
    "version": [
-    20251029,
-    1934
+    20260314,
+    1744
    ],
    "deps": [
     "bibtex-completion",
     "elfeed",
     "universal-sidecar"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   },
   "stable": {
    "version": [
     1,
     9,
-    0
+    2
    ],
    "deps": [
     "bibtex-completion",
     "elfeed",
     "universal-sidecar"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   }
  },
  {
@@ -132365,30 +132795,30 @@
   "repo": "swflint/emacs-universal-sidecar",
   "unstable": {
    "version": [
-    20251029,
-    1934
+    20260314,
+    1744
    ],
    "deps": [
     "elfeed",
     "elfeed-score",
     "universal-sidecar"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   },
   "stable": {
    "version": [
     1,
     9,
-    0
+    2
    ],
    "deps": [
     "elfeed",
     "elfeed-score",
     "universal-sidecar"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   }
  },
  {
@@ -132399,28 +132829,28 @@
   "repo": "swflint/emacs-universal-sidecar",
   "unstable": {
    "version": [
-    20251029,
-    1934
+    20260314,
+    1744
    ],
    "deps": [
     "org-roam",
     "universal-sidecar"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   },
   "stable": {
    "version": [
     1,
     9,
-    0
+    2
    ],
    "deps": [
     "org-roam",
     "universal-sidecar"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   }
  },
  {
@@ -132891,14 +133321,11 @@
   "repo": "diml/utop",
   "unstable": {
    "version": [
-    20250722,
-    1319
-   ],
-   "deps": [
-    "tuareg"
+    20260319,
+    1448
    ],
-   "commit": "bd6a1546e5c73c7a626e456fac5e81027106e4d6",
-   "sha256": "1d7zbqlz1jfy84gpqy1m53z7rhgfzzii11np0kikh0dd69cyz8kz"
+   "commit": "8cd6716d0f90efd67da90afa5bc31c7abe9a7a57",
+   "sha256": "1zzxnda3cavhxasr580kxfnnr2w818119sbrmn3jrn8xzr8vdrsl"
   },
   "stable": {
    "version": [
@@ -133751,8 +134178,8 @@
   "repo": "gmlarumbe/verilog-ext",
   "unstable": {
    "version": [
-    20251121,
-    1445
+    20260225,
+    1300
    ],
    "deps": [
     "ag",
@@ -133766,8 +134193,8 @@
     "verilog-ts-mode",
     "yasnippet"
    ],
-   "commit": "541e031ca391960aaaa41f774d83ed55a90f6767",
-   "sha256": "16l75pscb7qii8rldck7c5iy3xplfwdjm60259nbr4zwpkh01zqh"
+   "commit": "e2217561bc6ee84b4e925951ef3794957048bf73",
+   "sha256": "0h6q7105ccb64cid5h89j8m3a4s40ifnl6c9j8xak23k3q3l9jk4"
   },
   "stable": {
    "version": [
@@ -133799,14 +134226,14 @@
   "repo": "gmlarumbe/verilog-ts-mode",
   "unstable": {
    "version": [
-    20251008,
-    2041
+    20260225,
+    1302
    ],
    "deps": [
     "verilog-mode"
    ],
-   "commit": "b71a15e1677060bc0a3e7dc180a11a82074a2157",
-   "sha256": "19jzdi4n8qj65wxgfr0simnsy2r90rpac5bgkc5bz7w2vfy7rhk3"
+   "commit": "a804a3e8b744edeaf879705c85aae196f761cba8",
+   "sha256": "18ndf250z55dz8vic6xxyfxjlymy8inf4ga0swdf4swhfyfp5im3"
   },
   "stable": {
    "version": [
@@ -133922,25 +134349,25 @@
   "repo": "minad/vertico",
   "unstable": {
    "version": [
-    20260210,
-    1021
+    20260309,
+    1549
    ],
    "deps": [
     "compat"
    ],
-   "commit": "93f15873d7d6244d72202c5dd7724a030a2d5b9a",
-   "sha256": "00xhxk81vikdyn2q3jhxrac39rkxiimwqs1zx9ca0r7v6z5jpj8v"
+   "commit": "0b96e8f169653cba6530da1ab0a1c28ffa44b180",
+   "sha256": "0kia499sijkmpj5l9r0r3pwc1kjyvbfxc15k85dyfq9dvc4z1drr"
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
-   "commit": "c12c8f842fd184db44fb2b835b0f954bbc90c7a6",
-   "sha256": "0klr2v6xhs7vkh5rsjpl58mgvnz25g12zq5jrplbcq4s2v6119xj"
+   "commit": "0b96e8f169653cba6530da1ab0a1c28ffa44b180",
+   "sha256": "0kia499sijkmpj5l9r0r3pwc1kjyvbfxc15k85dyfq9dvc4z1drr"
   }
  },
  {
@@ -134185,11 +134612,11 @@
   "repo": "jamescherti/vim-tab-bar.el",
   "unstable": {
    "version": [
-    20260219,
-    1823
+    20260314,
+    1906
    ],
-   "commit": "7c876e3f3faf1a45ac2ef7793548fd630510fd97",
-   "sha256": "1qcd57j2cjiqxww3krd6a7idaaz0mmzlw3fs8zval7ph6756khln"
+   "commit": "3ab286ffc3ce5e4215d9d7f502a6982111e49207",
+   "sha256": "19n4nhm9gvz6z93prq3v413qcl4iknprnkjcmixlg4lkm59kl3bw"
   },
   "stable": {
    "version": [
@@ -134643,11 +135070,11 @@
   "repo": "k-talo/volatile-highlights.el",
   "unstable": {
    "version": [
-    20250924,
-    1215
+    20260315,
+    1109
    ],
-   "commit": "b1e7754d7b502ef6583a13f2662e515a654f944d",
-   "sha256": "1cljb6vs0c0gffby41cw85jxdvbqnykdz0b3fr08y9nwbhnsiq6w"
+   "commit": "f68ac37451c1226d6f13c1b299ec7516f74888a1",
+   "sha256": "13aaybbl8c2djw5bc5jpqdlk7fcvb7zplv6xmz8nyxzij5h0p1hj"
   },
   "stable": {
    "version": [
@@ -135016,8 +135443,8 @@
   "repo": "d12frosted/vulpea",
   "unstable": {
    "version": [
-    20260210,
-    1556
+    20260308,
+    1107
    ],
    "deps": [
     "dash",
@@ -135025,13 +135452,13 @@
     "org",
     "s"
    ],
-   "commit": "60bfe3959a3a68f4957f83e33bf793d73a34f21b",
-   "sha256": "1m32gk0fr5y9si3bm2gn8hvivyxkw5sqn25qjv4i83n8xm5gkdrg"
+   "commit": "4433949421f302edefb575896265f11a261275bf",
+   "sha256": "0f30icbk4z5l5b3bkww4y00rlb94cnpr3cc108p5rba4f9kffga0"
   },
   "stable": {
    "version": [
     2,
-    1,
+    2,
     0
    ],
    "deps": [
@@ -135040,8 +135467,8 @@
     "org",
     "s"
    ],
-   "commit": "5392b43459374c612d54db94bf278b98d0e73a49",
-   "sha256": "0grn4xplh0492i6k3zsp4szdfngy19iv0djrjnv7wiv99p9jbvc8"
+   "commit": "e2330e8ff04590913570773ddcb87355427ffbb7",
+   "sha256": "01vq47y9sr62b1nb8dr5aq499kvgca8dswrxn3bpnzxfx5sfdq3b"
   }
  },
  {
@@ -135052,16 +135479,16 @@
   "repo": "d12frosted/vulpea-journal",
   "unstable": {
    "version": [
-    20260205,
-    1628
+    20260306,
+    921
    ],
    "deps": [
     "dash",
     "vulpea",
     "vulpea-ui"
    ],
-   "commit": "002344eedfce1690586c3a7d9de85f06e89d5bf2",
-   "sha256": "0yhqavbcsz0da7imjriz29hpwf6fj2nski4bk4xmrnlb4yj1iwdl"
+   "commit": "071533d534e69e302dac543053c59ea8d4d7af77",
+   "sha256": "0kaawf7jy4kd14spmi6pzhqjpf6gh0y18j8hn2a8nm4dfljr1hbd"
   },
   "stable": {
    "version": [
@@ -135947,10 +136374,10 @@
  },
  {
   "ename": "webkit-color-picker",
-  "commit": "213520031412e385def90fd8cef402da87af1242",
-  "sha256": "1k0akmamci7r8rp95n4wpj2006g9089zcljxcp35ac8449xxz47v",
+  "commit": "1992c1bd1da33560874be4b522419eab20403935",
+  "sha256": "0r1xwjz7k2x9c6qlqk3vbz10bk2ak1rq7jh1b97h7179xs6p3b35",
   "fetcher": "github",
-  "repo": "ozanmakes/emacs-webkit-color-picker",
+  "repo": "ozanvos/emacs-webkit-color-picker",
   "unstable": {
    "version": [
     20180325,
@@ -136105,14 +136532,14 @@
   "repo": "ahyatt/emacs-websocket",
   "unstable": {
    "version": [
-    20260201,
-    1517
+    20260301,
+    157
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "03d1cca4bd910a8df73e4ec637836c6ac25213a2",
-   "sha256": "1q54cv9vrhgwxkw11fn79rmvixy4vyfr2f9rbhfswbv04a96lkgp"
+   "commit": "2195e1247ecb04c30321702aa5f5618a51c329c5",
+   "sha256": "0h14mb2gdzh1nwvdylv3qzbclisyg40zc0h3knm9sbc92dpb93wv"
   },
   "stable": {
    "version": [
@@ -136508,21 +136935,6 @@
    "sha256": "0g96zxli3jcl8f5fwk4kishgjdlvcaq1rsvj7gyfycnmq08aiszy"
   }
  },
- {
-  "ename": "whisper",
-  "commit": "ac426e00ed9105f66a3594d6f7c3cda0dd11d53a",
-  "sha256": "1faikxdx9sxdym07mv99xsfgg3g4y79cmc8fqy2bdjywfjsl6cm8",
-  "fetcher": "github",
-  "repo": "emacselements/whisper",
-  "unstable": {
-   "version": [
-    20251219,
-    342
-   ],
-   "commit": "e956feabced9c9081779dd89ff366e25e4d64fd9",
-   "sha256": "16bhz5cyilpb8p92kvsg2c4xk2giq49hnkwybychyjpqqbjh2b3f"
-  }
- },
  {
   "ename": "whitaker",
   "commit": "4b5d717e2eaf35ce33b26be049a39f2f75a7de72",
@@ -137320,26 +137732,26 @@
   "repo": "magit/with-editor",
   "unstable": {
    "version": [
-    20260101,
-    1848
+    20260301,
+    1317
    ],
    "deps": [
     "compat"
    ],
-   "commit": "76ecbb2107efcbad48210a393b90193bcf4008aa",
-   "sha256": "1mbhrcqbiilp4flna4gav7n4cw46gmxvr15wwr0r9jj5vmsjx4i2"
+   "commit": "64211dcb815f2533ac3d2a7e56ff36ae804d8338",
+   "sha256": "0gxmmzx7z84d4684q58ijms7d555ngasvzhfz2gna9awly5qig6z"
   },
   "stable": {
    "version": [
     3,
     4,
-    8
+    9
    ],
    "deps": [
     "compat"
    ],
-   "commit": "76ecbb2107efcbad48210a393b90193bcf4008aa",
-   "sha256": "1mbhrcqbiilp4flna4gav7n4cw46gmxvr15wwr0r9jj5vmsjx4i2"
+   "commit": "64211dcb815f2533ac3d2a7e56ff36ae804d8338",
+   "sha256": "0gxmmzx7z84d4684q58ijms7d555ngasvzhfz2gna9awly5qig6z"
   }
  },
  {
@@ -137622,28 +138034,28 @@
   "repo": "swflint/emacs-universal-sidecar",
   "unstable": {
    "version": [
-    20251029,
-    1934
+    20260314,
+    1744
    ],
    "deps": [
     "compat",
     "universal-sidecar"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   },
   "stable": {
    "version": [
     1,
     9,
-    0
+    2
    ],
    "deps": [
     "compat",
     "universal-sidecar"
    ],
-   "commit": "01b12aecca0ce66f5427e7fe65012d37e7e128b2",
-   "sha256": "1gm5337d87mm3y41f787wadk7kmkdrw4rq9anb3wqhx8sn6j63gh"
+   "commit": "3b6bd928f7adb840e62a63dd5bf1236ece912b13",
+   "sha256": "0wzqli0lfrw4raa1iifc4yxwys8wlmcs3334c0hpmaccchv4jdbf"
   }
  },
  {
@@ -139590,26 +140002,26 @@
   "url": "https://git.thanosapollo.org/yeetube",
   "unstable": {
    "version": [
-    20260130,
-    411
+    20260302,
+    1931
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2eddda6d93050b25a00c739b8ad72b58ce8602cc",
-   "sha256": "0jydjijmmj1nkr4462w5j5b3hhy7ms43zpxs325mjna6f9cmylgd"
+   "commit": "77e816972a70db86ad06ef10db56e0d8cecede5c",
+   "sha256": "0zvbfwxq3dx14ynpafpvv1swg7hbg3k9avir9b7cymf4r5hrjnx3"
   },
   "stable": {
    "version": [
     2,
     1,
-    11
+    12
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2eddda6d93050b25a00c739b8ad72b58ce8602cc",
-   "sha256": "0jydjijmmj1nkr4462w5j5b3hhy7ms43zpxs325mjna6f9cmylgd"
+   "commit": "77e816972a70db86ad06ef10db56e0d8cecede5c",
+   "sha256": "0zvbfwxq3dx14ynpafpvv1swg7hbg3k9avir9b7cymf4r5hrjnx3"
   }
  },
  {
@@ -139705,6 +140117,21 @@
    "sha256": "0mgkwjprcj47zn8kd3ppqnbnmnn00cvnbs0r0h5951966vshh13f"
   }
  },
+ {
+  "ename": "yomikata",
+  "commit": "6c184db11d9fbc6b702269ff982011215eb4dcb1",
+  "sha256": "0idj8h155badalhm2mklxscwvbrc81d4dpi67qibz0q34yrlimi1",
+  "fetcher": "github",
+  "repo": "melissaboiko/yomikata-tips.el",
+  "unstable": {
+   "version": [
+    20260304,
+    1811
+   ],
+   "commit": "697c04d958a999cf1e65c09b9bc144a67f9d4819",
+   "sha256": "1pv3wsnzh24finmh2r5x1csfh4j8kbq05apbf0619lzqaapj7ghf"
+  }
+ },
  {
   "ename": "yoshi-theme",
   "commit": "6e9a549e31c4097ee24b4bff12ec5d20d3beac68",
@@ -140453,11 +140880,20 @@
   "repo": "meow_king/zig-ts-mode",
   "unstable": {
    "version": [
-    20260123,
-    242
+    20260316,
+    1026
+   ],
+   "commit": "bb1e8287800868ee338e986bda5b5a1f5abf7445",
+   "sha256": "1d89mds8lg33blx7m8kv032285rbwwa69rfcwfm4wbk91zvvd30b"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    0
    ],
-   "commit": "64611c6d512e4c15e8d1e3fd0fde6bd47c6c8f50",
-   "sha256": "19hayp03i2l2biyl572rbpr4108hfm149fyzy2rydxzjiwd595d9"
+   "commit": "74c71a7859978dea5d299a1eea1548b3751af0ae",
+   "sha256": "1ypm9jz6ldv2m1qa9x4z7ml9csk58as13njimkxh8qcdf7n3nk4s"
   }
  },
  {
