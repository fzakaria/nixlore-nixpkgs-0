From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] melpaPackages, melpaStablePackages: update on 2026-04-11 (from emacs-overlay)
Date: Sat, 28 Mar 2026 22:04:46 +0000
Message-ID: <504509.patch.40a8f2e59b15@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509/commits/40a8f2e59b15878887c637bbc1a38ae5030239af
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emacs-overlay commit: dcd018dbd7b1cf0addf581f3aae39f3ca32d2a23
---
 .../elisp-packages/recipes-archive-melpa.json | 2988 ++++++++++-------
 1 file changed, 1774 insertions(+), 1214 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 21d73238ef92..f2d14052d625 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1599,20 +1599,20 @@
   "repo": "xenodium/acp.el",
   "unstable": {
    "version": [
-    20260320,
-    8
+    20260325,
+    1158
    ],
-   "commit": "863f2d62c4b4da8b229581be42d490a7403b2eb1",
-   "sha256": "08918qmpn21rjpfiajvbax3a1zglyirc2dmg2sr2152hz1lmpf95"
+   "commit": "c32fbf8df34ed0095853a8cf55dc783e68b67d90",
+   "sha256": "0hr1176sy8xrx6wkqadmvwdjm1sv7aq8ddrw8h3ha6sn74glx8ws"
   },
   "stable": {
    "version": [
     0,
     11,
-    2
+    3
    ],
-   "commit": "9737a9678a658a3289229d7d37459c84db1eef24",
-   "sha256": "1l3zjsfzwz6iy6lk4pq0385ycppwk5cdxk0is1kllysx084kfw9z"
+   "commit": "c32fbf8df34ed0095853a8cf55dc783e68b67d90",
+   "sha256": "0hr1176sy8xrx6wkqadmvwdjm1sv7aq8ddrw8h3ha6sn74glx8ws"
   }
  },
  {
@@ -1969,14 +1969,14 @@
   "repo": "minad/affe",
   "unstable": {
    "version": [
-    20260104,
-    1058
+    20260322,
+    19
    ],
    "deps": [
     "consult"
    ],
-   "commit": "295e2fb26a2de66e13c0f8414d1ada5b090a1011",
-   "sha256": "0mq4hf7mflb42nq40p2d5dfmrjbzhihc3gbv63ys9f5icmi07f6j"
+   "commit": "6e06b8efcd5b57160ba267e42cbf3b982a4b89a1",
+   "sha256": "1bm3fcmr8kspd09qzvxfklblapm1p3z7p9div651450pbwn0ccnx"
   },
   "stable": {
    "version": [
@@ -2152,15 +2152,15 @@
   "repo": "xenodium/agent-shell",
   "unstable": {
    "version": [
-    20260319,
-    2358
+    20260408,
+    1635
    ],
    "deps": [
     "acp",
     "shell-maker"
    ],
-   "commit": "62f12d077522d1f80f5b06bf28a31d292ec24a3d",
-   "sha256": "1cad2s21jfia9smm7m5avgrggxx312vw5cakpi1f44hbbf2c36ya"
+   "commit": "7f106a355295d6c0fde5cd589cf566df7850463f",
+   "sha256": "1s1v7jd39jjml9al3vmjrpigg64vy4b9x3y450bhm7gfx59jgj0s"
   },
   "stable": {
    "version": [
@@ -2319,27 +2319,27 @@
   "repo": "tninja/ai-code-interface.el",
   "unstable": {
    "version": [
-    20260319,
-    424
+    20260410,
+    1636
    ],
    "deps": [
     "magit",
     "transient"
    ],
-   "commit": "e275cf8d8e50c6e59cb93e5c77b9930d6a8687e2",
-   "sha256": "1x85scg4v850mcn72hai12lyd5xfw53xjx3pm4iyn8ah9adx31y9"
+   "commit": "7f3f558eb81b724f4f1f0a6bc59a699f4aa890a5",
+   "sha256": "1w9swqy7yqx7dlcs3yf54v43flsmzrq222dqlwc9rq88rf1q8mql"
   },
   "stable": {
    "version": [
     1,
-    60
+    68
    ],
    "deps": [
     "magit",
     "transient"
    ],
-   "commit": "3fb1dede39667578deac3728af3b831989904604",
-   "sha256": "1b4xlil1xs3xd1ips1yxwsdkx9rmjxzglsrdv4c72941kax18npx"
+   "commit": "a15f64f697604818a3c769a6034dde8d13f6f89d",
+   "sha256": "1p9dhg7q16ynsyvx2f2c14b37cvi59hrvj9sc7c664zv7vmf60br"
   }
  },
  {
@@ -2696,26 +2696,26 @@
   "repo": "cpitclaudel/alectryon",
   "unstable": {
    "version": [
-    20220925,
-    2236
+    20260406,
+    2342
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "8a1f3054c97fc86d628413800cfef75577c43485",
-   "sha256": "11nsa1jh3d3q848hdx8qrqkk427pilldkai119plv3rnmf2sqckc"
+   "commit": "86bac4eae28c2d6f27859a4ca8821a374e8b1c4f",
+   "sha256": "1gfsrr9w2xj0synd9i0xzrrva7k6ngdf53j4aidh66wg75iihws1"
   },
   "stable": {
    "version": [
-    1,
-    4,
+    2,
+    0,
     0
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "bddc1dc5757bd6ef308f21ed70811281a2ad5298",
-   "sha256": "1vpsddfjxpvylq70r7ip6c0iaqn10jdkxmwd93r1zzkxg30hzsf3"
+   "commit": "86bac4eae28c2d6f27859a4ca8821a374e8b1c4f",
+   "sha256": "1gfsrr9w2xj0synd9i0xzrrva7k6ngdf53j4aidh66wg75iihws1"
   }
  },
  {
@@ -3417,6 +3417,21 @@
    "sha256": "02g9xh6gj99vkdjjj7v6xm6wk46j0r003bgg7ag31wjgqli218ms"
   }
  },
+ {
+  "ename": "ancient-theme",
+  "commit": "b974e50830ca81cb89cb826a29d839d924b96243",
+  "sha256": "1lp6d0wxrcvhkc0xmji6wwrxygl5cy147md0ql3gn1cs2lnn1dhg",
+  "fetcher": "github",
+  "repo": "ThomasBestvina/ancient-theme",
+  "unstable": {
+   "version": [
+    20260322,
+    1856
+   ],
+   "commit": "6b5c5a016a8460739215aac8eeb16be9fa357b4e",
+   "sha256": "16npch74pwym08cw6zrpfy1lh7wi4pz24s1bpvflcyp7k9rs6qis"
+  }
+ },
  {
   "ename": "android-env",
   "commit": "570ad0e94736d9fd16f3909bcfa928a9153ea703",
@@ -3521,6 +3536,38 @@
    "sha256": "0h9i0iimanbvhbqy0cj9na335rs961pvhxjj4k8y53qc73xm102a"
   }
  },
+ {
+  "ename": "anju",
+  "commit": "662983934895b5fbfdf8ea914f493d88d8defa6d",
+  "sha256": "1ndmmkdrd8c3z1fj69b371myg7mzjv6p7vi15kmdnavqfqd1zmjs",
+  "fetcher": "github",
+  "repo": "kickingvegas/anju",
+  "unstable": {
+   "version": [
+    20260405,
+    131
+   ],
+   "deps": [
+    "casual",
+    "markdown-mode"
+   ],
+   "commit": "9b50c67292189b599dcb17108f93be520caa5647",
+   "sha256": "1da3fq3085pp14rryq9cxc71gwyi2wipfwml361zalx54gpdbk3j"
+  },
+  "stable": {
+   "version": [
+    1,
+    1,
+    0
+   ],
+   "deps": [
+    "casual",
+    "markdown-mode"
+   ],
+   "commit": "9b50c67292189b599dcb17108f93be520caa5647",
+   "sha256": "1da3fq3085pp14rryq9cxc71gwyi2wipfwml361zalx54gpdbk3j"
+  }
+ },
  {
   "ename": "anki-connect",
   "commit": "1f2c391b543a6b98b9f171f8638c003737424e52",
@@ -4894,6 +4941,21 @@
    "sha256": "09vhgczs3xx23srdqjnnxw9vqhrnjy5w04dl9hp22jvbd1z1nzbc"
   }
  },
+ {
+  "ename": "async-http-queue",
+  "commit": "38c2f8a131c9dfa64f6d33be42c4943d46eb46cc",
+  "sha256": "0m4injn63az0sq9j3n3j5cfcyj7763a1wwhp3n2lzqaa18gpvrq6",
+  "fetcher": "git",
+  "url": "https://git.andros.dev/andros/async-http-queue-el.git",
+  "unstable": {
+   "version": [
+    20260316,
+    755
+   ],
+   "commit": "bd37342372a0b24ce0d54e9dad8070af997b0a0b",
+   "sha256": "158lp1pbz76iqgay0n9xi4xmv6y8b4cxxvf3as6k3mr4hswm6xw0"
+  }
+ },
  {
   "ename": "async-job-queue",
   "commit": "010fc656a718ea3524aa84d7fa11969ee214979d",
@@ -6549,27 +6611,27 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20260218,
-    624
+    20260404,
+    2302
    ],
    "deps": [
     "avy",
     "embark"
    ],
-   "commit": "0bdfd38d281d6375e6e675ce6f1bd597a9e3b136",
-   "sha256": "0m9y2wraapi744fg7y6cgz6y2gx0xzaglnxqalynz44ca9z6m6y4"
+   "commit": "27de48004242e98586b9c9661fdb6912f26fe70f",
+   "sha256": "1y97kibzz36wrzcjv997qp5pliikda0dhsm9461pin3q5gv8y6kq"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
    "deps": [
     "avy",
     "embark"
    ],
-   "commit": "195add1f1ccd1059472c9df7334c97c4d155425e",
-   "sha256": "1361jvwr3wjbpmq6dfkrhhhv9vrmqpkp1j18syp311g6h8hzi3hg"
+   "commit": "27de48004242e98586b9c9661fdb6912f26fe70f",
+   "sha256": "1y97kibzz36wrzcjv997qp5pliikda0dhsm9461pin3q5gv8y6kq"
   }
  },
  {
@@ -7460,11 +7522,11 @@
   "repo": "bazelbuild/emacs-bazel-mode",
   "unstable": {
    "version": [
-    20230919,
-    1445
+    20260402,
+    1058
    ],
-   "commit": "769b30dc18282564d614d7044195b5a0c1a0a5f3",
-   "sha256": "047hwlfifnnp2iagf3jjh5hqqxsadkwqxphcnx98gf8kb19pl85f"
+   "commit": "7cf45ca39ec415373db2a86134e43aaa5fbf236b",
+   "sha256": "1v8hs6kpnkwsxssrf8m3alhb3cknhjihg98h7xaxf55m6wi13pbc"
   }
  },
  {
@@ -8117,20 +8179,20 @@
   "repo": "kristjoc/bible-gateway",
   "unstable": {
    "version": [
-    20260310,
-    1314
+    20260404,
+    2018
    ],
-   "commit": "0279e0a9026566b31d8bea71d1f46b12cb1ffc2b",
-   "sha256": "1g848vdlsxrls4pl4waf16c64jgkv7r3c0yyvpkx0yhlcjf3dx5c"
+   "commit": "dcae05a4a3bae4d07cb6d7144f54d14651c56f61",
+   "sha256": "1lnrl70qzx5c9j08gisyd1mzxm86wz6s2vimsk0c08z7kn58yhdb"
   },
   "stable": {
    "version": [
     1,
     6,
-    2
+    4
    ],
-   "commit": "0279e0a9026566b31d8bea71d1f46b12cb1ffc2b",
-   "sha256": "1g848vdlsxrls4pl4waf16c64jgkv7r3c0yyvpkx0yhlcjf3dx5c"
+   "commit": "fdca45e4f84c7743b4a57c3318114fa987fafb95",
+   "sha256": "1lbfig3sz9n5lhw29p1q3c2rl4b1y9q47lgf3wpwca4hmdlz0zgk"
   }
  },
  {
@@ -8356,11 +8418,11 @@
   "repo": "plantarum/bibtex-utils",
   "unstable": {
    "version": [
-    20190703,
-    2117
+    20260323,
+    1346
    ],
-   "commit": "26a8f0909b6adbf545a2b5e57ce7f779bf7a65af",
-   "sha256": "19p9v49j7yq41wifw34nwxhqnv18zjqzy6z8xbwm1j7fn78lafk3"
+   "commit": "1b25796ac9e6546b46daea861f1bf3d3031cebca",
+   "sha256": "0ghna8v0nb9vrh6251yzqcqlc1x3qilwg2y5g4qpqipkh1aqnhkd"
   }
  },
  {
@@ -8459,25 +8521,25 @@
   "repo": "davep/binclock.el",
   "unstable": {
    "version": [
-    20170802,
-    1116
+    20260401,
+    1252
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "87042230d7f3fe3e9a77fae0dbab7d8f7e7794ad",
-   "sha256": "0bbcn3aif3qvmgbga7znivcbgn1n79278x7xvbha52zpj584xp8d"
+   "commit": "aac5a907be45d4b1225188440f4bc7c5dcae68f7",
+   "sha256": "132sjw106n4pagwh76nyh0w77ndbfvw4n1yji4b4hwi6mallapfy"
   },
   "stable": {
    "version": [
     1,
-    11
+    12
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "b964e437311e5406a31c0ec7038b3bf1fd02b876",
-   "sha256": "0ljxb70vx7x0yn8y1ilf4phk0hamprl43dh23fm3njqqgw60hzbk"
+   "commit": "aac5a907be45d4b1225188440f4bc7c5dcae68f7",
+   "sha256": "132sjw106n4pagwh76nyh0w77ndbfvw4n1yji4b4hwi6mallapfy"
   }
  },
  {
@@ -9196,11 +9258,11 @@
   "repo": "joodland/bm",
   "unstable": {
    "version": [
-    20250603,
-    2137
+    20260325,
+    2238
    ],
-   "commit": "1fefbc46d10d5398ecca93aa18ef1af3fc1f44b4",
-   "sha256": "0298hjdgx03y028pql6z3jcym47ji10hv66zydn1kicsjds0r45l"
+   "commit": "7517b7812629b6bd4900ef5c2946121a4835dc0e",
+   "sha256": "1sqhkfirg02jqhnlhbm0wkmdnrzf184nwdziqqbjkcw3ikplckmg"
   },
   "stable": {
    "version": [
@@ -9565,28 +9627,28 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20260315,
-    2118
+    20260401,
+    1217
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "6fbd5c4e899f377a869c20853bf7a29c0d18d281",
-   "sha256": "1np98dd6z266cqkfrvaii86cpw5lsa95x7b8p7l1fgl8079mw9p5"
+   "commit": "8d0e26e6c16c1e503785b3e6b62a9a6d55b4e472",
+   "sha256": "094ykn4niknciqy71v74ry70imj6xri6wrm477yavwanzdr4b2rc"
   },
   "stable": {
    "version": [
     4,
     4,
-    2
+    3
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "e396a38138a3c991d34b6ab90eada83c3123536e",
-   "sha256": "00zkwjxkiypj20q1m4yqp9nf81f93js46cv2xkmx7lj7ldyg2cfc"
+   "commit": "8d0e26e6c16c1e503785b3e6b62a9a6d55b4e472",
+   "sha256": "094ykn4niknciqy71v74ry70imj6xri6wrm477yavwanzdr4b2rc"
   }
  },
  {
@@ -10384,20 +10446,20 @@
   "repo": "jamescherti/buffer-terminator.el",
   "unstable": {
    "version": [
-    20260319,
-    2104
+    20260404,
+    1551
    ],
-   "commit": "a362eea9699a54d7c64c9d83a8b17c0218b6d17e",
-   "sha256": "00c9bsfqacn408xyh51izx1ilqd5zdwagczpk88qh4dn4lzbm9gc"
+   "commit": "19ff0cc0096ceed961e2a4ea95124cd3a38ce966",
+   "sha256": "1y9398p87sl2gxkg1qyk0vam7s9rja2vx3zgzrliipc26s4rvx75"
   },
   "stable": {
    "version": [
     1,
     2,
-    1
+    4
    ],
-   "commit": "a362eea9699a54d7c64c9d83a8b17c0218b6d17e",
-   "sha256": "00c9bsfqacn408xyh51izx1ilqd5zdwagczpk88qh4dn4lzbm9gc"
+   "commit": "f4f3733863e90dcf90e2d6b3cdbdf67d036f37ad",
+   "sha256": "08cyrvz9bnf3s1b99zamyi77jvlcy7fq8wkj962bk19ykwqf3dbn"
   }
  },
  {
@@ -10501,11 +10563,11 @@
   "repo": "jamescherti/bufferfile.el",
   "unstable": {
    "version": [
-    20260314,
-    1907
+    20260401,
+    233
    ],
-   "commit": "9130b90849f3c8f0f77918ba06c18cb144d93afa",
-   "sha256": "05vjrvr0nl08asj7avixinyzwx9axk1ydkxfqn0pfnq8j09slciz"
+   "commit": "05b893762ede97f59923684868a4ba26e82c4f75",
+   "sha256": "1py13x9bdmxjs1j1awplqpvvq6gd7c7b8vxxvm1n0lvpggb2sgqh"
   },
   "stable": {
    "version": [
@@ -10841,19 +10903,19 @@
   "repo": "jorgenschaefer/emacs-buttercup",
   "unstable": {
    "version": [
-    20250801,
-    1
+    20260409,
+    2354
    ],
-   "commit": "cc5a2ab7c7f18aaaf525fac61fe59bae5ad018dd",
-   "sha256": "09n8skr5wi8bs7x81d5bi6z89dd8s1zi9a5f4r2qadaz69slncxq"
+   "commit": "7baf9e5a60f201542309238d77aa6bb35bd77ec0",
+   "sha256": "0gvxlwhzz8ghfhx47n10k57jdaawjmnfwiywdp5m4jhxzn9i4sg2"
   },
   "stable": {
    "version": [
     1,
-    38
+    39
    ],
-   "commit": "cc5a2ab7c7f18aaaf525fac61fe59bae5ad018dd",
-   "sha256": "09n8skr5wi8bs7x81d5bi6z89dd8s1zi9a5f4r2qadaz69slncxq"
+   "commit": "7baf9e5a60f201542309238d77aa6bb35bd77ec0",
+   "sha256": "0gvxlwhzz8ghfhx47n10k57jdaawjmnfwiywdp5m4jhxzn9i4sg2"
   }
  },
  {
@@ -11552,20 +11614,20 @@
   "repo": "kickingvegas/calle24",
   "unstable": {
    "version": [
-    20251111,
-    1755
+    20260326,
+    1749
    ],
-   "commit": "a0b3ff3333fcc44f332ea0e3e04d0392bec2991e",
-   "sha256": "0yj7q7539b958k4c2d642vmmxg498npw9y80sl5bnlnwvrnli3qn"
+   "commit": "1ebc385496a600ee492df4abd55cbf7b899145d5",
+   "sha256": "06cbdpysya1kkh3g0cjih5k88al30xc8jcr2arslmdn4zn50ifcm"
   },
   "stable": {
    "version": [
     1,
     1,
-    2
+    3
    ],
-   "commit": "a0b3ff3333fcc44f332ea0e3e04d0392bec2991e",
-   "sha256": "0yj7q7539b958k4c2d642vmmxg498npw9y80sl5bnlnwvrnli3qn"
+   "commit": "1ebc385496a600ee492df4abd55cbf7b899145d5",
+   "sha256": "06cbdpysya1kkh3g0cjih5k88al30xc8jcr2arslmdn4zn50ifcm"
   }
  },
  {
@@ -12007,28 +12069,28 @@
   "repo": "kickingvegas/casual",
   "unstable": {
    "version": [
-    20260303,
-    11
+    20260406,
+    2338
    ],
    "deps": [
     "csv-mode",
     "transient"
    ],
-   "commit": "0b04ad703efad2a53a3c756c02784e819d0f8b4e",
-   "sha256": "1nf1n921bml896n2r9jxgin4aha21lj7nh5b9xalzxw16wwswx72"
+   "commit": "81e032d24c46159cc98ec5248e48ee3659025ad0",
+   "sha256": "1hcpjb33mzqhwkzcsad1nkfp1gr4jd226l8x1fglaynz0a4dkad8"
   },
   "stable": {
    "version": [
     2,
-    14,
-    3
+    15,
+    0
    ],
    "deps": [
     "csv-mode",
     "transient"
    ],
-   "commit": "0b04ad703efad2a53a3c756c02784e819d0f8b4e",
-   "sha256": "1nf1n921bml896n2r9jxgin4aha21lj7nh5b9xalzxw16wwswx72"
+   "commit": "81e032d24c46159cc98ec5248e48ee3659025ad0",
+   "sha256": "1hcpjb33mzqhwkzcsad1nkfp1gr4jd226l8x1fglaynz0a4dkad8"
   }
  },
  {
@@ -12161,11 +12223,11 @@
   "repo": "catppuccin/emacs",
   "unstable": {
    "version": [
-    20260308,
-    1954
+    20260406,
+    30
    ],
-   "commit": "fe6ed3d4e785d4b2bd484ae533439bea30592a4f",
-   "sha256": "0wak6f00kg94qs7cg17ay4fy9z7aachxkxgy50r03gzp3zafdg7v"
+   "commit": "7435adc7f81eaf3b1b254fd2156ff3abd7a171c4",
+   "sha256": "09jj6qxll7m092yx8lxbliw6zgd0bnl6b64k8n7y5wbzij0lg8mh"
   },
   "stable": {
    "version": [
@@ -12259,11 +12321,11 @@
   "repo": "skk-dev/ddskk",
   "unstable": {
    "version": [
-    20210501,
-    820
+    20260322,
+    1316
    ],
-   "commit": "36fb9f7e527f975d333887fd0cca4d611ae1ab23",
-   "sha256": "19wbzh9xclimpxi5cwb1w8gf9n20sb96mv0ybx7pxys4vdnrd3c0"
+   "commit": "29a290bb62fa58bd8aad330c54049b7a7ac8449a",
+   "sha256": "1snp8ypgbp8xi9gdhs09h1nz4lpwiibq03d54qf86vlry0v6ch3r"
   }
  },
  {
@@ -13611,8 +13673,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20260312,
-    626
+    20260402,
+    444
    ],
    "deps": [
     "clojure-mode",
@@ -13624,8 +13686,8 @@
     "spinner",
     "transient"
    ],
-   "commit": "edd8177c44550191d9e5f391b77ac9de01371bec",
-   "sha256": "1452hfg4lhdsq92x8pzpda38d320x0fgwpf2n9h8j93ynxmmm7g4"
+   "commit": "a569a5ffd9959b3e7a3ada57884b5c00530cbcb3",
+   "sha256": "0giwj6bpmbqbxzhlnfxrq7lyxl8cyri8j9xm19v9fvvrxy1glwgf"
   },
   "stable": {
    "version": [
@@ -13939,8 +14001,8 @@
   "repo": "emacs-citar/citar",
   "unstable": {
    "version": [
-    20251109,
-    1138
+    20260328,
+    1759
    ],
    "deps": [
     "citeproc",
@@ -13948,8 +14010,8 @@
     "org",
     "parsebib"
    ],
-   "commit": "dc7018eb36fb3540cb5b7fc526d6747144437eef",
-   "sha256": "1fbzm5ipsf6rjsq4jvrrv62dwfr30jkqqf5k62ba5l7yzqas4hsa"
+   "commit": "58df8b9b8af8a2636b28ed5c6005eddef7f579f7",
+   "sha256": "0b7gkik5p087hp08v40lll66sryy8yhnari5wqnkq984z1qwhsad"
   },
   "stable": {
    "version": [
@@ -14746,6 +14808,25 @@
    "sha256": "0sakkm3wqfwvn0d6d25szsa078smr751wvc90n0px0pghcl07ka8"
   }
  },
+ {
+  "ename": "clj-doc-browse",
+  "commit": "501bbeaeaac3c1e8844110f48ef76ccb13582c06",
+  "sha256": "0yy1v1fsj98q54hlk758ykzjlyqnpdxjacz1zr8jx7rrb7fkmfb9",
+  "fetcher": "github",
+  "repo": "dcj/clj-doc-browse-el",
+  "unstable": {
+   "version": [
+    20260329,
+    1912
+   ],
+   "deps": [
+    "cider",
+    "markdown-mode"
+   ],
+   "commit": "1409c55f8173720d8035e38f19ee0bd16f1c5ecf",
+   "sha256": "0jhb3n7zn60qc1phspp412j88mr6dz57s0rk3yv7v400m5a7n2dx"
+  }
+ },
  {
   "ename": "clj-refactor",
   "commit": "e608f40d00a3b2a80a6997da00e7d04f76d8ef0d",
@@ -14754,8 +14835,8 @@
   "repo": "clojure-emacs/clj-refactor.el",
   "unstable": {
    "version": [
-    20250514,
-    1903
+    20260403,
+    830
    ],
    "deps": [
     "cider",
@@ -14765,11 +14846,10 @@
     "multiple-cursors",
     "paredit",
     "parseedn",
-    "seq",
     "yasnippet"
    ],
-   "commit": "362cb46bf808dc42d2aaf022afe93048439680c4",
-   "sha256": "09s9jav8xsgxqj5lkdl9nkbb0bbgz96qjpp7az197wckxsqrs26x"
+   "commit": "39c9688c79e1d00965621d04c04fe1ddde4b571f",
+   "sha256": "1im1l9910asx9bvgcdrrznmrm52kb9jrgkicb3jmplbvay2xyxzv"
   },
   "stable": {
    "version": [
@@ -15083,20 +15163,20 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20260318,
-    1740
+    20260325,
+    811
    ],
-   "commit": "9b6098e276f16a8f57dada1a4f93016df9409314",
-   "sha256": "09g6syjfprm1y0izm5s466p7wqzbyvi5rp2l54fl34lxa6bjhly8"
+   "commit": "9146525680b29a0c6b72a1126d075b54f8066710",
+   "sha256": "1nl51qmm50n2l4wmwbm35lhpjy3k56nji2ncb9iz67hlivncvb5h"
   },
   "stable": {
    "version": [
     5,
-    22,
+    23,
     0
    ],
-   "commit": "6314697ed8042db9341a11d1a330c305a3c36f37",
-   "sha256": "134hqp438x6mnxhxnz4dbx1939101mb3ky3zh4h98jq6swd74zhl"
+   "commit": "9146525680b29a0c6b72a1126d075b54f8066710",
+   "sha256": "1nl51qmm50n2l4wmwbm35lhpjy3k56nji2ncb9iz67hlivncvb5h"
   }
  },
  {
@@ -15107,26 +15187,26 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20260303,
-    2116
+    20260325,
+    811
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "6314697ed8042db9341a11d1a330c305a3c36f37",
-   "sha256": "134hqp438x6mnxhxnz4dbx1939101mb3ky3zh4h98jq6swd74zhl"
+   "commit": "9146525680b29a0c6b72a1126d075b54f8066710",
+   "sha256": "1nl51qmm50n2l4wmwbm35lhpjy3k56nji2ncb9iz67hlivncvb5h"
   },
   "stable": {
    "version": [
     5,
-    22,
+    23,
     0
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "6314697ed8042db9341a11d1a330c305a3c36f37",
-   "sha256": "134hqp438x6mnxhxnz4dbx1939101mb3ky3zh4h98jq6swd74zhl"
+   "commit": "9146525680b29a0c6b72a1126d075b54f8066710",
+   "sha256": "1nl51qmm50n2l4wmwbm35lhpjy3k56nji2ncb9iz67hlivncvb5h"
   }
  },
  {
@@ -15200,11 +15280,11 @@
   "repo": "clojure-emacs/clojure-ts-mode",
   "unstable": {
    "version": [
-    20260317,
-    731
+    20260325,
+    2107
    ],
-   "commit": "54fda4909344f0deed0f60d7a845caab74b22054",
-   "sha256": "1768x5bag27y0lm375hibz64dxwazh422c4lhqrsfkv9admkxvxr"
+   "commit": "ba6de87b0acb5aa5483f6012611b30f6bf0414f3",
+   "sha256": "0bqcw4ljvnks5ngbv6rr01c4v2chxr5g7f7h0y34cyklcrv50yyp"
   },
   "stable": {
    "version": [
@@ -15455,20 +15535,20 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20260317,
-    1329
+    20260327,
+    1308
    ],
-   "commit": "84aeddb4ea8211e0e9321789a7c8a75ee236f7b9",
-   "sha256": "0jrsfx40g7ngvj9h76p66jsrpk8ps6081a0dm1qzkwy23zgwi9zx"
+   "commit": "3a7d797d5b217e4cf375135831a6424c09df7d29",
+   "sha256": "0lm6y4fwly1j68njpj8g1x4am5w9sllrd8nmd6a07cjx8crbf2fl"
   },
   "stable": {
    "version": [
     4,
     3,
-    0
+    1
    ],
-   "commit": "84aeddb4ea8211e0e9321789a7c8a75ee236f7b9",
-   "sha256": "0jrsfx40g7ngvj9h76p66jsrpk8ps6081a0dm1qzkwy23zgwi9zx"
+   "commit": "3a7d797d5b217e4cf375135831a6424c09df7d29",
+   "sha256": "0lm6y4fwly1j68njpj8g1x4am5w9sllrd8nmd6a07cjx8crbf2fl"
   }
  },
  {
@@ -16309,14 +16389,14 @@
   "repo": "NicholasBHubbard/comint-histories",
   "unstable": {
    "version": [
-    20260205,
-    106
+    20260330,
+    1650
    ],
    "deps": [
     "f"
    ],
-   "commit": "12cd14d64d7396def51397ca1f0756357afd41f3",
-   "sha256": "0ywnahzm0lvlz5z4yd43zi1m4bfmfsdnh85ainf106chwc5nl0p5"
+   "commit": "da9dddafa825a40cd1e25261bb088701c08a80d8",
+   "sha256": "0j64ia11p7jlxvkyvjn3bls03qpin2j5amg7liy7fzc17hpjx5iy"
   }
  },
  {
@@ -16624,11 +16704,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20260220,
-    156
+    20260331,
+    245
    ],
-   "commit": "42d3897308a992cd2268ba2d4e2ec013fc6c961e",
-   "sha256": "18l5r52hsw3w7wmpzvrcy542s541z7s8f3ma9hy186l4p22hwziv"
+   "commit": "59626254bbac187fc2b8d7a189aca90976ab36a8",
+   "sha256": "13dd87hcad91y5ay6gxrzkn98d5h90ib4k7nsfkzf955rdpxqvrr"
   },
   "stable": {
    "version": [
@@ -17157,16 +17237,16 @@
   "repo": "pkryger/company-forge.el",
   "unstable": {
    "version": [
-    20251217,
-    942
+    20260408,
+    1038
    ],
    "deps": [
     "company",
     "forge",
     "ghub"
    ],
-   "commit": "690410aff610b55dac4b43d02c8f549803d46e7a",
-   "sha256": "16yqd2jz4i9zf5zjyjp1n5xgb0vw67ck34ihhf4ki071i9zpghiy"
+   "commit": "e8329706023daac8fa047623cf87979f5d4b9f12",
+   "sha256": "0s0zvyggs6365kqfzrxl9ri70c0kqi6vq7wj56jy1faaxrrm3fvw"
   }
  },
  {
@@ -18514,6 +18594,30 @@
    "sha256": "07l495vv3by6r62i48jbfyr5pp1p6896cz25gkc7p3xqwrhi2min"
   }
  },
+ {
+  "ename": "compilation-history",
+  "commit": "8d44a7e1b1639dcfd28efa8e863dc0d3398ad3a7",
+  "sha256": "0vnk5zvjjajh21ywa9dhbhl0cs5yvnjngppd2ifr44v86wl4arrn",
+  "fetcher": "github",
+  "repo": "djgoku/compilation-history",
+  "unstable": {
+   "version": [
+    20260401,
+    547
+   ],
+   "commit": "dba6568dc2c56131d811ff951855e6fb69447ed8",
+   "sha256": "1pbiz3bjfflz4yj9p40kwf1sax98fc2ya6a034fvkrlwyg6vrivv"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    6
+   ],
+   "commit": "dba6568dc2c56131d811ff951855e6fb69447ed8",
+   "sha256": "1pbiz3bjfflz4yj9p40kwf1sax98fc2ya6a034fvkrlwyg6vrivv"
+  }
+ },
  {
   "ename": "compile-angel",
   "commit": "6b476137c3d87eaaa96a0884d7a3db3cfea9e7d3",
@@ -18522,20 +18626,20 @@
   "repo": "jamescherti/compile-angel.el",
   "unstable": {
    "version": [
-    20260320,
-    121
+    20260326,
+    1633
    ],
-   "commit": "ebb50b50122ff373e850e7f95b1873e7a4a19f85",
-   "sha256": "02lasff691gx0kykamqkfv9rn9agz22446q32ws5qvz4qr6nh6ph"
+   "commit": "520e516fb794336ddaef4a4e7b02e3e9d60eda04",
+   "sha256": "18bhhsw8qfj4rx6fmvr3cp419pw5yn5lfvdwdi8dcczi8bf1f7dh"
   },
   "stable": {
    "version": [
     1,
-    1,
-    3
+    2,
+    0
    ],
-   "commit": "95a0d01dc9c6eeac5023465fadf8ab82726df097",
-   "sha256": "0c5n6qwjjv3wn2cdmh31zgpwzz3vkdq2jmzyals7h2ag1s7cxq4r"
+   "commit": "520e516fb794336ddaef4a4e7b02e3e9d60eda04",
+   "sha256": "18bhhsw8qfj4rx6fmvr3cp419pw5yn5lfvdwdi8dcczi8bf1f7dh"
   }
  },
  {
@@ -18658,8 +18762,8 @@
   "repo": "mkcms/compiler-explorer.el",
   "unstable": {
    "version": [
-    20260203,
-    2217
+    20260325,
+    2318
    ],
    "deps": [
     "eldoc",
@@ -18667,13 +18771,13 @@
     "plz",
     "seq"
    ],
-   "commit": "269bd9d9d2cbc45c10b5f91f988dc39bf783a68d",
-   "sha256": "0l76y2vv16bf4ay68pmrgypcq7sxnmk4sgdhili96bqy8jxc4ryp"
+   "commit": "e26a4dac90ca2ceed26b77470bdbea097e877aa4",
+   "sha256": "0dlqrv39d99x53mwsdq3rlldz15qdp1ifc99bppiw5kkbp8p4v5w"
   },
   "stable": {
    "version": [
     0,
-    8,
+    9,
     0
    ],
    "deps": [
@@ -18682,8 +18786,8 @@
     "plz",
     "seq"
    ],
-   "commit": "b2ea96c2989a953aca02ccfc966877fb6c538521",
-   "sha256": "1vg9x8rg2p58dkg09gxf7lmw1fsd9qrhkjamj4q1fzdxkxhskg9p"
+   "commit": "e26a4dac90ca2ceed26b77470bdbea097e877aa4",
+   "sha256": "0dlqrv39d99x53mwsdq3rlldz15qdp1ifc99bppiw5kkbp8p4v5w"
   }
  },
  {
@@ -19081,14 +19185,14 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20260309,
-    1542
+    20260407,
+    1530
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f8c2ef57e83af3d45e345e5c14089f2f9973682b",
-   "sha256": "0la70jnf14aqaa23ym5phamjay4l4fy3vmizplljli63q8jf89qk"
+   "commit": "20476c690ce3ecd45460011ce6b03fd58a642181",
+   "sha256": "1sxp7yly3kslbx5lm65k64hcjbzgryzp0nalqnjjk2liarqwyr8c"
   },
   "stable": {
    "version": [
@@ -19335,15 +19439,15 @@
   "repo": "minad/consult-flycheck",
   "unstable": {
    "version": [
-    20260117,
-    1654
+    20260322,
+    16
    ],
    "deps": [
     "consult",
     "flycheck"
    ],
-   "commit": "9fe96c4b75c8566170ad41a04c3849d2e2606104",
-   "sha256": "0ga6mqskgmq979nj6ri89x85chcfw0pxhx2vz1xgssz10hwpbla9"
+   "commit": "21c74a96e787606f8572453b17f6912c3755be42",
+   "sha256": "1sxkyxqkgxcysqyapjsylwanas419wz8y59q9prdld0sm57npjsa"
   },
   "stable": {
    "version": [
@@ -19898,6 +20002,36 @@
    "sha256": "0dsd12kj7blnd6mhs3kgww5x4bz7xl8qbj2xg3xra8jgdic03njk"
   }
  },
+ {
+  "ename": "consult-symbol",
+  "commit": "02251220a6f554043df2d9937d5a9ad8cc61a605",
+  "sha256": "0lr2f81gk7pk804y36162bxk8wzm606vgsxrz0y85rf6j9rrki08",
+  "fetcher": "github",
+  "repo": "danielfleischer/consult-symbol",
+  "unstable": {
+   "version": [
+    20260321,
+    1545
+   ],
+   "deps": [
+    "consult"
+   ],
+   "commit": "61a98d6fb80fbda6b2b90b892c80675f5852adcc",
+   "sha256": "15ismzkharzflzvsahm2zqqd76xjlfwbj4j2bc2z9a5p5g7qysd0"
+  },
+  "stable": {
+   "version": [
+    0,
+    4,
+    1
+   ],
+   "deps": [
+    "consult"
+   ],
+   "commit": "61a98d6fb80fbda6b2b90b892c80675f5852adcc",
+   "sha256": "15ismzkharzflzvsahm2zqqd76xjlfwbj4j2bc2z9a5p5g7qysd0"
+  }
+ },
  {
   "ename": "consult-tex",
   "commit": "f102e1c21efddc3cacd1b37726e365f717c3c708",
@@ -20188,8 +20322,8 @@
   "repo": "copilot-emacs/copilot.el",
   "unstable": {
    "version": [
-    20260316,
-    2135
+    20260331,
+    713
    ],
    "deps": [
     "compat",
@@ -20197,8 +20331,8 @@
     "jsonrpc",
     "track-changes"
    ],
-   "commit": "c8c06efaa508569e13d7191882ae33435bb14543",
-   "sha256": "1xvhfwgddms0cxhi9pn75vb6qsd6gqfv8s59xjk9ilh57nvwzqfn"
+   "commit": "ab5c58bc969f52f6d75e972658f2c3381c70b4fa",
+   "sha256": "1glqr4x7r2f0wgcn0mbcvphdidirpnq1b771ig5ly4s3zaxnqxl5"
   },
   "stable": {
    "version": [
@@ -20224,8 +20358,8 @@
   "repo": "chep/copilot-chat.el",
   "unstable": {
    "version": [
-    20260316,
-    846
+    20260401,
+    836
    ],
    "deps": [
     "aio",
@@ -20237,8 +20371,8 @@
     "shell-maker",
     "transient"
    ],
-   "commit": "07aa0bce626da5fa656f14474d24b4d01dce7091",
-   "sha256": "0cbl5sw6psyiqrk12h9i2gl2iavi0cday5f0yz1y6dak0nbn88p8"
+   "commit": "444c7a5114ba483c3c37fb95ea2888c5539fc9c8",
+   "sha256": "1dd2mgwk1bcz4l2mx57fhvyk2pc6b40kpd9kp042m00l4jfdwgfs"
   },
   "stable": {
    "version": [
@@ -20491,6 +20625,38 @@
    "sha256": "0f4wi8aq3yfykxfza4y4c5yhcs50cs3gpfj0qrmvfq9hvkhzj52w"
   }
  },
+ {
+  "ename": "corg",
+  "commit": "6909d0c82e7db6aeaef62ae70ab124ab871cb769",
+  "sha256": "1vw9vfp7gr9fddlb87arqv4nfa5k5m6migz6dvmw78qms2q3wcc5",
+  "fetcher": "github",
+  "repo": "isamert/corg.el",
+  "unstable": {
+   "version": [
+    20260406,
+    1951
+   ],
+   "deps": [
+    "compat",
+    "s"
+   ],
+   "commit": "0eeb4255b0c47a1e3c46513ae3fa2ffe749400b8",
+   "sha256": "03lpymssvbn4a31wli1rbx0hggxw965dx2q3adrn28n8mw240qyr"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    1
+   ],
+   "deps": [
+    "compat",
+    "s"
+   ],
+   "commit": "0eeb4255b0c47a1e3c46513ae3fa2ffe749400b8",
+   "sha256": "03lpymssvbn4a31wli1rbx0hggxw965dx2q3adrn28n8mw240qyr"
+  }
+ },
  {
   "ename": "corral",
   "commit": "7b0d7e326f0401de0488b77d39af7bd7b8e8fdd4",
@@ -20836,14 +21002,14 @@
   "stable": {
    "version": [
     1,
-    10,
-    1
+    11,
+    0
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "05d364b556aadcfe49df727c0729abc3f0c14372",
-   "sha256": "1v77lpp0nij1rjg2k9wj42kqk7xqg1dzs9vmadha6f2j8j6375m8"
+   "commit": "292fe179ccfc4a194e1a362d2929280bdf6e76b1",
+   "sha256": "1jd7hxf0np94fxzp0p9nrm2ql8j85zq6a0ivsq3xg4j6wm8bbjbh"
   }
  },
  {
@@ -22046,15 +22212,15 @@
   "repo": "neeasade/ct.el",
   "unstable": {
    "version": [
-    20260114,
-    1214
+    20260330,
+    1943
    ],
    "deps": [
     "dash",
     "hsluv"
    ],
-   "commit": "66fb78baf83525ca068c3ddd156ef0989a65bf9d",
-   "sha256": "0f7gcvphf23i7gghvybh3cgbam4dnm8cn57c4p1q1m0qbdimd9w7"
+   "commit": "d47271cc1b5ef55cf74a3e25ac45a187b36910d5",
+   "sha256": "17wm1hvxddwf6nhaiyjd4b2s5lakng74ikwrraqkxjbpyqwsk7ha"
   }
  },
  {
@@ -23043,11 +23209,11 @@
   "repo": "rails-to-cosmos/danneskjold-theme",
   "unstable": {
    "version": [
-    20260314,
-    2024
+    20260326,
+    915
    ],
-   "commit": "fc2dee1bb624f3eadaca9c5805ba6cf742b6ab13",
-   "sha256": "1c7ysa2gam6vzcppyphmlz859bj0n2b9wk8qxll9ljlp4b7k5hj2"
+   "commit": "e654c25d39af583f769e10cae99b55a76f63e53a",
+   "sha256": "0mqgccidm06mam1ymc251pgrlh1vvfh0ax5cbknwldqyds9c36y0"
   }
  },
  {
@@ -23371,11 +23537,11 @@
   "repo": "nameiwillforget/d-emacs",
   "unstable": {
    "version": [
-    20260315,
-    1520
+    20260408,
+    738
    ],
-   "commit": "2ab1d67a9970f4f410362921da2781e410d93290",
-   "sha256": "1ksrhk1fpx79avmv01fvirwf2mcpf82kqh4if6qrk3fjc5di68cg"
+   "commit": "c16b966e91a20472dda2f7d671c7b786eb5c1708",
+   "sha256": "04yqyxd0wn665zjngic8pxw14213cakmh0k6naq875pihiqj6v1k"
   }
  },
  {
@@ -23489,11 +23655,11 @@
   "repo": "emacs-dashboard/dashboard",
   "unstable": {
    "version": [
-    20260228,
-    1548
+    20260402,
+    436
    ],
-   "commit": "64494b6e5d9359586ba17efcebdea62f1992a808",
-   "sha256": "1slawz0vp42vv0p12i695ivxfx1kr3z2iglrxb5kbk16qjxn65kx"
+   "commit": "176d641a55543bda1f0c7506fb954702350c1857",
+   "sha256": "0s5b3z62l0zscbly0l3zqvkc5ar9q1hcl930h591l7x5vjsl86zl"
   },
   "stable": {
    "version": [
@@ -23897,27 +24063,27 @@
   "repo": "skk-dev/ddskk",
   "unstable": {
    "version": [
-    20241227,
-    2223
+    20260329,
+    1317
    ],
    "deps": [
     "ccc",
     "cdb"
    ],
-   "commit": "f81ed803e617ccd8175d4bf57a3062bc5ffe1945",
-   "sha256": "10kfgqgml8xg9jkghxzm0i4z2j6hjprkgqzgh1ac98m26lyczp9f"
+   "commit": "e8bf68b27021c29781dbfa6a8ef7b770565bdb5b",
+   "sha256": "1nxiska9s947lsspqs7c7f0f1ggjx0jpzpj7hmya38arf80yjzp1"
   },
   "stable": {
    "version": [
     17,
-    1
+    2
    ],
    "deps": [
     "ccc",
     "cdb"
    ],
-   "commit": "9aff088a6caf34aadc5a75476bba097e2c887f4a",
-   "sha256": "0rqphxakz49rl577zy6r29g1rfiqhra846cqnbbsz2j8c4lp19zg"
+   "commit": "e8bf68b27021c29781dbfa6a8ef7b770565bdb5b",
+   "sha256": "1nxiska9s947lsspqs7c7f0f1ggjx0jpzpj7hmya38arf80yjzp1"
   }
  },
  {
@@ -23992,11 +24158,11 @@
   "url": "https://salsa.debian.org/emacsen-team/debian-el.git",
   "unstable": {
    "version": [
-    20260314,
-    39
+    20260324,
+    1738
    ],
-   "commit": "03ce2443bf7434915b7b192fe75c9c58143a4121",
-   "sha256": "1z9janydfi8i9fa3inwb0gvc31ry6hi5fw22y5xwmnhqg56c9y2x"
+   "commit": "d0f6cc8474fa0c022d738acdc159c1550188c991",
+   "sha256": "169jq55h22vpn0l0v4vryximxw3mmjxndjnqhl3knaa79yprwr0f"
   },
   "stable": {
    "version": [
@@ -24600,8 +24766,8 @@
   "repo": "swflint/denote-sections",
   "unstable": {
    "version": [
-    20260112,
-    1809
+    20260402,
+    1642
    ],
    "deps": [
     "citar",
@@ -24609,8 +24775,8 @@
     "denote",
     "universal-sidecar"
    ],
-   "commit": "ea81318cf1c7d7281047a6b3a2ac8fb76c8535d7",
-   "sha256": "09qjwy90b5xpgzaplvw6vpwwhpa5484yjq9291b992h031gjvygw"
+   "commit": "c76659de2dd13f6e6f7358f96db6d2e067a42fbc",
+   "sha256": "0m4k59mbpyvz2xw9k58vm7khhh0iq306bhn6hrymi41dpwlbk4gp"
   }
  },
  {
@@ -25044,11 +25210,11 @@
   "repo": "mew/dialog-mode",
   "unstable": {
    "version": [
-    20260225,
-    2119
+    20260406,
+    1841
    ],
-   "commit": "7cc200c954693a4a27c454df1facb172710f8686",
-   "sha256": "089dzhbkrmc92rm7wsva5kdirh7szv3k1jr5wdjzhlifsnz7z34x"
+   "commit": "7a14cb400ec46a4f0d9df5270866592d3529986d",
+   "sha256": "0sh59a1i19lqws8mn1j1pi1hyyhskysx7xwvi0xqwcf1h2iwf72x"
   }
  },
  {
@@ -25271,14 +25437,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20260225,
-    2247
+    20260328,
+    1925
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "bb9af85441b0cbb3281268d30256d50f0595ebfe",
-   "sha256": "18j5g1n10j8fgkhp24jfn8lra5j6qbml68fr35fp5b6z65l7k9lv"
+   "commit": "b965e19e6e7f9933199e421849a49229207c1c9f",
+   "sha256": "07mmfc44wn0gsg4h4c4fnz0w8jzsj403nxkjbbn20pr3rfln42rq"
   },
   "stable": {
    "version": [
@@ -25394,16 +25560,16 @@
   "repo": "pkryger/difftastic.el",
   "unstable": {
    "version": [
-    20260112,
-    1401
+    20260408,
+    950
    ],
    "deps": [
     "compat",
     "magit",
     "transient"
    ],
-   "commit": "b33554a22c637f147d07c15fa9539c72bcfcfca0",
-   "sha256": "1rc5gnb1hdlh7gjpg8igrrzcvxk53h76mcbnbhmfdhxfixb2xh8r"
+   "commit": "7db20929cac31687a529943c3d8d5b44fd8d69e2",
+   "sha256": "0x9xsc491y2z6z7pyq372y3ppawf8k7xlv62c111cyhgz24m92wd"
   },
   "stable": {
    "version": [
@@ -26432,22 +26598,20 @@
   "repo": "xuhdev/dired-quick-sort",
   "unstable": {
    "version": [
-    20260308,
-    2151
+    20260331,
+    2219
    ],
-   "commit": "7f01a60997b5fa8c5d572dece9c5db16b1438b9b",
-   "sha256": "06d1q6wjzbrs602wzi30snrfyl5dk8vhnqqwndhminkv7kzhfxjb"
+   "commit": "3c9b41799b0424eb78f54caba56e4de1d7224e8b",
+   "sha256": "120bv3zm9skm5y3jpbhbhl9wzg43123xpd6hbn1fqfqnwy1p0ygm"
   },
   "stable": {
    "version": [
+    1,
     0,
-    3
-   ],
-   "deps": [
-    "hydra"
+    0
    ],
-   "commit": "9c5c7f3a89a978888ce00d4fdc4a6520b5fd003f",
-   "sha256": "1d4fxcf5dwq80p8jcxbvl4sd2g4kb8rlx9kvchwr8bg6wb237zir"
+   "commit": "0d6d2a6f6d3e472bafb9da69094c963d9413818c",
+   "sha256": "19v208kxlj1b1d9qkkjhwp3bc97r975plphnfvxh9193ax81ffcd"
   }
  },
  {
@@ -28188,16 +28352,16 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20260318,
-    1032
+    20260410,
+    332
    ],
    "deps": [
     "compat",
     "nerd-icons",
     "shrink-path"
    ],
-   "commit": "1953aa47a45972cc01a32831abc64f8af42f27f6",
-   "sha256": "1j8k5hbdkg4fsy0a47byfn73a7bqc4dnkysvrwzn5my7s71hf57d"
+   "commit": "2e70c8411be374ce6e29d06da7103e51982191e8",
+   "sha256": "09p6ar68dvi07k6i6firz0xgkks28f15xn7l7jsq8pfh8kfdxpvd"
   },
   "stable": {
    "version": [
@@ -28560,14 +28724,14 @@
   "url": "https://salsa.debian.org/emacsen-team/dpkg-dev-el.git",
   "unstable": {
    "version": [
-    20251025,
-    1006
+    20260326,
+    2334
    ],
    "deps": [
     "debian-el"
    ],
-   "commit": "314f0dbbbb6410e8ebcdb99de34e345fc12e40fb",
-   "sha256": "0q4jh8jn9nsfv2i3q5libcig0jnvp0r8fbim4q6mywb0jq4zp4sx"
+   "commit": "f65f60feb19357196594a09ce9fe23da9291cef0",
+   "sha256": "1vqibm6iwnbdxgq2mmly1xqdgbs80qqi20xzwcrb571yvw42nqh3"
   },
   "stable": {
    "version": [
@@ -29033,11 +29197,11 @@
   "repo": "jacktasia/dumb-jump",
   "unstable": {
    "version": [
-    20260308,
-    619
+    20260406,
+    1824
    ],
-   "commit": "a2285fc46c41b98c1eaf6904d58a0448cfdc920d",
-   "sha256": "0rc7hk62jv79m6djv7wvvk939v6w4b1msyyrqpb81swxi0ijy14x"
+   "commit": "9ce4598e9c485821a6e639fa48854d8e05acd970",
+   "sha256": "00p4wmymvc0rspg3kddv5y8r1hxwb1j907bpgscjwjfpshm5swaq"
   },
   "stable": {
    "version": [
@@ -29094,20 +29258,20 @@
   "repo": "ocaml/dune",
   "unstable": {
    "version": [
-    20260319,
-    225
+    20260401,
+    1726
    ],
-   "commit": "26a4d4957cfa4b2d3323e30c8af1b7947c93be71",
-   "sha256": "0vpsyh149jnsvrig0y6wklgdq1z6lr7ka2a8kc0ic2bny1jqpcgz"
+   "commit": "8aefc6cb021f4c276859c8c07386d1dfbc58cec8",
+   "sha256": "0bdazsd53w12c0ya62azjc39rziixfdrw1xfdibbw7gxixfyf0kl"
   },
   "stable": {
    "version": [
     3,
     22,
-    0
+    1
    ],
-   "commit": "26a4d4957cfa4b2d3323e30c8af1b7947c93be71",
-   "sha256": "0vpsyh149jnsvrig0y6wklgdq1z6lr7ka2a8kc0ic2bny1jqpcgz"
+   "commit": "8aefc6cb021f4c276859c8c07386d1dfbc58cec8",
+   "sha256": "0bdazsd53w12c0ya62azjc39rziixfdrw1xfdibbw7gxixfyf0kl"
   }
  },
  {
@@ -30113,20 +30277,20 @@
   "repo": "jamescherti/easysession.el",
   "unstable": {
    "version": [
-    20260318,
-    1155
+    20260408,
+    1450
    ],
-   "commit": "94cb67a85b83f2d7a5f517bba3b020a31e1389e0",
-   "sha256": "01w0ndy5cl3l48prijvhxvkd6l9dwxq4f18p7p38fizrs4wnpvms"
+   "commit": "962cf2c6465acc7ef2d7d260240058a98ec2342d",
+   "sha256": "02z5w31sv091yvzhgri2aaparh6m4nhvrhglqia73ly9p7n6jr6s"
   },
   "stable": {
    "version": [
     1,
     2,
-    0
+    1
    ],
-   "commit": "bf2a989c8d990396784ae7e2a38ef9943465a967",
-   "sha256": "0h1jj58ncnhli4a1gpp0nvhxs6kkgg93bqr9xm462dis9fzxb9p1"
+   "commit": "962cf2c6465acc7ef2d7d260240058a98ec2342d",
+   "sha256": "02z5w31sv091yvzhgri2aaparh6m4nhvrhglqia73ly9p7n6jr6s"
   }
  },
  {
@@ -30300,32 +30464,34 @@
   "repo": "editor-code-assistant/eca-emacs",
   "unstable": {
    "version": [
-    20260320,
-    304
+    20260409,
+    1748
    ],
    "deps": [
     "compat",
     "dash",
     "f",
-    "markdown-mode"
+    "markdown-mode",
+    "s"
    ],
-   "commit": "216f4517e02a288d172a906fbed11728bd370431",
-   "sha256": "0f0skzh0ynbf68hw0a1kvk302vfdblzcvxv5nszpw818k8ypy2dk"
+   "commit": "73d77d635e0cc6daecef879b32057a6008a724ee",
+   "sha256": "082rw6hj66ni4b6mgz072db7c037dy0nyzwknc7n0cc0a7vmh6ia"
   },
   "stable": {
    "version": [
     0,
-    8,
-    1
+    9,
+    0
    ],
    "deps": [
     "compat",
     "dash",
     "f",
-    "markdown-mode"
+    "markdown-mode",
+    "s"
    ],
-   "commit": "a5cf2f4a15725517e1588d8a1a54bf3b8a56d3a1",
-   "sha256": "0066as5z2jx1iv3blc0cqb7myh2fzjpsyfiic0cqa5sknf6h1r54"
+   "commit": "4e867e883cdb7733809a9c5b76c0ca9af022db98",
+   "sha256": "1kdf2vb2905zz80hnzwclfdqb3zk3v5qdchajfwr8snwlsdca80r"
   }
  },
  {
@@ -31053,25 +31219,19 @@
   "repo": "davep/eg.el",
   "unstable": {
    "version": [
-    20170830,
-    815
-   ],
-   "deps": [
-    "cl-lib"
+    20260331,
+    1939
    ],
-   "commit": "1c7f1613d2aaae728ef540305f6ba030616f86bd",
-   "sha256": "1g2ha6q9k6dmi63i2p4aypwf5mha699wr7yy5dsck39mqk15hx0f"
+   "commit": "6b4302a57c87f0535d4ebc51f701aecf4d3dbe87",
+   "sha256": "0bkcq3naawg5q6h4z425ngn1clv7ha8f90ppzanawjvi2hgd3yma"
   },
   "stable": {
    "version": [
     1,
-    1
-   ],
-   "deps": [
-    "cl-lib"
+    2
    ],
-   "commit": "0791452498719afb7409d1f723dbea2ec26d56f1",
-   "sha256": "1y16pah8f4jp117vihvlcwvsw2i85gdk45h9y9r1w9mslb24faac"
+   "commit": "6b4302a57c87f0535d4ebc51f701aecf4d3dbe87",
+   "sha256": "0bkcq3naawg5q6h4z425ngn1clv7ha8f90ppzanawjvi2hgd3yma"
   }
  },
  {
@@ -31294,32 +31454,32 @@
  },
  {
   "ename": "eglot-python-preset",
-  "commit": "4129d73614441b2c120295be60187b93aa5c6f2f",
-  "sha256": "0wl5dzh1c73cd7dhqi19inhz94416rzw1h23gb5xppiii8i4ycsb",
+  "commit": "70914049770ff37d1824915d1d13bcd44cb05b21",
+  "sha256": "1khm927qa9pdja65vnx2h4hr0pn5jy7w8nml2a5h4pzqc063klg7",
   "fetcher": "github",
   "repo": "mwolson/eglot-python-preset",
   "unstable": {
    "version": [
-    20260314,
-    404
+    20260403,
+    1656
    ],
    "deps": [
     "eglot"
    ],
-   "commit": "ade53d8702a6c83ce6b1905624f2e6df319a3f4c",
-   "sha256": "06ysjnj5lic6a3kksjh2vrcrsn81jy5sbsrzbhh5pqy7c8gc2zfh"
+   "commit": "cf6c57e2010c2fca8eedc756c4759cbd62a6e206",
+   "sha256": "0jq1i3gmczgrq935vhz0f6rgj5dshbq2lv6wcpl424r2r7fr6n1w"
   },
   "stable": {
    "version": [
     0,
-    3,
-    0
+    5,
+    2
    ],
    "deps": [
     "eglot"
    ],
-   "commit": "7737777368d8aa6707c1e6b5e86b9806292eb1a4",
-   "sha256": "1lvzry3637mc9h85bh7b1ydpk4smb6w5mn66q7g908sbdjwmjl28"
+   "commit": "cf6c57e2010c2fca8eedc756c4759cbd62a6e206",
+   "sha256": "0jq1i3gmczgrq935vhz0f6rgj5dshbq2lv6wcpl424r2r7fr6n1w"
   }
  },
  {
@@ -31390,6 +31550,36 @@
    "sha256": "00v94h3zvl2pm1yizjmdfqgmzwqq8aghjixdcb23x703inq5p82x"
   }
  },
+ {
+  "ename": "eglot-typescript-preset",
+  "commit": "1164513f634c737500220b42d7ffb14915326f11",
+  "sha256": "0wzn54v130s6iakrfrxi0a8s1j0gs51cn88w7gwha4gva71mnp85",
+  "fetcher": "github",
+  "repo": "mwolson/eglot-typescript-preset",
+  "unstable": {
+   "version": [
+    20260403,
+    1656
+   ],
+   "deps": [
+    "eglot"
+   ],
+   "commit": "97c673f6408fa35fe859330f6014c35f9dce15a8",
+   "sha256": "0k12kszfg68q343mww7ivacpkw177ca23878v13b8p00xac86app"
+  },
+  "stable": {
+   "version": [
+    0,
+    5,
+    2
+   ],
+   "deps": [
+    "eglot"
+   ],
+   "commit": "97c673f6408fa35fe859330f6014c35f9dce15a8",
+   "sha256": "0k12kszfg68q343mww7ivacpkw177ca23878v13b8p00xac86app"
+  }
+ },
  {
   "ename": "ego",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -31551,22 +31741,22 @@
  },
  {
   "ename": "ekg",
-  "commit": "713b74aa342d53ce85cc0560bad29d4f13e0db4f",
-  "sha256": "0pl7kvd8bwyaxjcnyx9ic5q90lpmf4mygsakyjnw103daz08hqc3",
+  "commit": "3ed0179db9417cafa5e5fad7fd5c5148c92f3ecc",
+  "sha256": "024yp9v2drqr3a3pi7j3l3iaqn01hv5j8ggq0618yh1lhcwlv076",
   "fetcher": "github",
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20260320,
-    128
+    20260408,
+    1810
    ],
    "deps": [
     "llm",
     "triples",
     "vui"
    ],
-   "commit": "26203db30d36b54980b095d6b6ddfbfb874cae98",
-   "sha256": "0zjbh5imrrn8rasg45iy9wh715cg8px12c11mlrqlsf97qrblzhq"
+   "commit": "cda27dc2be9c08b994b9a4dc8b68f16f4e74c19e",
+   "sha256": "0wpbf4vv311d506djips5v8jr3adz59bsnlbcncx2w3ic5gyhl2y"
   },
   "stable": {
    "version": [
@@ -31590,15 +31780,15 @@
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20260319,
-    1530
+    20260408,
+    1810
    ],
    "deps": [
     "ekg",
     "futur"
    ],
-   "commit": "df6e11d3df6bfd026fd514de22a863cdc2e4cc5e",
-   "sha256": "04hd8x9yqwrv8xcd3ic2imqbpc5rh8sx1i3jxy3rvxg3my73cnfa"
+   "commit": "cda27dc2be9c08b994b9a4dc8b68f16f4e74c19e",
+   "sha256": "0wpbf4vv311d506djips5v8jr3adz59bsnlbcncx2w3ic5gyhl2y"
   }
  },
  {
@@ -32381,28 +32571,28 @@
   "repo": "huangfeiyu/eldoc-mouse",
   "unstable": {
    "version": [
-    20260318,
+    20260402,
     1025
    ],
    "deps": [
     "eglot",
     "posframe"
    ],
-   "commit": "0fdde5461ecf688f75b8b379713b335d25af81f8",
-   "sha256": "1gpxd4njbk38z0p8qv8bm7g5zv88x0045czgv1fpc5nzsvbd5jkd"
+   "commit": "67bb73e54533e276e35d2548aa30e299c3a5ee18",
+   "sha256": "1ysdf36dva7kzhxm63fp229fqp1ii2i5swf1qwgj03i4j755pfnz"
   },
   "stable": {
    "version": [
     3,
     0,
-    5
+    6
    ],
    "deps": [
     "eglot",
     "posframe"
    ],
-   "commit": "16378de8ccb157186646a73fcfaf13a3b89dddac",
-   "sha256": "0kpc6pv8a66l1pamb1ck5i3rjyq9kynia6yjcpa2p7wikzwi2wih"
+   "commit": "79e47a4099cd4f9144a1636d8353a07b614c0c0a",
+   "sha256": "028gyngnlq6x0g8cd3m0a33v9skn94lavykls65lqxh91gr39lb3"
   }
  },
  {
@@ -32568,11 +32758,11 @@
   "repo": "swflint/electric-ospl-mode",
   "unstable": {
    "version": [
-    20250502,
-    1439
+    20260108,
+    1622
    ],
-   "commit": "a17f7312ef48eba1586c7d0637336eb19aee057e",
-   "sha256": "04mp6pqxr5p01z4wqkj8wy07ys3p1n5fm9h3yzplknvr3n2djvxl"
+   "commit": "8599de5864e20831f2a3719f83da6690e0575c56",
+   "sha256": "0xhf52vkmilr4knc5xnjxphii0dlm8w4azqw9gbw4ypwx2rcz2jw"
   },
   "stable": {
    "version": [
@@ -32773,26 +32963,26 @@
   "repo": "rnadler/elfeed-curate",
   "unstable": {
    "version": [
-    20251026,
-    311
+    20260322,
+    2137
    ],
    "deps": [
     "elfeed"
    ],
-   "commit": "c91caf36cefadd818c893ac219265367f9f7945d",
-   "sha256": "0sc5x1h7vq41gny9hy3mpysnrisyy7972jqrh56xdk3l37f5xj7x"
+   "commit": "e56c24eda719f0c827955ae555bce702e1c74db0",
+   "sha256": "0qg21i4r7mxzyhvrph2n4qpwynyhg7163m2gxw9wqivnzqv8176r"
   },
   "stable": {
    "version": [
     0,
     3,
-    0
+    1
    ],
    "deps": [
     "elfeed"
    ],
-   "commit": "c91caf36cefadd818c893ac219265367f9f7945d",
-   "sha256": "0sc5x1h7vq41gny9hy3mpysnrisyy7972jqrh56xdk3l37f5xj7x"
+   "commit": "e56c24eda719f0c827955ae555bce702e1c74db0",
+   "sha256": "0qg21i4r7mxzyhvrph2n4qpwynyhg7163m2gxw9wqivnzqv8176r"
   }
  },
  {
@@ -32975,15 +33165,15 @@
   "repo": "karthink/elfeed-tube",
   "unstable": {
    "version": [
-    20250815,
-    629
+    20260404,
+    1841
    ],
    "deps": [
     "aio",
     "elfeed"
    ],
-   "commit": "99e55ac428dc50bff271575cffddc5060f22087d",
-   "sha256": "1ml7inrj6bk3f4l08a4yhj8cvi7ywbqh96qjgw9rmksa8dsdfc99"
+   "commit": "8e1334cfc8114ddd71b4de99760429e4e8a81f7b",
+   "sha256": "0c3lxk5r1v04rbsv4ivhwpvd0g8dzlq1lqzc35xy862ckaj41ci7"
   },
   "stable": {
    "version": [
@@ -33151,11 +33341,11 @@
   "repo": "ideasman42/emacs-elisp-autofmt",
   "unstable": {
    "version": [
-    20260108,
-    2310
+    20260407,
+    326
    ],
-   "commit": "e6c0aac8ebd8b7a7213fbf18934878735bf7ae26",
-   "sha256": "0a1yr4yhyvpxayxwj9jzmlbwmyv10l25lzwnb2b0x01bb4z51pwm"
+   "commit": "b1cdd8661930a35b1633ccc28b27b793145cd108",
+   "sha256": "1fpyr30aln2rpslx3n7s868cbxw20yv5cdsn8hvf0mvb2bwfmny3"
   }
  },
  {
@@ -33527,8 +33717,8 @@
   "repo": "s-kostyaev/ellama",
   "unstable": {
    "version": [
-    20260223,
-    2029
+    20260410,
+    54
    ],
    "deps": [
     "compat",
@@ -33537,14 +33727,14 @@
     "transient",
     "yaml"
    ],
-   "commit": "c9cf0ae36cac6d4a65bafb8f947e3195e2e2f5fd",
-   "sha256": "13jnaxz4w2n4agyz5rg8jq35qs57arl06mib4lgx4z9q3vwvqd2z"
+   "commit": "de68b25318a1eef629f4aad677dc7dd6fe446c2e",
+   "sha256": "0nk7c47qqm2w00c6cmlw6fv23qsfhg7fqb303fv5a9avdl47mnvh"
   },
   "stable": {
    "version": [
     1,
-    12,
-    18
+    13,
+    0
    ],
    "deps": [
     "compat",
@@ -33553,8 +33743,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "c9cf0ae36cac6d4a65bafb8f947e3195e2e2f5fd",
-   "sha256": "13jnaxz4w2n4agyz5rg8jq35qs57arl06mib4lgx4z9q3vwvqd2z"
+   "commit": "de68b25318a1eef629f4aad677dc7dd6fe446c2e",
+   "sha256": "0nk7c47qqm2w00c6cmlw6fv23qsfhg7fqb303fv5a9avdl47mnvh"
   }
  },
  {
@@ -34433,20 +34623,20 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20260201,
-    1512
+    20260401,
+    1220
    ],
-   "commit": "6ef7473248fce048c7daa00c3b2ae75af987c89c",
-   "sha256": "1abc9p2bajm9sfhhi7gc3vl8ivkic15ki0s25631aysjl2002apb"
+   "commit": "2fe6d4562b32a170a750d5e80514fbb6b6694803",
+   "sha256": "1hm6g2ad8bsfrl7gqcb5psphcgvak8608b6vw1rc5rrsr7j6rdsl"
   },
   "stable": {
    "version": [
     4,
     3,
-    5
+    6
    ],
-   "commit": "6ef7473248fce048c7daa00c3b2ae75af987c89c",
-   "sha256": "1abc9p2bajm9sfhhi7gc3vl8ivkic15ki0s25631aysjl2002apb"
+   "commit": "2fe6d4562b32a170a750d5e80514fbb6b6694803",
+   "sha256": "1hm6g2ad8bsfrl7gqcb5psphcgvak8608b6vw1rc5rrsr7j6rdsl"
   }
  },
  {
@@ -34553,25 +34743,25 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20260221,
-    2325
+    20260404,
+    2302
    ],
    "deps": [
     "compat"
    ],
-   "commit": "cf0f0f0c29e7f30df23693b6380072a3b6733841",
-   "sha256": "0hlwl874ggvrjk27a57w4vc9hqlx174606jsiz87hq10h3g9nyw0"
+   "commit": "27de48004242e98586b9c9661fdb6912f26fe70f",
+   "sha256": "1y97kibzz36wrzcjv997qp5pliikda0dhsm9461pin3q5gv8y6kq"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "195add1f1ccd1059472c9df7334c97c4d155425e",
-   "sha256": "1361jvwr3wjbpmq6dfkrhhhv9vrmqpkp1j18syp311g6h8hzi3hg"
+   "commit": "27de48004242e98586b9c9661fdb6912f26fe70f",
+   "sha256": "1y97kibzz36wrzcjv997qp5pliikda0dhsm9461pin3q5gv8y6kq"
   }
  },
  {
@@ -34582,29 +34772,29 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20260223,
-    1658
+    20260404,
+    2302
    ],
    "deps": [
     "compat",
     "consult",
     "embark"
    ],
-   "commit": "e0238889b1c946514fd967d21d70599af9c4e887",
-   "sha256": "1addby8g65a1pbvbzanvcwpfzv13k89qj6m014xwr9qki0i49nss"
+   "commit": "27de48004242e98586b9c9661fdb6912f26fe70f",
+   "sha256": "1y97kibzz36wrzcjv997qp5pliikda0dhsm9461pin3q5gv8y6kq"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
    "deps": [
     "compat",
     "consult",
     "embark"
    ],
-   "commit": "195add1f1ccd1059472c9df7334c97c4d155425e",
-   "sha256": "1361jvwr3wjbpmq6dfkrhhhv9vrmqpkp1j18syp311g6h8hzi3hg"
+   "commit": "27de48004242e98586b9c9661fdb6912f26fe70f",
+   "sha256": "1y97kibzz36wrzcjv997qp5pliikda0dhsm9461pin3q5gv8y6kq"
   }
  },
  {
@@ -35236,15 +35426,15 @@
   "repo": "isamert/empv.el",
   "unstable": {
    "version": [
-    20260201,
-    1258
+    20260406,
+    1740
    ],
    "deps": [
     "compat",
     "s"
    ],
-   "commit": "5287a71a6220acdb1716d47af183cee4c6094994",
-   "sha256": "1dym2x3mqfrn5h8p8c9mglxrb5idbq7l3ic3xh6whfji08wx1w4h"
+   "commit": "579d9d3802ad449724db7649b90cf3593be92a75",
+   "sha256": "02bwpskklk3wpq3h0y6xzii34qkxfmbgv1wrg8yw2blq1kaghpqc"
   },
   "stable": {
    "version": [
@@ -35601,15 +35791,15 @@
   "repo": "purcell/envrc",
   "unstable": {
    "version": [
-    20260218,
-    842
+    20260325,
+    1609
    ],
    "deps": [
     "inheritenv",
     "seq"
    ],
-   "commit": "f44353c42c0794cdc6629c83a923d1689f33469f",
-   "sha256": "0ikswnkgdnhs5fl7w5ni71l1qy33pd2dk1jhvimswjhc9iwbk1ml"
+   "commit": "60820285aeed4f87969d663a1c14a905c7bb763a",
+   "sha256": "0a8ymkzjvykjjpnd6m1ysmbq1pqyvbijx6awwwwqwgzq0q5q2l8z"
   },
   "stable": {
    "version": [
@@ -36497,20 +36687,20 @@
   "repo": "erlang/otp",
   "unstable": {
    "version": [
-    20260127,
-    1516
+    20260407,
+    1222
    ],
-   "commit": "7f5eb9b686c16c2997358ba3052c234aedbeff33",
-   "sha256": "0mj0w674qrmzccp0h2y0z80f7ipfnw4l8x7kx2q05pv3mdlq1j22"
+   "commit": "d0083117f9b847a7473eda1c5457a81170b1b586",
+   "sha256": "1512wp3yd5sxqmpgqx45nqgl910r3x6n9vkbz0w5fj25qk1yy8nh"
   },
   "stable": {
    "version": [
     28,
     4,
-    1
+    2
    ],
-   "commit": "c8fca7e34e4db5d977ccf292cc2490ddb05b5879",
-   "sha256": "1fg4qb6iz9qld75c0va6wcsp9j2i23rcrlygd7wd6rgh48vip7nh"
+   "commit": "002fa5032baa0f6a8c4587c81f60e3273775a4d1",
+   "sha256": "1vsxxia8iri2mpr1xvfvwar4zh05wkaknvbdgp0538g6w8vwbzjx"
   }
  },
  {
@@ -36521,14 +36711,14 @@
   "repo": "erlang/emacs-erlang-ts",
   "unstable": {
    "version": [
-    20260318,
-    902
+    20260410,
+    717
    ],
    "deps": [
     "erlang"
    ],
-   "commit": "6538670e7aca2d11c7d98afaf38a4d37a9f1bbe1",
-   "sha256": "1375lr3zissvb3nnmy611l2bfh4gyaiws17z8bdrsqkyi611lily"
+   "commit": "4e9095be49630dc279c70033245a7e1051614f92",
+   "sha256": "149brvyawf38q0d1i43abnzqijnwj2sqnvwic68kz1cn3c3vdzch"
   },
   "stable": {
    "version": [
@@ -37083,11 +37273,11 @@
   "repo": "jaeyeom/eshell-command-not-found",
   "unstable": {
    "version": [
-    20260201,
-    715
+    20260408,
+    844
    ],
-   "commit": "0efda98051747183bd54cb021f4756bdf831bd8e",
-   "sha256": "1gxacp72pm9v9hdic9pv9iqp7kpi3x9pglfh4sa2i6dbm0ln8a56"
+   "commit": "b50003d36f63c8520f85fcbdfb0cefa7bd170db6",
+   "sha256": "1yqqkz1yn975x1jalfsg6x0ln9k466sdip53id4jlkh886hdjjjg"
   }
  },
  {
@@ -37246,11 +37436,11 @@
   "repo": "suzzvv/eshell-prompt-extras",
   "unstable": {
    "version": [
-    20231019,
-    1405
+    20260402,
+    1141
    ],
-   "commit": "14eabe593e110ed6937ac3b95f7979263d716a26",
-   "sha256": "0rybn2hvii87ad2bk9xg71izbyr7w2s7d8qzakmjif7yn462rfnq"
+   "commit": "36504072605a2044cf291d1c2ea987cb898c6394",
+   "sha256": "1ji5n6flawff6mw42d2ab93hiys5divfnq2fjk08chs1ddkn2331"
   },
   "stable": {
    "version": [
@@ -37627,11 +37817,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20260314,
-    1643
+    20260408,
+    952
    ],
-   "commit": "62cef9175ddb31236eeb426bb0479496b2952197",
-   "sha256": "0b7z09gn0gc4dyi9cbvyx5mcwmfzmip51ygnjwqm54bgzxwwkv62"
+   "commit": "d8d8e4e87a663edbeb42d7e43f8096c95bbb6e15",
+   "sha256": "110dm88j2lzkppryzzszsmhlhbf8kdwcay0519krg6j5qy5p0vb9"
   },
   "stable": {
    "version": [
@@ -37874,14 +38064,14 @@
   "repo": "tali713/esxml",
   "unstable": {
    "version": [
-    20250421,
-    1632
+    20260329,
+    1617
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "affada143fed7e2da08f2b3d927a027f26ad4a8f",
-   "sha256": "1yqwx53yzn2izhdzchm3cp8qcln2j0n015xlyg3c020q08sai1ha"
+   "commit": "35940903049f05858d2519c9d8316d00bc228953",
+   "sha256": "0961h4bv7n1n7qkzz68gnqv6ciiy4jxnkqhky4w0nc3754a4wjwq"
   },
   "stable": {
    "version": [
@@ -38533,15 +38723,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20260305,
-    1708
+    20260330,
+    1726
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "0c63456ae73520839b66c3985de9bfabd38b835f",
-   "sha256": "00jjs2py2836z3450nq1v2p6fv1i1dhalkd9yy2qg366jddc074r"
+   "commit": "4ad1646964638322302dfb167aec40a2455bfb78",
+   "sha256": "0ajb81dp7qfn5x0bjgjqmwqqvqfmwfpk2rpkd6dl0h0j7bbl1v51"
   },
   "stable": {
    "version": [
@@ -39203,20 +39393,20 @@
   "repo": "redguardtoo/evil-matchit",
   "unstable": {
    "version": [
-    20251212,
-    1256
+    20260409,
+    936
    ],
-   "commit": "eb2b0c776c9d1cf3199c24473499ce4adfa44178",
-   "sha256": "0ai2grwhkblvrl35x610rjvi1m9ydm7fysczaks3g2885l66b59h"
+   "commit": "751e74ce2e29c3f32b30e6a1012a33fe81ba0700",
+   "sha256": "12j1kqd1mr6rn7k9ms4s8x2wah5g4w7hs121q8dly2gfkdy2w11a"
   },
   "stable": {
    "version": [
     4,
-    0,
-    1
+    1,
+    0
    ],
-   "commit": "84a6d34c1a1282c43c6ccef2ead3eaa41fd1535f",
-   "sha256": "06ayyw8nim5fi819hr30x54wx2ba6aqvlh7r0vld06xc0zsjdhm3"
+   "commit": "8d0bca76ed9958fc5ad460e6085175c83695bbdb",
+   "sha256": "13pkx03h9qip09dfyngl7r54mjmd7lxxkqzjzggqrp7kyx7ngsrw"
   }
  },
  {
@@ -39966,11 +40156,20 @@
   "repo": "7696122/evil-terminal-cursor-changer",
   "unstable": {
    "version": [
-    20231031,
-    852
+    20260405,
+    711
    ],
-   "commit": "2358f3e27d89128361cf80fcfa092fdfe5b52fd8",
-   "sha256": "0nssajjkmfhd9nvdvvkkja2vc1x2hwlpj3amnzry35jnbfq35c5f"
+   "commit": "06adce5174cf97d500d250fa6053722a326c18db",
+   "sha256": "0a2v0wryg7y4y0chq08045wppm0bms0z99vv0bbzmc90cmpgsm6x"
+  },
+  "stable": {
+   "version": [
+    0,
+    0,
+    5
+   ],
+   "commit": "689ac77a251f62c4f25682508c3fef656da6540c",
+   "sha256": "171hxgb3lxdk1y5h6w546qrl41zzs03sgqwv53c7rfk75yf3km2n"
   }
  },
  {
@@ -40452,6 +40651,24 @@
    "sha256": "11y2jrwbsw4fcx77zkhj1cn2hl1zcdqy00bv3mpbcrs03jywssrk"
   }
  },
+ {
+  "ename": "evim",
+  "commit": "f24e79c35518f58b3112cecb0e13647d0ecff3a6",
+  "sha256": "12kwdh04q5973pb4f3qifrfpykhxni3x5bxybhg3q26hib2apwhd",
+  "fetcher": "github",
+  "repo": "Prgebish/evim",
+  "unstable": {
+   "version": [
+    20260407,
+    1614
+   ],
+   "deps": [
+    "evil"
+   ],
+   "commit": "746b22bea4c9b4c120472b8f6b319bbced50221e",
+   "sha256": "13354v7fyfnmg927adci7m420lnd5qq3j5fd2k06g6mlng8bdljc"
+  }
+ },
  {
   "ename": "evm-mode",
   "commit": "6318c712774eff8dab62bcf13f9c70290d5d48ec",
@@ -40780,11 +40997,11 @@
   "url": "https://git.systemreboot.net/exiftool.el/",
   "unstable": {
    "version": [
-    20190520,
-    1106
+    20260328,
+    2210
    ],
-   "commit": "e043df1bcef40cd5934a74c210e1e35d5eb0e5a6",
-   "sha256": "0am4g25mlmm1iqcm2kxzskrzhrm1f09cdwcqmvk4lidid5xcb6xc"
+   "commit": "23e9b7b407440037b23b1f7ad5f2010e41898621",
+   "sha256": "1cwqhipadypvpkyhq004p55j0zc09lv90c0g1i207msnbmrm2lyn"
   },
   "stable": {
    "version": [
@@ -41490,20 +41707,19 @@
   "repo": "WJCFerguson/emacs-faff-theme",
   "unstable": {
    "version": [
-    20260312,
-    2354
+    20260409,
+    1306
    ],
-   "commit": "2b33d31857c73fd1d48a4814a83d885dd4c00569",
-   "sha256": "0xcdxy44i98mr8wyp4rw9pmjrpmpv57wl3b4vzsiljpdnwpgpwmr"
+   "commit": "671a6f8350c75fd0b6c68d275db2fde705cb4ecd",
+   "sha256": "1xmcpvmvg7135wdfvy1wyrpkkkni2pncp5ivl60z2plb2l3mf976"
   },
   "stable": {
    "version": [
     3,
-    9,
-    1
+    10
    ],
-   "commit": "216b52467e2fbbc61b746c28b5d0bc001345a8eb",
-   "sha256": "18brbllyv8vmnanjl382qpkyf4156n7vv43mhr472fjl4qvkr34l"
+   "commit": "671a6f8350c75fd0b6c68d275db2fde705cb4ecd",
+   "sha256": "1xmcpvmvg7135wdfvy1wyrpkkkni2pncp5ivl60z2plb2l3mf976"
   }
  },
  {
@@ -41590,11 +41806,11 @@
   "repo": "ideasman42/emacs-fancy-fill-paragraph",
   "unstable": {
    "version": [
-    20260319,
-    1338
+    20260331,
+    646
    ],
-   "commit": "f8df0c2cb21ff5dbc5fef1ccc873b916e9b39fab",
-   "sha256": "0silj6hv3gkxx7j3ip3kwkmx96dpcf0gn5vfd49km4cxn7p5l6ji"
+   "commit": "9f409bf7838d5aa06fc7c5ba7d2aef1fb32cabc2",
+   "sha256": "0z4hz4qz88r6v5m6p4bhgnw1dpd939jir4d8idycf1mmxsji5ng1"
   }
  },
  {
@@ -42106,11 +42322,11 @@
   "repo": "technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20260210,
-    2300
+    20260408,
+    1529
    ],
-   "commit": "9c1dac3c39fcdbecbb9e963898cb353ec8ba6cc3",
-   "sha256": "1gvknvprlsm7p8kbl5aawngnwvswm40zm1llx59yscycb779dp3w"
+   "commit": "c963b4701e4668717df083c8a4591c93e6b1dc8d",
+   "sha256": "0mdhcqns89fm2yc7j3pbaniqg3mx9gffgfj3fbnnpfwj7mf9gadc"
   },
   "stable": {
    "version": [
@@ -42784,14 +43000,14 @@
   "repo": "Anoncheg1/firstly-search",
   "unstable": {
    "version": [
-    20260220,
-    2320
+    20260323,
+    745
    ],
    "deps": [
     "compat"
    ],
-   "commit": "3d4599dcda4a2f761212ef5107260013ad73c101",
-   "sha256": "1h9pi3aa1yjkprnjblgcarrl4k3jmjhc3mk84dpyr8s8ydvgybbs"
+   "commit": "a6d8140295783b94cc6e5eef25ac8913a2b9b9f2",
+   "sha256": "1j9mr6xmhhwady3qjwk3r1xas4g2wcjfn4q6hjh8pjiq5c8a1z3r"
   },
   "stable": {
    "version": [
@@ -43017,8 +43233,8 @@
   "repo": "martianh/fj.el",
   "unstable": {
    "version": [
-    20260301,
-    1331
+    20260327,
+    906
    ],
    "deps": [
     "fedi",
@@ -43026,13 +43242,13 @@
     "tp",
     "transient"
    ],
-   "commit": "ab4e168a635024714266b3c04a843a403563ede2",
-   "sha256": "0cfzw9shd6jjir9zqcqbsz8vidsvs609a58aakh54dylngp52qmh"
+   "commit": "3697ac2847180bd307e70ff0fb9ef086f59dec24",
+   "sha256": "1y3k82q5iii7ddm6yj7397x2jscbcnvapd04zc5wjkqdr50cay3l"
   },
   "stable": {
    "version": [
     0,
-    33
+    34
    ],
    "deps": [
     "fedi",
@@ -43040,8 +43256,8 @@
     "tp",
     "transient"
    ],
-   "commit": "ab4e168a635024714266b3c04a843a403563ede2",
-   "sha256": "0cfzw9shd6jjir9zqcqbsz8vidsvs609a58aakh54dylngp52qmh"
+   "commit": "3697ac2847180bd307e70ff0fb9ef086f59dec24",
+   "sha256": "1y3k82q5iii7ddm6yj7397x2jscbcnvapd04zc5wjkqdr50cay3l"
   }
  },
  {
@@ -43627,14 +43843,14 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20260224,
-    1923
+    20260320,
+    1715
    ],
    "deps": [
     "seq"
    ],
-   "commit": "b714e2770f6a2d1f441557f7c14182ae4e3defef",
-   "sha256": "0d2qx5wa1m94jj61vhprq9i6cfi2h24kvij0k9v5pzm43l6bn440"
+   "commit": "0e5eb8300d32fd562724216c19eaf199ee1451ab",
+   "sha256": "0jzzx3hhvb4rmqvavzkw3gnf3csczng1imgfk019pd30pj2wrxbd"
   },
   "stable": {
    "version": [
@@ -45238,14 +45454,14 @@
   "repo": "emacs-languagetool/flycheck-languagetool",
   "unstable": {
    "version": [
-    20260218,
-    1520
+    20260327,
+    1302
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "59dc7467425bda99aeb7fb16b4b0926070701d60",
-   "sha256": "133szna5vxczrgvap6lg1s3x0wm41dh3qdx7nryvfm912j5z6cyx"
+   "commit": "a53b3e509c63e82680843978694a1099ee3591eb",
+   "sha256": "1fhpkl6agrcjzz70i62nahpij94apw24675miqh795aqgzgm0w9w"
   },
   "stable": {
    "version": [
@@ -45760,15 +45976,15 @@
   "repo": "alexmurray/flycheck-posframe",
   "unstable": {
    "version": [
-    20220715,
-    133
+    20260409,
+    14
    ],
    "deps": [
     "flycheck",
     "posframe"
    ],
-   "commit": "19896b922c76a0f460bf3fe8d8ebc2f9ac9028d8",
-   "sha256": "1cdxabqmp8cijzsc3a7qbacqj11cxpimsphrpqnwk3x5y0y83nlj"
+   "commit": "aeccb14e90ba25f45e1919b776777fc6ec95e251",
+   "sha256": "1sqxwsy3pk0k48aiii9igqgjj7kg1sbpxr6ayhqzgps2k3wnl5v7"
   }
  },
  {
@@ -47952,6 +48168,21 @@
    "sha256": "0pw2c22nvy4fkcqbhkrj94q66sx7ggcan26wvy9z6wp04qzaiva8"
   }
  },
+ {
+  "ename": "flymake-zizmor",
+  "commit": "b2b310751c5e047d737962eaac0668413e43b113",
+  "sha256": "0kc0k5a4d9r35axh3yf30dl4mb9l1n6fawky6kdz0l1dq18n57g2",
+  "fetcher": "github",
+  "repo": "unhammer/flymake-zizmor",
+  "unstable": {
+   "version": [
+    20260310,
+    1959
+   ],
+   "commit": "9b57aa59280a84b60bd4fdf384ef797a37c19b29",
+   "sha256": "1lplqm8d558n6f01km20q44r7f3bc0kggk5nmjy14qps8hsj4022"
+  }
+ },
  {
   "ename": "flymd",
   "commit": "07e4121f4cfaf4c33828f84b6b06f9cf2b64a0a2",
@@ -48208,6 +48439,21 @@
    "sha256": "0x7jilwb0fgzsr7ma59sgd0d4122cl0hwzr28vi3z5s8wdab7nc4"
   }
  },
+ {
+  "ename": "flywrite",
+  "commit": "328f3a01747cf84a090950d48917aa0ed30cd0dc",
+  "sha256": "1d9xfq4flcscr2b28yyg1gyw646kp108wkandsmasvhdsx31aazk",
+  "fetcher": "github",
+  "repo": "awdeorio/flywrite",
+  "unstable": {
+   "version": [
+    20260404,
+    33
+   ],
+   "commit": "174d72ed77a72e0b5751062caa4cae1a853f9974",
+   "sha256": "1l7ijm6kqw687akm8qlh75skrfpp9wbkwyqh92y4wb9zwhfd2jsz"
+  }
+ },
  {
   "ename": "fm-bookmarks",
   "commit": "1ca020aff7f19cc150cd6968ae7c441372e240c2",
@@ -48709,8 +48955,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20260316,
-    2109
+    20260408,
+    1922
    ],
    "deps": [
     "closql",
@@ -48725,14 +48971,14 @@
     "transient",
     "yaml"
    ],
-   "commit": "f46e2be47ae89b18a0d6bb4496e60e72aa7a0df1",
-   "sha256": "1n4am4v64s64pzxwsim67yx9p74gsr8pqi32z8rd0mkazpj1kzq0"
+   "commit": "69801d0da19d62b4b68b1f1756900e47ce7e8769",
+   "sha256": "10ym872n05nlkd9q1r3dl7vkbniacxm8g9159v56f9z9r6nznwyh"
   },
   "stable": {
    "version": [
     0,
     6,
-    3
+    4
    ],
    "deps": [
     "closql",
@@ -48747,8 +48993,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "315e8e9a2b45d050ca7fc717595cc698e175b140",
-   "sha256": "0fg5r39l2y6smwkdzf0nwpa4hmgcj5mz28x8gwyvj9nfhgl4xg1j"
+   "commit": "69801d0da19d62b4b68b1f1756900e47ce7e8769",
+   "sha256": "10ym872n05nlkd9q1r3dl7vkbniacxm8g9159v56f9z9r6nznwyh"
   }
  },
  {
@@ -48995,11 +49241,11 @@
   "repo": "gmlarumbe/fpga",
   "unstable": {
    "version": [
-    20251119,
-    2304
+    20260407,
+    1246
    ],
-   "commit": "48ec1572ab3c96cbc20d0c542cfe56124e05d48b",
-   "sha256": "0j1573m59iadip4qpg457jdl22gdgx1w41irdd0s300yqsrjxyms"
+   "commit": "6b22e9e034411a03e574b00377ce0bcf5dafb1d3",
+   "sha256": "0fxn76jjalhyymhdwqvgm3s97drkm9y44dd9sivqmpbh01r2dslm"
   },
   "stable": {
    "version": [
@@ -49118,15 +49364,11 @@
   "repo": "davidshepherd7/frames-only-mode",
   "unstable": {
    "version": [
-    20241201,
-    1533
-   ],
-   "deps": [
-    "dash",
-    "s"
+    20260328,
+    650
    ],
-   "commit": "9c82e779d89ead844ebd0e1a008af413e4cfc185",
-   "sha256": "0brbrhd6anz3lcigic695011s2yqmyni4n06ap3bkls8y49iis9i"
+   "commit": "ba54b8ff096b3317fc4a28ca5bbb8e46199c2b8d",
+   "sha256": "11qfmb2knpazr2rzlcbjphqc0hiy4w70993whl6n4gsx46c4a86d"
   },
   "stable": {
    "version": [
@@ -49617,6 +49859,30 @@
    "sha256": "1irw05118p835djcvzb2y67avcpryvs6i1p4mp5snygk4n8nl2gc"
   }
  },
+ {
+  "ename": "fsharp-ts-mode",
+  "commit": "1b0cf4a28426faaa108a6d3e3f98d24794d18967",
+  "sha256": "0my3l47rjk6c2vwizwnssr6yrmn6vhdwccmi5kp89gjv140nisxj",
+  "fetcher": "github",
+  "repo": "bbatsov/fsharp-ts-mode",
+  "unstable": {
+   "version": [
+    20260330,
+    1735
+   ],
+   "commit": "9b3e5ca533ebb06e1424db6ccff4f3ec3dde663b",
+   "sha256": "10xsmclvmxny2bgxk4s5vi3bdzpvhqvjwh94gyj5jxvv69xmlawv"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "commit": "0d7b1e67261e5b4b08ae94e5b56797a8ad50517f",
+   "sha256": "1gahf8r5f7h2w3rly330xjz4a6w906718vxbd0hjqxgn33plc35f"
+  }
+ },
  {
   "ename": "fsrs",
   "commit": "a5ea6ecf15fd62aa9ee4c55afe1433a4e67b2c4f",
@@ -50258,11 +50524,11 @@
   "repo": "godotengine/emacs-gdscript-mode",
   "unstable": {
    "version": [
-    20260202,
+    20260407,
     556
    ],
-   "commit": "dd44f1dfa541c73d41272adefd35017147dc9fcb",
-   "sha256": "1hf7gwzzl4k955z4qf6dnrjq6yyyw6lcfzc4ga78y0s4n10sy6f3"
+   "commit": "4913fdcd5aebab2c13d44a4478af1846aa9583bd",
+   "sha256": "0qxbjxbi0zajbbskppw6a5cpvx21ys1j9plmpqsjlz6fjdfhdmmp"
   },
   "stable": {
    "version": [
@@ -51181,6 +51447,30 @@
    "sha256": "1fkh7zslkdi7a4x2xrk73acmigbi7yx9k6iaj75zbjfd49gyqj13"
   }
  },
+ {
+  "ename": "ghostel",
+  "commit": "f092656c1fc300c4d69c762a1e6c72dd3eb657d9",
+  "sha256": "191p8jh0ck96645skbijybrrsvckr98p54ls2d1n474yxdnbywpf",
+  "fetcher": "github",
+  "repo": "dakra/ghostel",
+  "unstable": {
+   "version": [
+    20260410,
+    634
+   ],
+   "commit": "21d8439e62ff4e164d72a71efc1c5df10ab5d111",
+   "sha256": "1z9jv6l8j4zkipgcz1qi5v6cy46spmbjsvawrk55gmbp3fbfw3ax"
+  },
+  "stable": {
+   "version": [
+    0,
+    9,
+    0
+   ],
+   "commit": "698d9f50a54283d8413cad2dc2594e2fb0725f15",
+   "sha256": "0agc79h1xdw06wyzjcchay54wdyrnqr8ykav09dr6i3a5mvdrc8h"
+  }
+ },
  {
   "ename": "ghq",
   "commit": "23f15eea55af3734496c279cd2457e13fbbd698d",
@@ -51221,8 +51511,8 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20260316,
-    1811
+    20260401,
+    1239
    ],
    "deps": [
     "compat",
@@ -51230,14 +51520,14 @@
     "llama",
     "treepy"
    ],
-   "commit": "42ebf0971f7d2702a71c9461ec235b1ca136aded",
-   "sha256": "04ms75ppnxxhd2kffxxnr8zn79n8wzcc76jhgcr9a0irpsx5fr60"
+   "commit": "1fb0fba075cb8b80f9819c874be584dffce50b51",
+   "sha256": "0d49qkkza9my2xz1vdyq7l3vmmjbamhsqm9xy7xikisyhsngvj73"
   },
   "stable": {
    "version": [
     5,
-    0,
-    4
+    1,
+    0
    ],
    "deps": [
     "compat",
@@ -51245,8 +51535,8 @@
     "llama",
     "treepy"
    ],
-   "commit": "c22858596c1f5a1f5b439e475e7ba0e6a2e1718b",
-   "sha256": "1vcfpbaladkcnyzwgn4p62fszs2xj7gri8viznblrn0xsxlxrx22"
+   "commit": "1fb0fba075cb8b80f9819c874be584dffce50b51",
+   "sha256": "0d49qkkza9my2xz1vdyq7l3vmmjbamhsqm9xy7xikisyhsngvj73"
   }
  },
  {
@@ -53161,26 +53451,26 @@
   "url": "https://git.thanosapollo.org/gnosis",
   "unstable": {
    "version": [
-    20260316,
-    521
+    20260406,
+    150
    ],
    "deps": [
     "compat"
    ],
-   "commit": "27d7370e9006c8cadd186df3e253f8fe33f6081e",
-   "sha256": "1mk7xaw2q1bagiybqcq3441sr1gyhzshhbc8ih1h1gbfvdqiimsc"
+   "commit": "62193075aa38cd64fc812b6208e6fffb2a207e5f",
+   "sha256": "02cirrzwzsjhrng2p3rb09790p7yc1v598miwdkjbz30linlgjvn"
   },
   "stable": {
    "version": [
     0,
-    9,
-    0
+    10,
+    3
    ],
    "deps": [
     "compat"
    ],
-   "commit": "27d7370e9006c8cadd186df3e253f8fe33f6081e",
-   "sha256": "1mk7xaw2q1bagiybqcq3441sr1gyhzshhbc8ih1h1gbfvdqiimsc"
+   "commit": "e830171c4bcbcbc0b1d466ffdbec179e32e9688e",
+   "sha256": "0kpzc2jw51sklz15v0d0vzm5ck05n3d90l02la4nxn8r85jb1f53"
   }
  },
  {
@@ -53244,14 +53534,14 @@
   "repo": "emacs-gnuplot/gnuplot",
   "unstable": {
    "version": [
-    20260117,
-    1740
+    20260322,
+    20
    ],
    "deps": [
     "compat"
    ],
-   "commit": "e4d19faf760f9f261339586f723859ce7869e760",
-   "sha256": "1mnicmb79fvwmiwgsylvalf6qbmyig40kzdmibrz9wc39kkcmvfm"
+   "commit": "39ba1dec5e8e227ba093a30ca07b20d8eb038f29",
+   "sha256": "1laysqvkn1nvjhx9mjh2m0qc72gky9zja858l557imvhvihllr1c"
   },
   "stable": {
    "version": [
@@ -54226,11 +54516,11 @@
   "repo": "minad/goggles",
   "unstable": {
    "version": [
-    20260101,
-    1343
+    20260322,
+    18
    ],
-   "commit": "81adff62ca58aeead1f8c25ec64f1d4ddbc80f5e",
-   "sha256": "0q616zzbw6qrd2w0d6rjl0xvidbl5iq8llp95686f96xwrc0r78q"
+   "commit": "73040c4dc8fe946d3657accb5dc4ed4065abd348",
+   "sha256": "0dbvzyg9cmiis1aj0xb57gdr32p238hwfw731n10gxik9yzhhd2w"
   },
   "stable": {
    "version": [
@@ -54840,20 +55130,20 @@
   "repo": "brownts/gpr-ts-mode",
   "unstable": {
    "version": [
-    20250111,
-    1503
+    20260403,
+    2016
    ],
-   "commit": "b8aeca2c8fd5ed370dad0676da8f380627c916d5",
-   "sha256": "1aczmvyaa0z5z4bxr87k8v3vs915331kccc85y2jm99rc3786r1q"
+   "commit": "cd10a0963b4cf64966bb2e9413d787d83f5494d5",
+   "sha256": "173y9g3x9jm593mh21gixsgsncbszbpmg2mf3rkjm42b88hn70qw"
   },
   "stable": {
    "version": [
     0,
-    7,
-    3
+    8,
+    0
    ],
-   "commit": "b8aeca2c8fd5ed370dad0676da8f380627c916d5",
-   "sha256": "1aczmvyaa0z5z4bxr87k8v3vs915331kccc85y2jm99rc3786r1q"
+   "commit": "13692f415d2a78908bda68143065fb714b3fae10",
+   "sha256": "0lijwgl1sza6hs62dzwf6w2hp4l614j8ggiby7l614vrjj2197bv"
   }
  },
  {
@@ -54953,15 +55243,15 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20260319,
-    737
+    20260410,
+    711
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "bbfbd711fae64b079f7057d71772805edeb00a3d",
-   "sha256": "1f0j8r8iw1c00vqxlz63gisgxzjxb9cf6v8534njxivfny5c42m4"
+   "commit": "8d6411b5f89d796c817ff79324973b8910e164fe",
+   "sha256": "0zl5qdp9qqh8chadsp2m3jpbpsxlywdlfkax8p97y73q1yias0q6"
   },
   "stable": {
    "version": [
@@ -54986,8 +55276,8 @@
   "repo": "karthink/gptel-agent",
   "unstable": {
    "version": [
-    20260318,
-    709
+    20260409,
+    653
    ],
    "deps": [
     "compat",
@@ -54995,8 +55285,8 @@
     "orderless",
     "yaml"
    ],
-   "commit": "33a391871596c997c3dbce7f9f14457a94dd6c3c",
-   "sha256": "150bgsn1849y2p1hdkcyllvj59inydwhfqi0m2jwsw0jy0gk7qz8"
+   "commit": "90aaaede809fa32167507032cddf1fbe769dcd7d",
+   "sha256": "1a6c1rsgndvm1hdkc0107ai57bq2049ia2xi8hpvdik5pkfa0p0y"
   }
  },
  {
@@ -55055,15 +55345,15 @@
   "repo": "beacoder/gptel-cpp-complete",
   "unstable": {
    "version": [
-    20260112,
-    803
+    20260330,
+    755
    ],
    "deps": [
     "eglot",
     "gptel"
    ],
-   "commit": "c38815f81f40ef519c2bcc5dfa9a29b72cc54a4c",
-   "sha256": "16pac2ahn0zqfr43nsfkmbqs7qlnmq6xhvg0f7b9313ndhi9q8xm"
+   "commit": "4a5fe7941a76f74fe277da916be2cd20e06d2b60",
+   "sha256": "0wzrc6j56zlf7yswhrfd706jnf5a8agbnpq4cdrdg2n0s2ai6q20"
   }
  },
  {
@@ -55606,15 +55896,28 @@
   "repo": "michelangelo-rodriguez/greader",
   "unstable": {
    "version": [
-    20260306,
-    515
+    20260401,
+    1337
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "249959b6290cc97324a2cf5cbea5b2e44168afd4",
-   "sha256": "19jiahmn6cjjfr7ny604cqidwp49018q5w3avgssq93px8h4qdsa"
+   "commit": "e3f930f6ad3f5296252409d3015d6ecce0a5e91b",
+   "sha256": "08c4i5qbr0ndbbps6y5kpp0lzfmxnwifrxssqkd9qdzj068k69k3"
+  },
+  "stable": {
+   "version": [
+    0,
+    19,
+    0
+   ],
+   "deps": [
+    "compat",
+    "seq"
+   ],
+   "commit": "e3f930f6ad3f5296252409d3015d6ecce0a5e91b",
+   "sha256": "08c4i5qbr0ndbbps6y5kpp0lzfmxnwifrxssqkd9qdzj068k69k3"
   }
  },
  {
@@ -55778,11 +56081,11 @@
   "repo": "seagle0128/grip-mode",
   "unstable": {
    "version": [
-    20260213,
-    1756
+    20260324,
+    1109
    ],
-   "commit": "b8b9e603edbb258ab38a94a0518c4a8c7a22e53c",
-   "sha256": "1y7vp6jsl62ijf01yvckm5d3w6jh4aj7bl0gv5dh81vrz8wlv5qy"
+   "commit": "d2d27240d0150c00f0b9a5d7d840357e84d4728d",
+   "sha256": "1x0r8zcblbzzjx9w192mygndga6qp4baq4xkyvsny121vifdb9za"
   },
   "stable": {
    "version": [
@@ -56232,20 +56535,20 @@
   "repo": "bormoge/guava-themes",
   "unstable": {
    "version": [
-    20260319,
-    710
+    20260410,
+    838
    ],
-   "commit": "bf357646d9c1333d719a1dd99566db315daeec2a",
-   "sha256": "1idh5nkxlgv5rp8b3lljjjq72ai6d34v7jv0igi8fbyczvlklh9m"
+   "commit": "384b4350270931f0fea2e625186a6408e7b47e71",
+   "sha256": "0fc030rhcs51qm00j80sks9jfq9yp7s0c3yhjbmxifss4kvpl0b6"
   },
   "stable": {
    "version": [
     0,
-    11,
-    7
+    13,
+    2
    ],
-   "commit": "eb62db7cc682f9366db780d8b25b44c62706c631",
-   "sha256": "1kj25ld6dq8g2ibj2v4hmp0083f1m7sa31k0kz42f5a0n8rakspz"
+   "commit": "4808e3fc9c83615880fa7d201b2f088ebacaed98",
+   "sha256": "1x0mf5jcbz8x5m2b4vifk6jz1w5vbiq6j80i3391ja810pddzfmp"
   }
  },
  {
@@ -56624,14 +56927,15 @@
   "url": "https://git.andros.dev/andros/hackernews-modern-el",
   "unstable": {
    "version": [
-    20260223,
-    1814
+    20260323,
+    839
    ],
    "deps": [
+    "async-http-queue",
     "visual-fill-column"
    ],
-   "commit": "e0972d950b028ee7b6030dcc44265357e5c4108d",
-   "sha256": "12b28fprximbsv9s582anlzwfgj8xrpx9km01ai8w0jr9sbvmwql"
+   "commit": "a90b247e9ed007b1e9e0a5ef77c08670ba0a3953",
+   "sha256": "0qcwnj6zmc4wwnij7pgvd74abxnhfms1cyv06gif3gsg8lxvsznr"
   }
  },
  {
@@ -61404,15 +61708,15 @@
   "repo": "emacs-helm/helm-system-packages",
   "unstable": {
    "version": [
-    20260105,
-    509
+    20260404,
+    605
    ],
    "deps": [
     "helm",
     "seq"
    ],
-   "commit": "35aa6c08bc632d76c066aef0b079f6733219c634",
-   "sha256": "1cjz4590s42n5rfmzdwp40lqfqzp6rknvpw872r2d2vbgsyivfn3"
+   "commit": "85372333d09dbf21a68ab982a3fba299461eeb9e",
+   "sha256": "0gx075q2gpvf0z8f5pbhxv3nxwk5hal0kyjaz1lqf0827vxdzkqv"
   },
   "stable": {
    "version": [
@@ -62330,10 +62634,10 @@
  },
  {
   "ename": "highlight-indent-guides",
-  "commit": "c8acca65a5c134d4405900a43b422c4f4e18b586",
-  "sha256": "00ghp677qgb5clxhdjarfl8ab3mbp6v7yfsldm9bn0s14lyaq5pm",
+  "commit": "e74998c6f8ebf57e821455e8e0cd6db5db6e72a7",
+  "sha256": "1xrj58abblkxwcj6rrzdwqmrgj2r336b1i0znj26d7lv8nnhj8nz",
   "fetcher": "github",
-  "repo": "DarthFennec/highlight-indent-guides",
+  "repo": "bumblepup/highlight-indent-guides",
   "unstable": {
    "version": [
     20260202,
@@ -62669,11 +62973,11 @@
   "repo": "bdsatish/hindu-calendar",
   "unstable": {
    "version": [
-    20250126,
-    743
+    20260326,
+    2105
    ],
-   "commit": "83466761789adc230ec3b586cc08bb70eadf5616",
-   "sha256": "1pvrzzwhf265k8rmsk0xdx3dbhr8c11qw2xlipx4rzs9yh6i0hw6"
+   "commit": "118e8455e3c2c8a0b2661b41eee0df9cb07fc87d",
+   "sha256": "1crgia9fgbfmanpxzpaklvv4vjxajw4bpaynvp65f86j7y1rm53w"
   }
  },
  {
@@ -64028,11 +64332,11 @@
   "url": "https://git.savannah.gnu.org/git/hyperbole.git",
   "unstable": {
    "version": [
-    20260319,
-    1323
+    20260410,
+    716
    ],
-   "commit": "fd1c0b04c2ca6b6a62e0bd311a31e0221200834b",
-   "sha256": "1z3ypc60wd4dbilm3xz10ga6jc7dqcwmx2fp0xb91n6zngpfdc7r"
+   "commit": "ba3fbc79dbc8134d026592daed2ddc531d4ae92a",
+   "sha256": "0xyq6xr385lksc37xcg6x1filz12cqs9c3g7pc3m9qdcjzfz9nxq"
   },
   "stable": {
    "version": [
@@ -65470,11 +65774,11 @@
   "repo": "QiangF/imbot",
   "unstable": {
    "version": [
-    20260108,
-    212
+    20260320,
+    1418
    ],
-   "commit": "a9f21234f37589f40bfe582d8e0bed82c879a50c",
-   "sha256": "1cqnmdc8yf1mq5f5gfw365cb3nw23m896abq4sg6prvm5xv682z8"
+   "commit": "3da793875b61c9e6c340e06ab40bb4912e202656",
+   "sha256": "1cvn5p27b5h4dfid9xn6qs6rg0cmgrpnlik6hkzyccbs70y39nl4"
   }
  },
  {
@@ -68697,11 +69001,11 @@
   "repo": "zellio/j-mode",
   "unstable": {
    "version": [
-    20251003,
-    805
+    20260328,
+    1226
    ],
-   "commit": "1365e5a3fe772609685b3787bbd2960331c1a02f",
-   "sha256": "017niqdsys2b6qhyja2nqa9k124qqb069k524b1nlwiz1fkzxcwk"
+   "commit": "e49ef0692d73b320c281e40d9fa96b2c17073695",
+   "sha256": "1jnyvzi6sv6j9pnvrq5rxkgc8cr0al3bw0zbp64j8bs9pwl1ix13"
   },
   "stable": {
    "version": [
@@ -68713,38 +69017,6 @@
    "sha256": "07kbicf760nw4qlb2lkf1ns8yzqy0r5jqqwqjbsnqxx4sm52hml9"
   }
  },
- {
-  "ename": "jabber",
-  "commit": "962f7c87d0630399ea388f25ec5792fa2f2b4489",
-  "sha256": "15c5v3750myswi39041nq4qigix6awp16krsyhrqh8rgd12lzl4f",
-  "fetcher": "codeberg",
-  "repo": "emacs-jabber/emacs-jabber",
-  "unstable": {
-   "version": [
-    20260203,
-    211
-   ],
-   "deps": [
-    "fsm",
-    "srv"
-   ],
-   "commit": "2b9dd87f8a182502383c9d4a72a140b1cc3ec8c2",
-   "sha256": "11a1jiqbyqc846jr271fhpyqg1q0jppmcr5fmy3mfdwry5214y52"
-  },
-  "stable": {
-   "version": [
-    0,
-    9,
-    0
-   ],
-   "deps": [
-    "fsm",
-    "srv"
-   ],
-   "commit": "30c023b6b54601594d347956cc2918e7841e5ed4",
-   "sha256": "0ain52p79sxll0bnsb4llfp1h4pqcqx3l6im4ibia06lg2aiqhpv"
-  }
- },
  {
   "ename": "jack",
   "commit": "87a205d634c117b81f3e982ee75ebb9a0cbd0d08",
@@ -69585,14 +69857,14 @@
   "repo": "minad/jinx",
   "unstable": {
    "version": [
-    20260309,
-    1544
+    20260325,
+    1326
    ],
    "deps": [
     "compat"
    ],
-   "commit": "61bed3f77d37ae02100e8a2ec1cfb849d649fa5d",
-   "sha256": "116kah9l2bw3a6a8hgvqb9bqb388m63j5603vlybgafkra46gjwl"
+   "commit": "70d7a0680edcb0db74b0c9c89a5b5bf4de3eeb20",
+   "sha256": "113zjfa98qgvs9i96sdmbn82gyi1vsfnkmivim3q4ga7a8h1d4xk"
   },
   "stable": {
    "version": [
@@ -70879,8 +71151,8 @@
   "repo": "gcv/julia-snail",
   "unstable": {
    "version": [
-    20251211,
-    2305
+    20260403,
+    453
    ],
    "deps": [
     "dash",
@@ -70889,14 +71161,14 @@
     "s",
     "spinner"
    ],
-   "commit": "5a7e2d479c5c68b21fdb18c8fc41b9d5e7e487ab",
-   "sha256": "05cyr83ni94h9vp6dr8h81ywgl0nvjjzp7dp4h1w0q52c6vcm3bx"
+   "commit": "3c0beddcd21464d52e95e65ee8b3d7b3a148d83d",
+   "sha256": "1p00j4lh9nhkim0lg1f0swvv5lsn54w9qk1g2pjxldrfsad7bqwg"
   },
   "stable": {
    "version": [
     1,
     3,
-    2
+    3
    ],
    "deps": [
     "dash",
@@ -70905,8 +71177,8 @@
     "s",
     "spinner"
    ],
-   "commit": "4a0adf835dc650adcbec51bd0792ef53efbad65b",
-   "sha256": "1jphpyhg52c2gm8dkz42s3nsyb4b1bg9n4vx8qncn1flclczkgcz"
+   "commit": "3c0beddcd21464d52e95e65ee8b3d7b3a148d83d",
+   "sha256": "1p00j4lh9nhkim0lg1f0swvv5lsn54w9qk1g2pjxldrfsad7bqwg"
   }
  },
  {
@@ -71560,11 +71832,11 @@
   "repo": "Fabiokleis/kanagawa-emacs",
   "unstable": {
    "version": [
-    20260102,
-    1542
+    20260331,
+    505
    ],
-   "commit": "95516102a673b924c0446ae548c9053773f878ea",
-   "sha256": "08fhqpskidi9i79y8i4j9z6r4gcwknx4z0yamr69qldb1xfybk5q"
+   "commit": "6f1bf124d0cfad0d081ae4ca9d8b0a25b98f18f6",
+   "sha256": "1fxsp3xv0qgx0g3davi2dp2a054wvzacqrp1kr11gyfvpbai88v7"
   }
  },
  {
@@ -72197,26 +72469,26 @@
   "repo": "tarsius/keymap-utils",
   "unstable": {
    "version": [
-    20260315,
-    2122
+    20260401,
+    1221
    ],
    "deps": [
     "compat"
    ],
-   "commit": "66f82bcb51e9f0e6749c0571db5baf61b51513b5",
-   "sha256": "0vr3avyfgh4xwbcgza2wismyimx8nqnsr9d75m5z5i11rh4p1zfm"
+   "commit": "46e4aeb2801740a69f4ab5411579cc9cb2f0e786",
+   "sha256": "0bgx2v23z8iq04f8d3zyga9729l7arqyv6id0qc7br9yacj5x4jc"
   },
   "stable": {
    "version": [
     4,
     1,
-    2
+    3
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a3c94ce2c191eb990f9789456b82bf4870af04a0",
-   "sha256": "0ylbnlpgiwjb8g02ncr2r5d70hdkml6sl35gmv7b5yvpzki3jlnw"
+   "commit": "46e4aeb2801740a69f4ab5411579cc9cb2f0e786",
+   "sha256": "0bgx2v23z8iq04f8d3zyga9729l7arqyv6id0qc7br9yacj5x4jc"
   }
  },
  {
@@ -72443,15 +72715,15 @@
   "repo": "khoj-ai/khoj",
   "unstable": {
    "version": [
-    20260222,
-    1956
+    20260326,
+    333
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "94bae4789aca60e5bea67e3f96fbeb2ed39fff72",
-   "sha256": "1242ydicxbr89ckm9igxk2zmz2n89kg4czx8sn0xy3vk9h5cl1d9"
+   "commit": "9258f57dceab19d52a1a0bdac54eb38576c29187",
+   "sha256": "0802vybibk6jnmggzvm08iyck2g6wwwz2gdrgcp0sx1kigkx5c5n"
   },
   "stable": {
    "version": [
@@ -72594,20 +72866,20 @@
   "repo": "jamescherti/kirigami.el",
   "unstable": {
    "version": [
-    20260310,
-    1418
+    20260324,
+    100
    ],
-   "commit": "59d6aff6e3f160522072e36e9d3eb1b26668c4e6",
-   "sha256": "1dk12s9byfq80r34kjyyn45qnb89rpilfmrv6mngafmq2h0kvn6m"
+   "commit": "7038a9dcfa7e2d8848817508777d8ad878756cfb",
+   "sha256": "1j6l2nm5jv96636sz9w9yf32vcmkc5n9zylh6k1vf5gidgwlgxni"
   },
   "stable": {
    "version": [
     1,
     0,
-    4
+    5
    ],
-   "commit": "b2abb0c61a08bf7ecdc194daa3e1efc53947f344",
-   "sha256": "0qjskaqdgaf786v89jm3590vr2rjxqcp7mhjn8i8gha9chvhrsv9"
+   "commit": "7038a9dcfa7e2d8848817508777d8ad878756cfb",
+   "sha256": "1j6l2nm5jv96636sz9w9yf32vcmkc5n9zylh6k1vf5gidgwlgxni"
   }
  },
  {
@@ -72698,14 +72970,14 @@
   "repo": "mew/kixtart-mode",
   "unstable": {
    "version": [
-    20260203,
-    1935
+    20260324,
+    2018
    ],
    "deps": [
     "eldoc"
    ],
-   "commit": "5f5cb16dc76c22d80f69fb9413aa0d877bf13746",
-   "sha256": "06b7p2ka5crvhjifxn42jrchlj8yl545wqnv7cn6zl9jkzx574kb"
+   "commit": "ddae1136812659e1bb0fb97da7b4b5db786a763d",
+   "sha256": "0x01n0kqar8a36b7jmcxdy1d08c51x8byh043cfrxa8rixjmzvv2"
   },
   "stable": {
    "version": [
@@ -72909,11 +73181,11 @@
   "repo": "tttuuu888/korean-holidays",
   "unstable": {
    "version": [
-    20260131,
-    1013
+    20260326,
+    1400
    ],
-   "commit": "9fffbad583cb1ad97bdc31ebf908cc663a1c4d29",
-   "sha256": "03czdiznmy7car43v0niwfyi4vh5piyqbi0pkg94dgzzv3z8iskc"
+   "commit": "465fc0e7e95354f75678c2d310edc74743414d1b",
+   "sha256": "04k602nzazqkhc5piqj5qjr8d2c14rkwzizxffjr61kw1bk597rm"
   }
  },
  {
@@ -72954,11 +73226,11 @@
   "repo": "bricka/emacs-kotlin-ts-mode",
   "unstable": {
    "version": [
-    20260224,
-    1344
+    20260326,
+    930
    ],
-   "commit": "b318a64a7f6b35fa5abf93b8e86cc42305fa7552",
-   "sha256": "0s4knich3naql7q0xr0yjdj7vxypczdvd9ndkj72p5wj8wa5a2kz"
+   "commit": "136d8d1fd3158fc5558aff866041c1935b574588",
+   "sha256": "15iqvbv8i3n27yssfr47fh75ir89a6jxicp7vi8jk51a45symhnf"
   }
  },
  {
@@ -73172,6 +73444,48 @@
    "sha256": "1a724p9xcl1x50bxrhyyriza3wmcm1q9ljflf9ba5fgl2vrvcw5h"
   }
  },
+ {
+  "ename": "kubernetes",
+  "commit": "c75bc0fa6d4992356c54ad8f8026426bc586d20f",
+  "sha256": "17yrz1wwzicr317qjq3q40l5rp7fppg10j3i7c8saxp1prd01lyz",
+  "fetcher": "github",
+  "repo": "kubernetes-el/kubernetes-el",
+  "unstable": {
+   "version": [
+    20260402,
+    429
+   ],
+   "deps": [
+    "dash",
+    "magit-popup",
+    "magit-section",
+    "request",
+    "s",
+    "transient",
+    "with-editor"
+   ],
+   "commit": "54ad1b11ca6ceff8a7931271d8c694ad2e6ade4c",
+   "sha256": "1fn18yrbcxws77r8wwaqqa3ly0vwavshc482bybvbzl925qppr4j"
+  },
+  "stable": {
+   "version": [
+    0,
+    19,
+    0
+   ],
+   "deps": [
+    "dash",
+    "magit-popup",
+    "magit-section",
+    "request",
+    "s",
+    "transient",
+    "with-editor"
+   ],
+   "commit": "54ad1b11ca6ceff8a7931271d8c694ad2e6ade4c",
+   "sha256": "1fn18yrbcxws77r8wwaqqa3ly0vwavshc482bybvbzl925qppr4j"
+  }
+ },
  {
   "ename": "kubernetes-evil",
   "commit": "870901c45fb35384953568a972aa36ad445e1ad9",
@@ -73180,28 +73494,28 @@
   "repo": "kubernetes-el/kubernetes-el",
   "unstable": {
    "version": [
-    20220625,
-    534
+    20260402,
+    429
    ],
    "deps": [
     "evil",
     "kubernetes"
    ],
-   "commit": "b155d64aa72bd1175770db3518a67a347caa36dd",
-   "sha256": "169wyzkm7s260q1f61nkr9ys827disa2gj1shchz52g2qwxp9212"
+   "commit": "54ad1b11ca6ceff8a7931271d8c694ad2e6ade4c",
+   "sha256": "1fn18yrbcxws77r8wwaqqa3ly0vwavshc482bybvbzl925qppr4j"
   },
   "stable": {
    "version": [
     0,
-    18,
+    19,
     0
    ],
    "deps": [
     "evil",
     "kubernetes"
    ],
-   "commit": "b155d64aa72bd1175770db3518a67a347caa36dd",
-   "sha256": "169wyzkm7s260q1f61nkr9ys827disa2gj1shchz52g2qwxp9212"
+   "commit": "54ad1b11ca6ceff8a7931271d8c694ad2e6ade4c",
+   "sha256": "1fn18yrbcxws77r8wwaqqa3ly0vwavshc482bybvbzl925qppr4j"
   }
  },
  {
@@ -73363,8 +73677,8 @@
   "repo": "isamert/lab.el",
   "unstable": {
    "version": [
-    20260113,
-    1707
+    20260405,
+    124
    ],
    "deps": [
     "async-await",
@@ -73374,13 +73688,13 @@
     "request",
     "s"
    ],
-   "commit": "547d9dd773dd3747c4345cf0b9111ac0ed8c14b4",
-   "sha256": "0picg91kraym4b26ay9iy7bibmfvdpl6xlrgrm6x7jsnvsxi66xf"
+   "commit": "953e899dee5a720e7edd94eaeb2a928fef881e0e",
+   "sha256": "03cr31cg5lw30929v6rpcchgplp79v1ppqrd4fglbj84yc0i18q9"
   },
   "stable": {
    "version": [
     3,
-    5,
+    6,
     0
    ],
    "deps": [
@@ -73391,8 +73705,8 @@
     "request",
     "s"
    ],
-   "commit": "547d9dd773dd3747c4345cf0b9111ac0ed8c14b4",
-   "sha256": "0picg91kraym4b26ay9iy7bibmfvdpl6xlrgrm6x7jsnvsxi66xf"
+   "commit": "441228336e1b42e80c79cb7d0386ad423ebda84e",
+   "sha256": "1g9bn2nrxkvagampyclcibnlaalzfc6q32lh6bq5xfz8kbwqqvi8"
   }
  },
  {
@@ -73481,16 +73795,16 @@
   "repo": "Deducteam/lambdapi",
   "unstable": {
    "version": [
-    20260203,
-    1712
+    20260329,
+    807
    ],
    "deps": [
     "eglot",
     "highlight",
     "math-symbol-lists"
    ],
-   "commit": "4fd4704bf77395de8c6abace30b87e5aabbf8132",
-   "sha256": "1adw8pcqis55ffvzp60h8c1y011ix5qb1kszgjvvh0ksfs9i3qwy"
+   "commit": "f8b222c2fe41caca3d7d1de628d4257829329ed4",
+   "sha256": "07axrpf23jdar092jpnabap5shsjlmfghhbwvk806gdh9y8dzh65"
   },
   "stable": {
    "version": [
@@ -74711,11 +75025,20 @@
   "repo": "gggion/let-completion.el",
   "unstable": {
    "version": [
-    20260308,
-    2258
+    20260407,
+    1428
    ],
-   "commit": "491edec864d9120ccdaaa20a903d0cf5da67f9be",
-   "sha256": "1ps4y1wyw9v4kdlb7nbcs80556z9vpr91w10hr007wc9mpnrn1il"
+   "commit": "460cdd5a73d857d6d91469e28f84f02465db8dac",
+   "sha256": "1k5xh50frvsjrzqzckca877fj5j6s6nmnxnf2jc7mz5rc4xvw6bp"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
+   ],
+   "commit": "e103218c0d96c14e82b11c05f91cb34a1cbd0dc2",
+   "sha256": "0ansrhbfxr3b82rhwk430hnp93damwj7c97kd04hyykr0iy6k527"
   }
  },
  {
@@ -75222,16 +75545,16 @@
   "repo": "emacs-vs/line-reminder",
   "unstable": {
    "version": [
-    20260101,
-    549
+    20260406,
+    657
    ],
    "deps": [
     "fringe-helper",
     "ht",
     "ov"
    ],
-   "commit": "4e0170c9e3ed9b41e13bd3a9bcaa6937bae58e40",
-   "sha256": "0ffwzrb2kads23818zi1fb85vflp0slrfa2q5pyacisizyniz29r"
+   "commit": "ff080f2f1b42c627d4720cd23751b93f5c6457c2",
+   "sha256": "09v1k3ja2ia0ji4q59dlg4vwlbnxl21gwf01zcjy0rw27661hyal"
   },
   "stable": {
    "version": [
@@ -75582,26 +75905,26 @@
   "repo": "ryukinix/lisp-chat",
   "unstable": {
    "version": [
-    20260315,
-    225
+    20260323,
+    206
    ],
    "deps": [
     "websocket"
    ],
-   "commit": "1479a989508f2963f7b773b9133fbe1d34d559c4",
-   "sha256": "0agxcwjh2ri459zc1b4lxn8r3nm66zmckq694s4xphszp5fs3sqr"
+   "commit": "cff980c915db1e47d3090c212050b7598d15daca",
+   "sha256": "02fiyky63z4zr6x4xyf72d457f4x8fqraax3lk13zwjlxv1nn2xd"
   },
   "stable": {
    "version": [
     0,
-    8,
+    9,
     0
    ],
    "deps": [
     "websocket"
    ],
-   "commit": "1479a989508f2963f7b773b9133fbe1d34d559c4",
-   "sha256": "0agxcwjh2ri459zc1b4lxn8r3nm66zmckq694s4xphszp5fs3sqr"
+   "commit": "cff980c915db1e47d3090c212050b7598d15daca",
+   "sha256": "02fiyky63z4zr6x4xyf72d457f4x8fqraax3lk13zwjlxv1nn2xd"
   }
  },
  {
@@ -76379,6 +76702,26 @@
    "sha256": "05vma524dyn9q4rcvz0fpdji6p8wxjriaga6ay39qxppxg54c1v3"
   }
  },
+ {
+  "ename": "llm-test",
+  "commit": "fae4dc162d34152ceb2ac4f7ed1b388de588f767",
+  "sha256": "0897w70jr752smvg96rs8hckk9wy4wjqmf2mslbis65wq28inms1",
+  "fetcher": "github",
+  "repo": "ahyatt/llm-test",
+  "unstable": {
+   "version": [
+    20260410,
+    537
+   ],
+   "deps": [
+    "futur",
+    "llm",
+    "yaml"
+   ],
+   "commit": "134b73aef30080b54bcebfa1ad42a67017fd561b",
+   "sha256": "0sx8g41alir0v8piaryilsqh9356knkz703klsakm2d2afzggc96"
+  }
+ },
  {
   "ename": "llvm-ts-mode",
   "commit": "7ba6724bdc73f5bf89ee1ba2ea1ab608ef58e9fd",
@@ -77635,8 +77978,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20260316,
-    2146
+    20260408,
+    702
    ],
    "deps": [
     "dash",
@@ -77647,12 +77990,12 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "197f56bf7a38b564cc5dec26d66b5f494da39783",
-   "sha256": "1r0ndan2z1j46bp46x3dfszmc13v8l846izjf0ai0988hgb5cvwv"
+   "commit": "4c74da7ae51145f8e49c3544c90b410d96a742fa",
+   "sha256": "0wkvbwmd89z3rhyzfmpsdxxwk06arblwj1f6ycml68islfbdi1nr"
   },
   "stable": {
    "version": [
-    9,
+    10,
     0,
     0
    ],
@@ -77665,8 +78008,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "a478e03cd1a5dc84ad496234fd57241ff9dca57a",
-   "sha256": "1p4979qbmllmmszmnyml0msxkza4pm14rdacmqczbfs3cs9n6bd3"
+   "commit": "913a6c07f163205cb568bc68d7dfe677dbc358ab",
+   "sha256": "1szhqrg73kivpkzmgqrawbmm293hqwajsgvgiai2k1vwsy4n86cd"
   }
  },
  {
@@ -78695,15 +79038,15 @@
   "repo": "roadrunner1776/magik",
   "unstable": {
    "version": [
-    20260128,
-    1624
+    20260328,
+    1014
    ],
    "deps": [
     "compat",
     "yasnippet"
    ],
-   "commit": "b1fc21f82e9d4bd3948589cee9491cf48a138934",
-   "sha256": "0aqq6qirzy9vjbabb4pqshi6iv45g7ryny7j1z1azdncb4a8rdlc"
+   "commit": "caeb52d21d5cdb2b1e3550cd95d68568479d0dbb",
+   "sha256": "0f3wdjzr7g2ym5m8dpd6srg1ggwffssm5f6rbdpdkdf4424f3jmf"
   },
   "stable": {
    "version": [
@@ -78727,8 +79070,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20260319,
-    2236
+    20260409,
+    857
    ],
    "deps": [
     "compat",
@@ -78739,8 +79082,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "c7b0342dc71fdc32c49a68168018b386746b3e5c",
-   "sha256": "11xxp8bc6alz505b2cnwb42x726z96a5alf21nq56s2qjr2vw5mh"
+   "commit": "098e6a02f18d0bee27eab0ad9e3c18a49b18d63d",
+   "sha256": "1dg29vnvhdxh9v3krr8hi1s98hn26hyn8hzpyj3fnqfiv5k3adiw"
   },
   "stable": {
    "version": [
@@ -79423,8 +79766,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20260101,
-    1850
+    20260330,
+    1102
    ],
    "deps": [
     "compat",
@@ -79432,8 +79775,8 @@
     "llama",
     "seq"
    ],
-   "commit": "c800f79c2061621fde847f6a53129eca0e8da728",
-   "sha256": "04yxjkv5h3arcj1s0nq9kyh3l1z4c9wml35vb67jvv1h7mslwz55"
+   "commit": "89a51310bd8f8087c44f7ac5c902cc82dddbbe2a",
+   "sha256": "049pminf51r2dqg2cx0wnhvgswi4rmpr8qj74cgibfr7pnrsjwsl"
   },
   "stable": {
    "version": [
@@ -80073,11 +80416,11 @@
   "repo": "choppsv1/emacs-mandm-theme",
   "unstable": {
    "version": [
-    20260208,
-    1754
+    20260328,
+    1745
    ],
-   "commit": "217775591a4b2f8e531f745e6a9fb6cea6153bd7",
-   "sha256": "1shwijj2sak80pv9rs4qyyvxgnvm9jggzpqqnq038j1pg0fsd49s"
+   "commit": "bccf228e07e785f6534faaf50edc2e1b212c9d54",
+   "sha256": "15fzbs3ygzj8x4g3js2gjyvzilmvfr482z8a6hnvs4316yzp1vjd"
   }
  },
  {
@@ -80385,11 +80728,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20260315,
-    350
+    20260321,
+    143
    ],
-   "commit": "877d943cc344661c85b222a6c60737f4cc816084",
-   "sha256": "0yglw0768zrpzk4fs1vpy0mwis27sb3595p0xwnd7d5l404dnvwj"
+   "commit": "182640f79c3ed66f82f0419f130dffc173ee9464",
+   "sha256": "19svykiccp3ciy660askqb62xvwlgirh9gsbsa0byxqhqr2v454z"
   },
   "stable": {
    "version": [
@@ -80769,14 +81112,14 @@
   "repo": "deirn/mason.el",
   "unstable": {
    "version": [
-    20260308,
-    338
+    20260409,
+    1744
    ],
    "deps": [
     "s"
    ],
-   "commit": "13762996bb91a6abc667d56878da47b2e7ba409e",
-   "sha256": "0vw91fsc1x1vwdd2djlhp51z0l7i7vycdypn8crfb6sbzkdp5bp0"
+   "commit": "3ac674a7880dd6432f83e249bfd6fea8cf6fc974",
+   "sha256": "0mslpkdxlkvzvn0av5vdjgi4w39jp07nr7ki1ni7pialrf3qdfg9"
   }
  },
  {
@@ -80787,28 +81130,28 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20260318,
-    1725
+    20260406,
+    856
    ],
    "deps": [
     "persist",
     "tp"
    ],
-   "commit": "703f3645417f545df2d2cd07731d5f99ca347229",
-   "sha256": "02mhwihzr72vxlx4a2ls849wsich1h0vkrwkyk7v6gna48078ah2"
+   "commit": "5bba23045efda9f63c36ac431bec8f318a55e76a",
+   "sha256": "1z8qwnc01d9hx5m1xj3acpdzllfh4rxmypzcr3jl4ipp6dybzbx6"
   },
   "stable": {
    "version": [
     2,
     0,
-    13
+    16
    ],
    "deps": [
     "persist",
     "tp"
    ],
-   "commit": "703f3645417f545df2d2cd07731d5f99ca347229",
-   "sha256": "02mhwihzr72vxlx4a2ls849wsich1h0vkrwkyk7v6gna48078ah2"
+   "commit": "5bba23045efda9f63c36ac431bec8f318a55e76a",
+   "sha256": "1z8qwnc01d9hx5m1xj3acpdzllfh4rxmypzcr3jl4ipp6dybzbx6"
   }
  },
  {
@@ -81427,11 +81770,11 @@
   "repo": "ideasman42/emacs-meep",
   "unstable": {
    "version": [
-    20260316,
-    742
+    20260403,
+    1210
    ],
-   "commit": "f11d4436f7e39dfaf82020a390917102e3fd8d27",
-   "sha256": "1mg8rmlrkcp2ckkhzrx10dxs1bmhhnh33yn56q9bfakqnnzbpnj4"
+   "commit": "73936fe0fc314519ab3a15b59ab1d8557df16a4e",
+   "sha256": "1wdys4h4a6wakkv0nr5xnr5ryzhgz6i23ia3765gl0jzzi91rmap"
   }
  },
  {
@@ -81876,6 +82219,21 @@
    "sha256": "15w453br7ksarhrbin64sjdm3ln20f12p07lkqq7a4vj5g7dihh2"
   }
  },
+ {
+  "ename": "meshmonitor-chat",
+  "commit": "c78f68708df8e36272f62d828262b72070ecfaeb",
+  "sha256": "03clnqwpsy9a2i2w2jchfk6ri9828faccj3k9ir9mxvmylii90yr",
+  "fetcher": "git",
+  "url": "https://git.andros.dev/andros/meshmonitor-chat.el.git",
+  "unstable": {
+   "version": [
+    20260409,
+    802
+   ],
+   "commit": "862d8fed090dde4db19105afcc29199b3aa38cf0",
+   "sha256": "1rncjj6l31v6q4dhpngsarm31ifmnd6gsrdkaqpkp4y7qrspy0vd"
+  }
+ },
  {
   "ename": "meson-mode",
   "commit": "4702a31ffd6b9c34f96d151f2611a1bfb25baa88",
@@ -82152,11 +82510,11 @@
   "repo": "kazu-yamamoto/Mew",
   "unstable": {
    "version": [
-    20260310,
-    511
+    20260403,
+    320
    ],
-   "commit": "9cbe1f910f3b8909caa28af588c05d243e2f8f8a",
-   "sha256": "145zyrdqiazw6g92y92agy60fxhbvqm7bp5ysg969qwgmqsjd8kw"
+   "commit": "ee3d2ac1a898f3fe8e54a6a431053b303faf96e7",
+   "sha256": "01ackbsqwql8qjajgzi8aal5rhgh9k96y3mnanj1lpc3fa0dqa3m"
   },
   "stable": {
    "version": [
@@ -83398,11 +83756,11 @@
   "repo": "mrkkrp/modalka",
   "unstable": {
    "version": [
-    20230606,
-    1357
+    20260321,
+    729
    ],
-   "commit": "6deb661e84cb34746a62ce84842f52c22138beda",
-   "sha256": "1i4zi35bnxp9zky5bfipbihqgpkrqs7wjyb59xrgivls0j94ksqy"
+   "commit": "2de5bedc764e318b44dda5e9b70a234432245011",
+   "sha256": "00n2a4k652g8grs8iliq807z5skf1rdlbk5aahfilw9lj98c3y2z"
   },
   "stable": {
    "version": [
@@ -83673,11 +84031,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20260320,
-    617
+    20260410,
+    1158
    ],
-   "commit": "e5fb7f2229a0f825332360f4d3ad916f632c086f",
-   "sha256": "1gwb5y8faif334b7kgrdamr7dq1ib7nvhamlzc6l8rxk6nyx17xi"
+   "commit": "df74b73a600e203eefd9bfcc5e31f8c5888032e8",
+   "sha256": "1m3ihmlwa01m11pd05m0z2bixnbgncyyz3mi8fs5d819n0y9y8n8"
   },
   "stable": {
    "version": [
@@ -84466,20 +84824,20 @@
   "repo": "google/mozc",
   "unstable": {
    "version": [
-    20260128,
-    821
+    20260327,
+    323
    ],
-   "commit": "8f92cd985cba2fd009545963698f4df7424bec56",
-   "sha256": "1kjh030ayyh4y7d3bmzdzgw0xba7lkiwrqdzfq78fhrd2hcjkkdw"
+   "commit": "891e32473ece7f77f0b69c73bc5a53a352a27ad0",
+   "sha256": "0izy16hdjqrlh5516y868fvgmrfmncxpxbfjsiwlwg9xf006vh41"
   },
   "stable": {
    "version": [
     3,
     33,
-    6089
+    6133
    ],
-   "commit": "8f92cd985cba2fd009545963698f4df7424bec56",
-   "sha256": "1kjh030ayyh4y7d3bmzdzgw0xba7lkiwrqdzfq78fhrd2hcjkkdw"
+   "commit": "c9163b6bb1010671781b8acd358b025c519fc1e0",
+   "sha256": "0hq5iin2fnf4y6klmlbiqkw1h0l77appyhlagn735brf2n74qaxg"
   }
  },
  {
@@ -85456,14 +85814,14 @@
   "repo": "magnars/multiple-cursors.el",
   "unstable": {
    "version": [
-    20260117,
-    1733
+    20260410,
+    1331
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "ddd677091afc7d65ce56d11866e18aeded110ada",
-   "sha256": "0pscmm432szl9gh8kghwllavyya6i6dvj7rfh9n1vnn2p8v6w313"
+   "commit": "6f984c6e1d5f144027d2b6eafb6b77744fb2f8d5",
+   "sha256": "0h9kvfw6f6if3nkmypff1gcqx6w5id0254z0d7cn5q4gdfq2m9p6"
   },
   "stable": {
    "version": [
@@ -86680,20 +87038,20 @@
   "repo": "bbatsov/neocaml",
   "unstable": {
    "version": [
-    20260319,
-    2010
+    20260410,
+    1000
    ],
-   "commit": "1a4a388150ebfc90b2826d2fe5623703ed18472c",
-   "sha256": "0dr0cbs500zq5pnh9l65y4bgxp8jlvrnw7s87ll18ar46nsqfa2h"
+   "commit": "deb95d8b87641cf31d64487f627d8a51e48ff2e7",
+   "sha256": "0prsi5g8wamh6v4l6jqsws78q63i07gfxkgbvns139fckdssgr2b"
   },
   "stable": {
    "version": [
     0,
-    5,
+    8,
     0
    ],
-   "commit": "15fdd57bf7999de871cb707a72fe5b1a37979602",
-   "sha256": "1zr06gcc13mjyry2bcp6zzfcv60hvw5fsga6v2bzljqnm0r666xs"
+   "commit": "deb95d8b87641cf31d64487f627d8a51e48ff2e7",
+   "sha256": "0prsi5g8wamh6v4l6jqsws78q63i07gfxkgbvns139fckdssgr2b"
   }
  },
  {
@@ -86758,11 +87116,11 @@
   "repo": "rainstormstudio/nerd-icons.el",
   "unstable": {
    "version": [
-    20260129,
-    1655
+    20260325,
+    346
    ],
-   "commit": "9a7f44db9a53567f04603bc88d05402cad49c64c",
-   "sha256": "10fij74c09jl0nxlid1fqgcnmzk2q7z3k9r40q3rc77q2brd4gfn"
+   "commit": "1db0b0b9203cf293b38ac278273efcfc3581a05f",
+   "sha256": "0v7wm8p432h3v2q4sll254hl3n9vdb5irfp6yw9kl1sc9j5x4iif"
   },
   "stable": {
    "version": [
@@ -86989,11 +87347,11 @@
   "repo": "Feyorsh/nethack-el",
   "unstable": {
    "version": [
-    20260210,
-    119
+    20260409,
+    735
    ],
-   "commit": "dfd8b26bac48b8c59d8bddf79eb9721ad06f98c6",
-   "sha256": "0n0ivks7zlqfanzn0yfb5rikaw3br4mxz2h2dc86xfyzcjprnh9y"
+   "commit": "d1688d8d4c0a9cc5ffa7f880138f9fb09d205e64",
+   "sha256": "0f5i1gnv8cd3cxc10y7rjwrxxw6fr7cw6gvs8n4sqjsir6pxwz5w"
   }
  },
  {
@@ -87899,26 +88257,26 @@
   "repo": "emacscollective/no-littering",
   "unstable": {
    "version": [
-    20260310,
-    2100
+    20260406,
+    907
    ],
    "deps": [
     "compat"
    ],
-   "commit": "24002d52785b5feb2313dfabc49d0006b8ba5ba0",
-   "sha256": "12kzc5y93hf8bg9bl7hymf91x3406vnrrxihh1x1fd47krh2n352"
+   "commit": "7bab26a5912074669aa6b4246f79bbdcfc0f65ba",
+   "sha256": "02h3rrlrjz8ymwb28v7n1lzv3kyvvba3jzzh4i4zhr3925v4chn1"
   },
   "stable": {
    "version": [
     1,
     8,
-    5
+    6
    ],
    "deps": [
     "compat"
    ],
-   "commit": "3b1d39d6b37f1f6f7dbda46712e40bc700ac79d2",
-   "sha256": "0yx70zcsfcimjn23svvbv3js3h4ingpxsxdkddqsj47ji4npys0n"
+   "commit": "db60be0939f31eae0cfc537918503a13b028fa56",
+   "sha256": "1iaszl8q6chaj8cx0gmzg3pkmm9kl9pdr9nxlqydnzbxfc041zi9"
   }
  },
  {
@@ -88542,30 +88900,30 @@
   "repo": "tarsius/notmuch-transient",
   "unstable": {
    "version": [
-    20260306,
-    1530
+    20260401,
+    1226
    ],
    "deps": [
     "compat",
     "notmuch",
     "transient"
    ],
-   "commit": "3195a5523dbbce04751b23762845a73f0100172b",
-   "sha256": "1ivv45qik89nrv87hsv2yphh557w482wh20429y3cp3akj9kxa4c"
+   "commit": "582ebaab67d3c59ec002ae23e0072e4ac9a2f13a",
+   "sha256": "1k3fk086ijixaqcl2xj4izdncn2q42ldz72bh0rdpng7zn4bfb97"
   },
   "stable": {
    "version": [
     1,
-    1,
-    3
+    2,
+    0
    ],
    "deps": [
     "compat",
     "notmuch",
     "transient"
    ],
-   "commit": "a1e18fa9202248c3c6264147bd0e82cda0a03a53",
-   "sha256": "014j9nga950bil2q0iwbrkyr6gl90hwcjfmfg9jjlci6l8mbwk7c"
+   "commit": "582ebaab67d3c59ec002ae23e0072e4ac9a2f13a",
+   "sha256": "1k3fk086ijixaqcl2xj4izdncn2q42ldz72bh0rdpng7zn4bfb97"
   }
  },
  {
@@ -88773,11 +89131,11 @@
   "repo": "mattfidler/nsis-mode",
   "unstable": {
    "version": [
-    20230619,
-    1220
+    20260331,
+    53
    ],
-   "commit": "b5ae66dbab9b2d933a234bdcd28e017d44a1276f",
-   "sha256": "0vq2sm593ib44bqcgnmn99zbvq89v3r2znw9fdybp95a948xk105"
+   "commit": "0e1ec26a3943865f33e5590e26f5bc31684ad67e",
+   "sha256": "0n3hlz00yjznns4d8rshfqwf1yvynr99qhsjkhd5njnfqswfi67d"
   },
   "stable": {
    "version": [
@@ -88896,11 +89254,11 @@
   "repo": "davep/numbers.el",
   "unstable": {
    "version": [
-    20170802,
-    1134
+    20260408,
+    754
    ],
-   "commit": "dd02508b788a13b7d4dbcc4923fa23134b783ab3",
-   "sha256": "0bgha85j5f9lpk1h3siiw28v5sy6z52n7d7xi3m301r9hdlccc39"
+   "commit": "cc9a3d5183f305634e5a5285b1f5e410fe8602c5",
+   "sha256": "0jhb9z0dd8j8gj2vnyl5sifmplw5ydwh08kdm66x43j4ac58j4vr"
   },
   "stable": {
    "version": [
@@ -89122,11 +89480,11 @@
   "repo": "Anoncheg1/emacs-oai",
   "unstable": {
    "version": [
-    20260313,
-    1633
+    20260405,
+    639
    ],
-   "commit": "6aecd99588cf069fe024c7dd23d594c6fcdeabe6",
-   "sha256": "0dawi28rxd3pqa5z3n85i7wjd08x8a78yis4z5w77khj1wj9919l"
+   "commit": "66ebed3e641dae8b1b8ec917a3d0228c5d2c86c6",
+   "sha256": "0cp53niqmcfvamshdpmkpri6nskxi2ygdd4q80s8isymhz916i4n"
   },
   "stable": {
    "version": [
@@ -89314,20 +89672,20 @@
   "repo": "will-abb/aws-athena-babel",
   "unstable": {
    "version": [
-    20251130,
-    2251
+    20260404,
+    1816
    ],
-   "commit": "dd46b58566129ab9a2c93d7702d90dea6900fddb",
-   "sha256": "0bs8gppq85vby5yl0gld0rx4x121b4f8b4ljnv9lsscx4p078v8n"
+   "commit": "132ccc35c13e772ed39813d949d0089ea0c66a66",
+   "sha256": "02dhagzjms84nss2v90qvyqk9wq5hajyq7i0b8xl582qa4jpazg4"
   },
   "stable": {
    "version": [
     2,
-    1,
+    2,
     5
    ],
-   "commit": "dd46b58566129ab9a2c93d7702d90dea6900fddb",
-   "sha256": "0bs8gppq85vby5yl0gld0rx4x121b4f8b4ljnv9lsscx4p078v8n"
+   "commit": "132ccc35c13e772ed39813d949d0089ea0c66a66",
+   "sha256": "02dhagzjms84nss2v90qvyqk9wq5hajyq7i0b8xl582qa4jpazg4"
   }
  },
  {
@@ -90081,8 +90439,8 @@
   "repo": "gregsexton/ob-ipython",
   "unstable": {
    "version": [
-    20180224,
-    953
+    20260324,
+    859
    ],
    "deps": [
     "dash",
@@ -90090,8 +90448,8 @@
     "f",
     "s"
    ],
-   "commit": "7147455230841744fb5b95dcbe03320313a77124",
-   "sha256": "1a10fc2jk37ni5sjjvf87s5nyaz2a6h2mlj5dxh4dhv5sd3bb85p"
+   "commit": "35414dccffe48ce70122c40ff5db0b74dfa82cdf",
+   "sha256": "1gcbzxddg92v7jiinvghvfwj8dmcgp4649ygg9w233sw6b1xpr1d"
   }
  },
  {
@@ -90248,11 +90606,11 @@
   "repo": "arnm/ob-mermaid",
   "unstable": {
    "version": [
-    20260120,
-    601
+    20260323,
+    559
    ],
-   "commit": "4f814ad5e1b96764af52d53799288ff3acc94b47",
-   "sha256": "0r9ky57w9d8lrqw3h9i1skp2ps5gjnf5nw4raqr1q6sg1imy5p7j"
+   "commit": "30c2da02e3d24dbec0d004d3c6dfe7b381500b05",
+   "sha256": "09mhzj1x4zvfj9yik71rcnk02rlidq2si018ah9iwy93r49hdslv"
   }
  },
  {
@@ -90905,25 +91263,19 @@
   "repo": "davep/obfusurl.el",
   "unstable": {
    "version": [
-    20170809,
-    1524
-   ],
-   "deps": [
-    "cl-lib"
+    20260401,
+    838
    ],
-   "commit": "7a5a41905000ce2ec1fd72509a5567e5fd9f47e5",
-   "sha256": "0jbrxlpx0cxg8jzqrssk3y3ab7v62ymi6ys24542a8vpk522vqxk"
+   "commit": "3f3a6416223c98b7fddd2c55998ef29f1c77046c",
+   "sha256": "13s13l3jpxppfvkc4vxbkq4ihv5c5345fqz4xw5n97nlgs3gcghi"
   },
   "stable": {
    "version": [
     2,
-    1
-   ],
-   "deps": [
-    "cl-lib"
+    2
    ],
-   "commit": "7a5a41905000ce2ec1fd72509a5567e5fd9f47e5",
-   "sha256": "0jbrxlpx0cxg8jzqrssk3y3ab7v62ymi6ys24542a8vpk522vqxk"
+   "commit": "3f3a6416223c98b7fddd2c55998ef29f1c77046c",
+   "sha256": "13s13l3jpxppfvkc4vxbkq4ihv5c5345fqz4xw5n97nlgs3gcghi"
   }
  },
  {
@@ -91075,11 +91427,11 @@
   "repo": "tarides/ocaml-eglot",
   "unstable": {
    "version": [
-    20260317,
-    617
+    20260331,
+    1306
    ],
-   "commit": "24b314f03cb170cd9fb709324ec3bfa6e5968f14",
-   "sha256": "1iiqwakiq1rfljab46sxfdzgy04d8m956z53g57yb3716ygp3rfw"
+   "commit": "b3ab5f049838d96444d8dcaa83e0b9cb2e9ee4cc",
+   "sha256": "06nsaxyzvgdjp3wy4hrjcyi904dwqk4wdvyfiprvgd93bqg18f46"
   },
   "stable": {
    "version": [
@@ -91145,6 +91497,30 @@
    "sha256": "0pnliw02crqw8hbg088klz54z6s1ih8q2lcn9mq5f12xi752hxm8"
   }
  },
+ {
+  "ename": "occult",
+  "commit": "3d2da2ccea43a1474cc23857f2d561528c26e1a3",
+  "sha256": "14x3sjinysamsvzjpmnk9zsi4j2mkg9gq2nmx4isz4vmrkwqvyjd",
+  "fetcher": "github",
+  "repo": "agzam/occult.el",
+  "unstable": {
+   "version": [
+    20260405,
+    2236
+   ],
+   "commit": "3d626126ede4fd017824d44a24a577fce171bcd0",
+   "sha256": "0xi17kd63ll514jxy215bn1wm0z4wv9di0m0rffc84p1m6x8cbl2"
+  },
+  "stable": {
+   "version": [
+    1,
+    1,
+    1
+   ],
+   "commit": "cebdb110fe90b24c5616389e0aaa18a936a70848",
+   "sha256": "1k3nl57fp56lf9m1983qwkl20v6qvfiwbi9izr2lgfdkb67lfxg7"
+  }
+ },
  {
   "ename": "occur-context-resize",
   "commit": "a2425d82b365784b17ab56af5f77c6095664c784",
@@ -91329,14 +91705,14 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20260116,
-    1531
+    20260327,
+    1514
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "47b626bcb7f1b2d2a5a1e4a740a659a89c2b2b1f",
-   "sha256": "123vhavra0c8iah1rjdhpc8lbmh3slskz0kjwb6f01rkkn7pwwyk"
+   "commit": "35f8e50dea185f4df0ac5ef08dd4ad26179c4e75",
+   "sha256": "1h9yyy9xlm2b980bczsk2jbi8brp12w4k4xqsj4g5bzmvcyw101n"
   },
   "stable": {
    "version": [
@@ -91544,11 +91920,11 @@
   "repo": "captainflasmr/ollama-buddy",
   "unstable": {
    "version": [
-    20260319,
-    1910
+    20260410,
+    950
    ],
-   "commit": "cc9fc377ef81e4f0120d8917ef503170149caf6c",
-   "sha256": "1kycdbfp80gmdvf235ciqf9z1b4zp0c8xs7ib2kjiqyhcyr3vsv2"
+   "commit": "3a1ac283ad640d66dbf358d6ea441d150e88de0c",
+   "sha256": "1x5sbag04y2vn6prrnssda6fy770wn0gizpa95mcln4vck2bhhpg"
   },
   "stable": {
    "version": [
@@ -93265,13 +93641,13 @@
   "unstable": {
    "version": [
     20251130,
-    300
+    328
    ],
    "deps": [
     "citeproc"
    ],
-   "commit": "452f467f044866b169314d6b691e22f95c94e2b5",
-   "sha256": "01payrd42n1qa1j6s2p5h48plq2y9n1bsmbk1h79a2k2jz78jlk3"
+   "commit": "b30e7fa63779ea6adf626227bc84c0b114e66c50",
+   "sha256": "1hbk2zkj0sjm0qlv9lzaacnkp90ajfrahh1wmxcd3qc1r2dcchkd"
   },
   "stable": {
    "version": [
@@ -93780,6 +94156,21 @@
    "sha256": "1ldyxxlgfm2zskjr06b5kppq560cy75ic2dh9si09hrsw3qj0m4s"
   }
  },
+ {
+  "ename": "org-dt",
+  "commit": "a22f0e2a14b3fba6809a818396735064fdee229a",
+  "sha256": "17cawkzxnyiicbp5pj02b7va9lpsr7y5j07n5820pg9yfnrx6gd7",
+  "fetcher": "codeberg",
+  "repo": "niqc/org-dynamic-templates",
+  "unstable": {
+   "version": [
+    20260330,
+    1927
+   ],
+   "commit": "aad20f4e6208077825f4b6cd8fc90dffcc1f5cbd",
+   "sha256": "1h1pb4a1jv1xkp8arw9ks1gvkmdppa8svc5bx06kkm81crbaqc5x"
+  }
+ },
  {
   "ename": "org-easy-img-insert",
   "commit": "659267d025351bd8afeefafc28f7f82aa308be78",
@@ -93902,11 +94293,14 @@
   "repo": "guanyilun/org-elp",
   "unstable": {
    "version": [
-    20260308,
-    1628
+    20260331,
+    1802
+   ],
+   "deps": [
+    "posframe"
    ],
-   "commit": "4a80371945c529a8765552cb589720518d2e3c3b",
-   "sha256": "075cydlbx5a2p9fnyvdcjm4w9cbzwqx26bkdc0n6pf0ng92zhycc"
+   "commit": "ff2570307654a13f5818ddc110423ed51436449c",
+   "sha256": "07acwa3nm3p6x54qvrnbvfjyis3k74899z7ndg8g96wnv62xbwga"
   },
   "stable": {
    "version": [
@@ -93968,26 +94362,26 @@
   "repo": "skx/org-eval",
   "unstable": {
    "version": [
-    20260316,
-    820
+    20260323,
+    1823
    ],
    "deps": [
     "org"
    ],
-   "commit": "013ecc4a6aca3527e1bd0faa44ea88ad4c02ecf1",
-   "sha256": "14x7rqf4iaxi7wivmv3x752pd0ffc7gv4wsfsf7z4c4x1aavbrvl"
+   "commit": "8f98e5412e9eed6d6567f3610cd13e7d149782a7",
+   "sha256": "0jkw2zs7jycn69x3h7zag4qa01wx4k83m4ffc7wi1cpc48350j02"
   },
   "stable": {
    "version": [
     0,
     3,
-    5
+    6
    ],
    "deps": [
     "org"
    ],
-   "commit": "013ecc4a6aca3527e1bd0faa44ea88ad4c02ecf1",
-   "sha256": "14x7rqf4iaxi7wivmv3x752pd0ffc7gv4wsfsf7z4c4x1aavbrvl"
+   "commit": "8f98e5412e9eed6d6567f3610cd13e7d149782a7",
+   "sha256": "0jkw2zs7jycn69x3h7zag4qa01wx4k83m4ffc7wi1cpc48350j02"
   }
  },
  {
@@ -94232,6 +94626,36 @@
    "sha256": "0bh1abrw2xbbdj0pf20hw1pkmh3zmgszy9sp087l3kq90rbspvwi"
   }
  },
+ {
+  "ename": "org-grimoire",
+  "commit": "ba50bf005d1d9e4d5db495b9696ad849ba396a99",
+  "sha256": "1g05pnfaxh78fv7vj0blxb9cl4jx99f1cc71kwp6gvsdz9zj0djf",
+  "fetcher": "github",
+  "repo": "spiperac/org-grimoire",
+  "unstable": {
+   "version": [
+    20260402,
+    309
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "0a15e6be54ded80882b4b25d00c48c29b34f4692",
+   "sha256": "0d2bl2dq4pi5pghnhbfpzvwxjrh8r398ag9n6jbiiphcpgsy3lin"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "0a15e6be54ded80882b4b25d00c48c29b34f4692",
+   "sha256": "0d2bl2dq4pi5pghnhbfpzvwxjrh8r398ag9n6jbiiphcpgsy3lin"
+  }
+ },
  {
   "ename": "org-gtd",
   "commit": "fe40ab5db55ea63b9d4910339b5ef764d54e2e59",
@@ -94571,6 +94995,24 @@
    "sha256": "0srhfw3rcq7k9vrl9wf20a75hzcarcq3ni9nnkrchym66fj76psb"
   }
  },
+ {
+  "ename": "org-invox",
+  "commit": "e30770357a1458436906899fa66c27a2679421d3",
+  "sha256": "1af3lr05rwrr9agcanlpnibnk7wn5n7w93lw6rkx9m9gnlgai7q4",
+  "fetcher": "github",
+  "repo": "a-manumohan/org-invox",
+  "unstable": {
+   "version": [
+    20260408,
+    1633
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "6725996a43a1f223caf202eed9d81efd08adf5a7",
+   "sha256": "0yd5gadhb0s2y8r2n8p2l98k7lygfcr58llb4mw3arri88gc1a6q"
+  }
+ },
  {
   "ename": "org-iv",
   "commit": "66dfdd37cd5e58e25d259c5bf925418eb9cd26d0",
@@ -94949,11 +95391,11 @@
   "repo": "Anoncheg1/emacs-org-links",
   "unstable": {
    "version": [
-    20260318,
-    1645
+    20260329,
+    1731
    ],
-   "commit": "fa60c3a7a272ad4227337827f17c13d3cf970b33",
-   "sha256": "1wrw9y7ch461gw8zqwxsc546bx1madagmammmnbz9xdmqg5m3x1l"
+   "commit": "2de5fe6f9616556b0aa0d584930673763430ade9",
+   "sha256": "1g1my6cqcdlc5vms055navjg40mij5d1rdfcw3a4amqpm4fl006b"
   },
   "stable": {
    "version": [
@@ -95077,16 +95519,16 @@
   "repo": "meedstrom/org-mem",
   "unstable": {
    "version": [
-    20260317,
-    1525
+    20260326,
+    1145
    ],
    "deps": [
     "el-job",
     "llama",
     "truename-cache"
    ],
-   "commit": "7f85d407804b7f7ca56de23fef3d5599815ba104",
-   "sha256": "0cvyx5s2yk09kz6xsi39rbp9w6qlvmqd1h4fm1xp1hggpqcgjs6g"
+   "commit": "07094dac902e452d59533e4d01e8177afaa0cfd1",
+   "sha256": "09c2s9yz3288g0z66wxqhhk7nwwqri7wgprk3k9h41l0l2hswssc"
   },
   "stable": {
    "version": [
@@ -95206,15 +95648,15 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20260309,
-    1546
+    20260325,
+    721
    ],
    "deps": [
     "compat",
     "org"
    ],
-   "commit": "f514a2570da0f7a8ff0d72641458dbcf96ccf702",
-   "sha256": "16i1nwdilhpjlphpbwi8vjfwfb721gm0mm37hjx570wx4sskvg30"
+   "commit": "0e385ab42887b8589292527735ccd4d2345fa904",
+   "sha256": "1kdbaxx11gc8q52szfs9hp3is17v04z0jr147d06sxmky5rigphx"
   },
   "stable": {
    "version": [
@@ -95732,26 +96174,26 @@
   "repo": "skx/org-people",
   "unstable": {
    "version": [
-    20260319,
-    849
+    20260326,
+    432
    ],
    "deps": [
     "org"
    ],
-   "commit": "b14ce622b9c865e1641b5de2b2575222dd70c0b6",
-   "sha256": "0xj49jsrxkj2zcl78m20v8v3ww6vm0wrka1bvcir2nhkh9y4hyzn"
+   "commit": "95f1695fc8c01eadd1784b1d452e1052596a2149",
+   "sha256": "0czwc9qnax21dwm3mcb8l82dk9fdw7wchk2vpvx5mf811i7gyz6v"
   },
   "stable": {
    "version": [
     2,
-    9,
+    11,
     0
    ],
    "deps": [
     "org"
    ],
-   "commit": "b14ce622b9c865e1641b5de2b2575222dd70c0b6",
-   "sha256": "0xj49jsrxkj2zcl78m20v8v3ww6vm0wrka1bvcir2nhkh9y4hyzn"
+   "commit": "95f1695fc8c01eadd1784b1d452e1052596a2149",
+   "sha256": "0czwc9qnax21dwm3mcb8l82dk9fdw7wchk2vpvx5mf811i7gyz6v"
   }
  },
  {
@@ -96153,28 +96595,28 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20260116,
-    1525
+    20260327,
+    1502
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "07bd4a2bfab91ccd289633e9261c9a1a4e515b2a",
-   "sha256": "057gva3l54jkfddni8haiaf6pkkd9czfygnw8mfb2xs53cg3m1n8"
+   "commit": "85088676736b9884f7c330777560be3435bc53a7",
+   "sha256": "12qnr5k4y51q83y8fqrfn8ha7mrmdvv1blp9prrdrbqhhlcjq6q4"
   },
   "stable": {
    "version": [
     3,
-    38,
+    39,
     0
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "07bd4a2bfab91ccd289633e9261c9a1a4e515b2a",
-   "sha256": "057gva3l54jkfddni8haiaf6pkkd9czfygnw8mfb2xs53cg3m1n8"
+   "commit": "85088676736b9884f7c330777560be3435bc53a7",
+   "sha256": "12qnr5k4y51q83y8fqrfn8ha7mrmdvv1blp9prrdrbqhhlcjq6q4"
   }
  },
  {
@@ -96586,27 +97028,27 @@
   "repo": "yad-tahir/org-roam-latte",
   "unstable": {
    "version": [
-    20260315,
-    900
+    20260407,
+    512
    ],
    "deps": [
     "inflections",
     "org-roam"
    ],
-   "commit": "6cc41b3e20f8ec7762241774e7235f0e75fc2b7c",
-   "sha256": "00p1ywk5fq8h77p69sbh4jmhy4f2kgd2x8shj7prz8hjfpg4qrhj"
+   "commit": "89b979be06195a435ab8dd8762c09221f96a5fd5",
+   "sha256": "1yd2mf1xvig0bs6sf8nqwi0d5am24yr3n32s9isqwd17bkiaqg13"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
    "deps": [
     "inflections",
     "org-roam"
    ],
-   "commit": "28df5361d8b90b1ee739a11c6c1accdcb58cb08d",
-   "sha256": "18g8whpi4327ccm3zxxx0fb0kdbvcrv445fdxm9fbhz701qz0dzr"
+   "commit": "89b979be06195a435ab8dd8762c09221f96a5fd5",
+   "sha256": "1yd2mf1xvig0bs6sf8nqwi0d5am24yr3n32s9isqwd17bkiaqg13"
   }
  },
  {
@@ -96617,8 +97059,8 @@
   "repo": "ahmed-shariff/org-roam-ql",
   "unstable": {
    "version": [
-    20260320,
-    0
+    20260322,
+    808
    ],
    "deps": [
     "dash",
@@ -96627,8 +97069,8 @@
     "s",
     "transient"
    ],
-   "commit": "a1ce63cabf6a9352098750fcbc4a719f676717be",
-   "sha256": "022dwbi8vc04ylrmh3nqs55smgkpkf3dz77bzpam3hx4zibjqzgw"
+   "commit": "b6b6a25029503c27c2d4e4e0ca17a0ab82611470",
+   "sha256": "1zqpr2hvxisk0lqf6j9ak79s338wwlf4xbvkqh752pm5idlia7fj"
   },
   "stable": {
    "version": [
@@ -96654,8 +97096,8 @@
   "repo": "ahmed-shariff/org-roam-ql",
   "unstable": {
    "version": [
-    20251030,
-    2042
+    20260322,
+    808
    ],
    "deps": [
     "org-ql",
@@ -96664,8 +97106,8 @@
     "s",
     "transient"
    ],
-   "commit": "cdf6b11279783346607542dfac07c74d8651a650",
-   "sha256": "1g91khfa5gmj0n52rr1zw42c6acv4djxvwcmndkf4px549h6mvh0"
+   "commit": "b6b6a25029503c27c2d4e4e0ca17a0ab82611470",
+   "sha256": "1zqpr2hvxisk0lqf6j9ak79s338wwlf4xbvkqh752pm5idlia7fj"
   },
   "stable": {
    "version": [
@@ -96958,6 +97400,30 @@
    "sha256": "1gmn5gmr74y5gfggmcngkqp2klg7f0fff68ajwi9f351z5iw4fiw"
   }
  },
+ {
+  "ename": "org-snitch",
+  "commit": "cd8a9337934f8be30c0c5bc13a039c691f910ffd",
+  "sha256": "01sif4r2h8amv50x42ip79jjhhhbscg9c3i88y3fwf2xz16ixp52",
+  "fetcher": "github",
+  "repo": "morazotti/org-snitch",
+  "unstable": {
+   "version": [
+    20260322,
+    1759
+   ],
+   "commit": "dfe8812bb37cd1c1bd959c5396a1e69678e41dce",
+   "sha256": "0h7gffpjbd3vyhqz7pvfycm3a2ck1xrivfqb1b20q8gp9k7fl8yk"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "commit": "dfe8812bb37cd1c1bd959c5396a1e69678e41dce",
+   "sha256": "0h7gffpjbd3vyhqz7pvfycm3a2ck1xrivfqb1b20q8gp9k7fl8yk"
+  }
+ },
  {
   "ename": "org-snooze",
   "commit": "fd04816fb53fe01fa9924ec928c1dd41f2219d6a",
@@ -97446,6 +97912,36 @@
    "sha256": "1y2lilr1yjfcrbb6vhc2h8vknh0pwrfrwajim1h8c0xcc6ilzl9g"
   }
  },
+ {
+  "ename": "org-tag-cloud",
+  "commit": "f2be16a72495ef3b9534aa270dd9a7ea935d4a68",
+  "sha256": "0rnja0wqqfjkrwmlsnw4yv6ics5fpvj8amhvppqd2ahwi7kvka7i",
+  "fetcher": "github",
+  "repo": "skx/org-tag-cloud",
+  "unstable": {
+   "version": [
+    20260323,
+    1823
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "8e1a9f3e868011551a0f7d00b3ae4771dac93809",
+   "sha256": "193pghwkha6igh61wd4zrd54l14znxi4yr3rkfsxv15f418ixkxq"
+  },
+  "stable": {
+   "version": [
+    0,
+    4,
+    2
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "8e1a9f3e868011551a0f7d00b3ae4771dac93809",
+   "sha256": "193pghwkha6igh61wd4zrd54l14znxi4yr3rkfsxv15f418ixkxq"
+  }
+ },
  {
   "ename": "org-tag-tree",
   "commit": "b0b4cfd78d786dab342c2661fd477ed028902ba6",
@@ -98148,16 +98644,16 @@
   "repo": "p-snow/org-web-track",
   "unstable": {
    "version": [
-    20260215,
-    734
+    20260322,
+    1122
    ],
    "deps": [
     "enlive",
     "gnuplot",
     "request"
    ],
-   "commit": "2c4215499c0851e85b480bc19e96a236fb9af8f1",
-   "sha256": "1al99lixw56yg5wvg6x3rvclkvfncgs6rz6ry6iniam62pdhp80s"
+   "commit": "d61668bb9059da8c6d1e69ce980a14ca9da137dc",
+   "sha256": "06640x9bc1dw3csc1jizbd1pydbf7ml1s9gv0r8vl3wi0yc84d1f"
   },
   "stable": {
    "version": [
@@ -98216,14 +98712,14 @@
   "repo": "colonelpanic8/org-window-habit",
   "unstable": {
    "version": [
-    20260309,
-    29
+    20260406,
+    1805
    ],
    "deps": [
     "dash"
    ],
-   "commit": "6d6ccdc7528c4eaf820bfceac8c4de7c7eaa07bd",
-   "sha256": "1fv72yxgqp5rgpr2qfx09v30k5kimfvsx2i41hngcvnhp2xxplyc"
+   "commit": "dcf1d7b896bd2c0a706c00c0d0daab2fa9e49828",
+   "sha256": "1016w3zar3l5ry7fvvvidk4fb2hxbb54yizj1583ca57yf40qxid"
   },
   "stable": {
    "version": [
@@ -98670,8 +99166,8 @@
   "repo": "magit/orgit-forge",
   "unstable": {
    "version": [
-    20260101,
-    1854
+    20260401,
+    1227
    ],
    "deps": [
     "compat",
@@ -98681,14 +99177,14 @@
     "org",
     "orgit"
    ],
-   "commit": "c2116b8701498bd11d8674065a5429d844985e46",
-   "sha256": "02cka68jrxcdzm12j7912zfgjj5ayw9avm6r59j59nc2kin3khmc"
+   "commit": "8e4496d7f7f84fab3e36d10883386c02f43a67e7",
+   "sha256": "0fawwd2yys89kyp1q03xng9azgmbdai067m60x0agahrpvgdrysm"
   },
   "stable": {
    "version": [
     1,
     1,
-    1
+    2
    ],
    "deps": [
     "compat",
@@ -98698,8 +99194,8 @@
     "org",
     "orgit"
    ],
-   "commit": "c2116b8701498bd11d8674065a5429d844985e46",
-   "sha256": "02cka68jrxcdzm12j7912zfgjj5ayw9avm6r59j59nc2kin3khmc"
+   "commit": "8e4496d7f7f84fab3e36d10883386c02f43a67e7",
+   "sha256": "0fawwd2yys89kyp1q03xng9azgmbdai067m60x0agahrpvgdrysm"
   }
  },
  {
@@ -98879,11 +99375,11 @@
   "repo": "tbanel/orgaggregate",
   "unstable": {
    "version": [
-    20260312,
-    1015
+    20260330,
+    745
    ],
-   "commit": "8e6849888d2a35979dbd4295bf7478ae8057a6a1",
-   "sha256": "0mzaagfzsgj9wzg8pj7kg0jgkpgrhqj36v2gdfl3cvlz4yshvpjv"
+   "commit": "7a60cba3f26681c4c57ebb79593ff9a8d587db5c",
+   "sha256": "10cc88wrxvlrh48q2sla1zlwaqxcrc0s6nkrxx37kgirdg6wiz6h"
   }
  },
  {
@@ -98894,11 +99390,11 @@
   "repo": "tbanel/orgtblasciiplot",
   "unstable": {
    "version": [
-    20260126,
-    1121
+    20260320,
+    2046
    ],
-   "commit": "e9583daf44a9b1c88e767aa792527e6f21acb0a4",
-   "sha256": "0b9b9fk1h4wifl2x2s6s9jdvmkw18r0c4jgw643jlf9zwkb4l696"
+   "commit": "8d8959d54343e93f7e578daa34ac315ece9ef8aa",
+   "sha256": "1cpsksd05z1fh70wq8mrq2x7z7j978w3aj2avvf2d55pwq64b7g9"
   }
  },
  {
@@ -98924,11 +99420,11 @@
   "repo": "tbanel/orgtbljoin",
   "unstable": {
    "version": [
-    20260319,
-    917
+    20260330,
+    846
    ],
-   "commit": "009bf5cb5d93555cb662b0869f5e27482fbf8f8b",
-   "sha256": "0zr7sa2pwd5s7fnx4b46dlvf924rjrjraicjj7zcdp7hrxixzgzv"
+   "commit": "c4a48b1e5056e58b17231bb672d25c6a3be6e681",
+   "sha256": "1sq46888344akp56p6x7yj9l3h7g7d21n520db2wb6kkhf7vxwrv"
   }
  },
  {
@@ -99434,20 +99930,20 @@
   "repo": "jamescherti/outline-indent.el",
   "unstable": {
    "version": [
-    20260314,
-    1908
+    20260324,
+    59
    ],
-   "commit": "812bc835cb45785e1d0f3bc88157bc4af11f55a8",
-   "sha256": "1arfvfh8nk8957qmhd9cs5prh9pf15iqxq92n96iii84r1pa1v60"
+   "commit": "85d1f66e82454829fcda5aa40334bb47be10586c",
+   "sha256": "1r12xvlxr6mylz0jkc63hwdsapw73xcqvqry5xbyqc6d778m0zsz"
   },
   "stable": {
    "version": [
     1,
     1,
-    7
+    8
    ],
-   "commit": "75e1b5d41e7b18ce1c04ec33a20af2fbed5baa96",
-   "sha256": "1pwnvpwq8x6rcjbxv79l2qiw4zf8i75n0yddbhpmivz5qcc6jsjs"
+   "commit": "85d1f66e82454829fcda5aa40334bb47be10586c",
+   "sha256": "1r12xvlxr6mylz0jkc63hwdsapw73xcqvqry5xbyqc6d778m0zsz"
   }
  },
  {
@@ -99659,8 +100155,8 @@
   "repo": "vale981/overleaf.el",
   "unstable": {
    "version": [
-    20260122,
-    1439
+    20260406,
+    118
    ],
    "deps": [
     "plz",
@@ -99668,14 +100164,14 @@
     "webdriver",
     "websocket"
    ],
-   "commit": "933a0185e9d13d9ae7fc5271f0b4a4113aab6eca",
-   "sha256": "0ci7pz6m6730hl95vnjcgk7lk89550r7mfpasrbpj6x1sawgjl4w"
+   "commit": "dc88dd79b016c90297912a81035b6ca685cc9136",
+   "sha256": "1c5bvfkf1rsh8rwskf809mi9k8448a46w8wkf5w5af8xwfsd9mng"
   },
   "stable": {
    "version": [
     1,
     1,
-    4
+    5
    ],
    "deps": [
     "plz",
@@ -99683,8 +100179,8 @@
     "webdriver",
     "websocket"
    ],
-   "commit": "515e45df1bec11e1c0cd2dc4810c48f8ad0685cb",
-   "sha256": "08mzrcjm74xfxpj3bjlfr3w1079xpkbp1wgyvgrdiz9zh5i2b352"
+   "commit": "dc88dd79b016c90297912a81035b6ca685cc9136",
+   "sha256": "1c5bvfkf1rsh8rwskf809mi9k8448a46w8wkf5w5af8xwfsd9mng"
   }
  },
  {
@@ -102356,11 +102852,11 @@
   "repo": "jamescherti/pathaction.el",
   "unstable": {
    "version": [
-    20260318,
-    1159
+    20260328,
+    1613
    ],
-   "commit": "9bc480c454ce615e48c7e83235bcb75b93eeac59",
-   "sha256": "1l3q34dm1yd8q5wlll5szywr7mxwzkfnj3rffrkjlsl9svalqypm"
+   "commit": "f3010d3485d7939f252dee59e4b335cb28e5069c",
+   "sha256": "0k9b4a9psbz4zdbnfriayklbhgqglwlagcamk0srizjhs08xrqhy"
   },
   "stable": {
    "version": [
@@ -102823,14 +103319,14 @@
   "repo": "emacsomancer/pdffontetc",
   "unstable": {
    "version": [
-    20260107,
-    2304
+    20260325,
+    1408
    ],
    "deps": [
     "pdf-tools"
    ],
-   "commit": "4adb8a339434f7c485dc38736c7c6461018876d4",
-   "sha256": "1ka1dd9fnif3c4hlms6cqymsqb5sb7n7fz4r37rimmvbqihbnkdz"
+   "commit": "b2db6c1377c080d9425836efa19690df3eb44516",
+   "sha256": "11kpb4k0xjnxxnf8dw1rvw2hnflag7w2k7a680gcvywpllp5zl6z"
   }
  },
  {
@@ -103088,11 +103584,11 @@
   "repo": "jamescherti/persist-text-scale.el",
   "unstable": {
    "version": [
-    20260215,
-    2013
+    20260326,
+    1609
    ],
-   "commit": "1d2983986a32da95c878ce05929f43ecc370c82c",
-   "sha256": "00d5yk0h3vzc2fc7n4g6rc7nw0hac9bzgi66c6q13rlhdjxz76zd"
+   "commit": "e835e76bad452b1e5a59eb9a0fef650e0680ab90",
+   "sha256": "0vvpd0vrzy2rk6xsqnfp65jbm1ls4z1v8syji6rlz2sfnkv94m73"
   },
   "stable": {
    "version": [
@@ -103313,14 +103809,14 @@
   "repo": "nex3/perspective-el",
   "unstable": {
    "version": [
-    20260211,
-    633
+    20260403,
+    538
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "64ef5eaaab9e7564e8b9788ce6d0e2359daf5dca",
-   "sha256": "1v22m3l7p89wsdy0ydv0w91v0h9wjl1v33gim756dz8zcx8m1p8y"
+   "commit": "230cabf4c1406569bac416cff9502ae23648e3f8",
+   "sha256": "0k7bfhjb71ippzrc65i0rbngj65wbhzl5rxygjshwf83rvfwimab"
   },
   "stable": {
    "version": [
@@ -103502,14 +103998,14 @@
   "repo": "emarsden/pg-el",
   "unstable": {
    "version": [
-    20260208,
-    1419
+    20260328,
+    1624
    ],
    "deps": [
     "peg"
    ],
-   "commit": "52888cb6120407654f248877b2a78a75f7df0d99",
-   "sha256": "19hh45mlb4j6a3ys3wvivj0bm5xy5vjwscnvn68b656b5jk5himh"
+   "commit": "67f50311947a54913d91852ebd6880dbe68930bc",
+   "sha256": "0w9a8y3s2dbmpqbbnxycxd38niqq2slzr26bfl4v1pfcm0w7skfz"
   },
   "stable": {
    "version": [
@@ -104094,21 +104590,21 @@
   "repo": "dnouri/pi-coding-agent",
   "unstable": {
    "version": [
-    20260318,
-    2333
+    20260405,
+    21
    ],
    "deps": [
     "markdown-table-wrap",
     "md-ts-mode",
     "transient"
    ],
-   "commit": "ee17ad8a1a757912238092771c96d59a9663000b",
-   "sha256": "1892s2iqbpd2xx5sa9ykk512xc753n8vsjw7dqzdvml6nxpg0fv1"
+   "commit": "ce067c80306616cc7c3bdf38f4c32c1a1d276e57",
+   "sha256": "1ggay80yn3vv6lmldsmzj6g6hs6zkgp21cw6rrzx7q3hxca2amw9"
   },
   "stable": {
    "version": [
     2,
-    1,
+    2,
     0
    ],
    "deps": [
@@ -104116,8 +104612,8 @@
     "md-ts-mode",
     "transient"
    ],
-   "commit": "f1a37010db89473b6edd81993beb4c1d5dfa300a",
-   "sha256": "1lj86d5s57g9916fc14xvsp6pladk023mzvwccrkypknyrqjlzvk"
+   "commit": "ce067c80306616cc7c3bdf38f4c32c1a1d276e57",
+   "sha256": "1ggay80yn3vv6lmldsmzj6g6hs6zkgp21cw6rrzx7q3hxca2amw9"
   }
  },
  {
@@ -104436,11 +104932,11 @@
   "repo": "Anoncheg1/pinyin-isearch",
   "unstable": {
    "version": [
-    20260222,
-    413
+    20260323,
+    1922
    ],
-   "commit": "a48376f1c48b827e3c373905621a669b98fa354c",
-   "sha256": "1813blixrjhnvs0hxnbkj177m3nrv1l3wdm51wqvfmxdjg6an067"
+   "commit": "935e582668d6a9a55fd9dd262d46ed1f2bb98f35",
+   "sha256": "0zvx6xn8sl8gx3n4kk3i13vq55v5qjmhaxhk5k63cagjh0pzyy47"
   },
   "stable": {
    "version": [
@@ -106693,8 +107189,8 @@
   "repo": "blahgeek/emacs-pr-review",
   "unstable": {
    "version": [
-    20251016,
-    1540
+    20260323,
+    1418
    ],
    "deps": [
     "ghub",
@@ -106702,8 +107198,8 @@
     "magit-section",
     "markdown-mode"
    ],
-   "commit": "d893429168b87003a99bf567932dce57fdac93fa",
-   "sha256": "0i29wh319an1dpyal6wvzs4n0qsx75k08msz6nf2c588lpxcnaxf"
+   "commit": "1bb67e6a10869ccef75812f421d35b0366d95cf5",
+   "sha256": "0crwh6dkh4rp7wlphaw74mnw6dh851l7xm01i6prx5pil02nwcbd"
   },
   "stable": {
    "version": [
@@ -110295,11 +110791,11 @@
   "repo": "psaris/q-mode",
   "unstable": {
    "version": [
-    20260319,
-    248
+    20260402,
+    210
    ],
-   "commit": "d83124b15200c297a9c34e01994bfd157372264e",
-   "sha256": "1m1ji72m5354s8cmzca5wzvcqvnvaz0v38g37q32cjag1fd3bsd1"
+   "commit": "2cc0745bf0cc4251db39b109e9d068eb5794d1eb",
+   "sha256": "0p77qgjvszyc8bslbd6z1sxkbnlygspd4ql6s4gg88ahirz7hi36"
   }
  },
  {
@@ -110648,11 +111144,11 @@
   "repo": "jamescherti/quick-sdcv.el",
   "unstable": {
    "version": [
-    20260221,
-    311
+    20260326,
+    1610
    ],
-   "commit": "d12901f87dd191fd6061abcb32cac31503da62be",
-   "sha256": "1bdp822rwz9xq9c5garfmn5afap32l9yr7lv7jgndib8qz3hgxf8"
+   "commit": "e28c59514500d61d825657fc735fbafce3599d32",
+   "sha256": "1bpgyry817zcbqilmbiiv3la11zszbvrhcy7826gif6rpyyq2wgi"
   },
   "stable": {
    "version": [
@@ -110779,25 +111275,19 @@
   "repo": "davep/quiz.el",
   "unstable": {
    "version": [
-    20190525,
-    1206
-   ],
-   "deps": [
-    "cl-lib"
+    20260408,
+    1543
    ],
-   "commit": "570bf53926d89282cdb9653bd5aa8fe968f92bbd",
-   "sha256": "1f752fsrk7z8q2dd40r46hzhhf1kyj0vid9g0vv5dkkzmabms59q"
+   "commit": "9630cfbf0c2a0ee47d5ea146aeac0fe62e8d4a37",
+   "sha256": "04kllq0ka8f8vs15g02q3kz4xjyvwznf8bd93sdjz4p7vky2j262"
   },
   "stable": {
    "version": [
     1,
-    5
-   ],
-   "deps": [
-    "cl-lib"
+    7
    ],
-   "commit": "570bf53926d89282cdb9653bd5aa8fe968f92bbd",
-   "sha256": "1f752fsrk7z8q2dd40r46hzhhf1kyj0vid9g0vv5dkkzmabms59q"
+   "commit": "9630cfbf0c2a0ee47d5ea146aeac0fe62e8d4a37",
+   "sha256": "04kllq0ka8f8vs15g02q3kz4xjyvwznf8bd93sdjz4p7vky2j262"
   }
  },
  {
@@ -111713,16 +112203,16 @@
   "repo": "realgud/realgud",
   "unstable": {
    "version": [
-    20260304,
-    254
+    20260407,
+    1610
    ],
    "deps": [
     "load-relative",
     "loc-changes",
     "test-simple"
    ],
-   "commit": "6a3c23764353a5f94a35f212a482b12346ea03d4",
-   "sha256": "08prfarigbbinjp8fgszrky79ss5npf535lqkggqvmb6qb420b2z"
+   "commit": "e391200705804aa035627672f5ae62d3c3113b16",
+   "sha256": "0pn2kmplbd88cnk106dv51x9p5gc6nw61crqakk0nz0wy1rs42q9"
   },
   "stable": {
    "version": [
@@ -112189,11 +112679,11 @@
   "repo": "ideasman42/emacs-recomplete",
   "unstable": {
    "version": [
-    20260108,
-    1321
+    20260403,
+    1048
    ],
-   "commit": "d580e7f0bdf885d3cc5948197ff6e1f4785aa712",
-   "sha256": "13gpjxb3bnl4lffs0rdxb87sxpvmm1lqmy7i8ylcxzz4rq8z0g2z"
+   "commit": "c0b1a38cceb3cd65c8e6004f527eba293caafeef",
+   "sha256": "1sx0bnjnapnp9nym9hnhxc981ifg5waxiv1palgcsxm0jrazxkm7"
   }
  },
  {
@@ -112304,14 +112794,14 @@
   "repo": "minad/recursion-indicator",
   "unstable": {
    "version": [
-    20260101,
-    1342
+    20260322,
+    18
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0f5fc36ea6c1312708b00ee3ac9817511150fc0b",
-   "sha256": "111ymis99rc5g91xzhqv2wfqp9fkdqldin4s37fb0hir9jmdsc5z"
+   "commit": "4805275937585102aba0047169f047032201c5b9",
+   "sha256": "0fs2xzpdj0prk8zc43biayk2yad4yyj07lq7qph1vfgv5dg308fv"
   },
   "stable": {
    "version": [
@@ -112836,11 +113326,11 @@
   "repo": "ideasman42/emacs-repeat-fu",
   "unstable": {
    "version": [
-    20260316,
-    936
+    20260403,
+    1127
    ],
-   "commit": "ffd6b69933e362a29967ed2967f12d474e39f887",
-   "sha256": "15m82baaksj25j4ink3nyqzwmxlk7rsjq8qvsj4v5267vr9qm0fn"
+   "commit": "ec9965832f4b94e635478fd6e67c29a523e2e36e",
+   "sha256": "0xymxdyj48q94zkk9igkcy8swmiad4l2rw2nwmsgrjkm0ccqmkfk"
   }
  },
  {
@@ -113105,20 +113595,20 @@
   "repo": "BHFock/repo-grep",
   "unstable": {
    "version": [
-    20260318,
-    2120
+    20260407,
+    1642
    ],
-   "commit": "a2908fda33afd2b72dea645702568aa9f013b731",
-   "sha256": "1p7mz0mbkz9l3xmlf4hyisprq3mfxivkzm9jcfhg9mcbg49023iy"
+   "commit": "237bba04c330e079f04bbd0f03721c97ccffec01",
+   "sha256": "1491ib66mxkrxmn6xmpmzp17d7cmagazy46s81dgbizkj3gyw7dn"
   },
   "stable": {
    "version": [
     1,
-    8,
+    11,
     0
    ],
-   "commit": "a2908fda33afd2b72dea645702568aa9f013b731",
-   "sha256": "1p7mz0mbkz9l3xmlf4hyisprq3mfxivkzm9jcfhg9mcbg49023iy"
+   "commit": "237bba04c330e079f04bbd0f03721c97ccffec01",
+   "sha256": "1491ib66mxkrxmn6xmpmzp17d7cmagazy46s81dgbizkj3gyw7dn"
   }
  },
  {
@@ -113271,11 +113761,11 @@
   "repo": "jjlee/rescript-mode",
   "unstable": {
    "version": [
-    20260319,
-    1332
+    20260405,
+    1650
    ],
-   "commit": "b69440f23faae21cfc3530008b440df88840619a",
-   "sha256": "1ljna77pikrh2msark4r4mqx0lmlx74ilid0sxbg5miga02nlrwd"
+   "commit": "f19e2638b6b34d323096597464f422d9e2ad795f",
+   "sha256": "1lzb67va7y0acdsrq9i03i1ww03mw81nsn0v55zl0p1zjwrmffkg"
   }
  },
  {
@@ -114528,6 +115018,21 @@
    "sha256": "1ww1ldxwpghkfri1j1y29nc2wp0yqszddhgv3k4knrnqla889ssq"
   }
  },
+ {
+  "ename": "ros-face",
+  "commit": "a36e96aebdf0f3dc9c366cf8543dac273a46785e",
+  "sha256": "16cmh4g2kk45al909m9piz99nazf2zris6pn2w9hj6crbscdyfw5",
+  "fetcher": "github",
+  "repo": "smallwat3r/emacs-ros-face",
+  "unstable": {
+   "version": [
+    20260327,
+    1536
+   ],
+   "commit": "9278a711a8846b665b3e385f6cc8c51afd3f64cb",
+   "sha256": "1kfkas0qvfkf3lkmwxbzlg1f1qjz6r1a6m23cjhc7wji1kyb313k"
+  }
+ },
  {
   "ename": "roseline-theme",
   "commit": "ed003ab9ae6be92e4a606a99ec05bf925e1b9a83",
@@ -114581,11 +115086,11 @@
   "repo": "vs-123/royal-hemlock-theme",
   "unstable": {
    "version": [
-    20260311,
-    434
+    20260403,
+    1452
    ],
-   "commit": "1e856571b97f2265654338581e58ee36a6fa81f5",
-   "sha256": "0g7wsmwgm426igg3v49j1i260qfy7nw4abaz4l8ql2kd4lqa9k7m"
+   "commit": "17f3a0a966a72f2f901c806f99ee25637ae8c711",
+   "sha256": "1vqaam97z64481vlhfmzih2d2nrj78vva9in8ims842ixbi4qjp0"
   }
  },
  {
@@ -115400,8 +115905,8 @@
   "repo": "emacs-rustic/rustic",
   "unstable": {
    "version": [
-    20260216,
-    440
+    20260407,
+    1712
    ],
    "deps": [
     "dash",
@@ -115414,8 +115919,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "eea94386bf0c7b55adc264faefdfb134ae2807b9",
-   "sha256": "1kl6wrdqj9i81q27m7v8il07sbzrxfcark7pmn4rmcdxs25g69ba"
+   "commit": "b6c7e095145bb1fd0dc9cfb90ce36884e944556d",
+   "sha256": "0x48sakq72grhqns378kl2d03k5hvkfxqq4nicygdbh4yxkgcr79"
   },
   "stable": {
    "version": [
@@ -116004,14 +116509,14 @@
   "repo": "openscad/emacs-scad-mode",
   "unstable": {
    "version": [
-    20260117,
-    1653
+    20260330,
+    717
    ],
    "deps": [
     "compat"
    ],
-   "commit": "546d1507cd131f55ca930de7ae1518884e8221f4",
-   "sha256": "19mn6z98c8s7mspa7j8xw7za33gmpsy4iw2r9xiggdv7yh6mh8h8"
+   "commit": "44481331536516e34940315f67fa58f99f62a589",
+   "sha256": "198m7xhyvjmqar9n7pmi7m36rvw47w2g218hkgzdkdlq55a17w32"
   },
   "stable": {
    "version": [
@@ -116929,11 +117434,11 @@
   "repo": "captainflasmr/selected-window-accent-mode",
   "unstable": {
    "version": [
-    20251205,
-    1215
+    20260326,
+    837
    ],
-   "commit": "cfdcf242e2967c131ac01da6565d70a367e10320",
-   "sha256": "1bkic3qasw8ps45qbj12qyzw7hi97vy2hci9cgqaw6qkyhjv4r6v"
+   "commit": "1ab6e720ee2c34035b5d0ab855c32d471f7ca849",
+   "sha256": "0avkn256njlzkn0hkr7l1rykcsrs8zgmpahnj6zm5z789200g7c2"
   },
   "stable": {
    "version": [
@@ -116956,19 +117461,20 @@
   "repo": "Anoncheg/selected-window-contrast",
   "unstable": {
    "version": [
-    20260315,
-    1748
+    20260330,
+    1542
    ],
-   "commit": "4b0e0c42ca343051fd2924b32a47b8c9179432a8",
-   "sha256": "1vpximcsa5kdgq67cagk1zbzyhbgy4cl2m7pbpr0ry64ql2q3bni"
+   "commit": "ccf6687020dae9a6c36af4a5ae53e79d56ad8719",
+   "sha256": "1f249nwkl3hqk5dyh1j21wqzg503cxd69ppfd9qb6p364lxmq3rv"
   },
   "stable": {
    "version": [
     0,
-    3
+    4,
+    1
    ],
-   "commit": "b5a15be393b6af4f74432d0b04a051af35f59272",
-   "sha256": "1y9ccqs9nwcrcylv97n0wbrdp2m7r37nzp22yx52q3vsc8l4c5jd"
+   "commit": "ccf6687020dae9a6c36af4a5ae53e79d56ad8719",
+   "sha256": "1f249nwkl3hqk5dyh1j21wqzg503cxd69ppfd9qb6p364lxmq3rv"
   }
  },
  {
@@ -117902,11 +118408,11 @@
   "repo": "xenodium/shell-maker",
   "unstable": {
    "version": [
-    20260318,
-    1948
+    20260330,
+    851
    ],
-   "commit": "55f829d179608a3c4b11e86427713d5be7c4bb58",
-   "sha256": "1qdgay3gh8nnimmhm9zyypfg5li4421my8gm725ixbb0giaz4p5l"
+   "commit": "6377cbdb49248d670170f1c8dbe045648063583e",
+   "sha256": "0v2iqvr2ywng5d22sw88k90i2jzl3cf2ybp9q6qpqirhvlsbgq19"
   },
   "stable": {
    "version": [
@@ -118235,11 +118741,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20251228,
-    2352
+    20260408,
+    652
    ],
-   "commit": "ec18c21418bf7c1be159bd3cf7e79a370d4be1f3",
-   "sha256": "00rkvr6cpisma5r6g88bq0im7qh9l30fy8r4g4wgs1k53lai7k68"
+   "commit": "ac4aeb3f7bf6d5a32127062b0ae311785fbc36ff",
+   "sha256": "0nh1cgh9dq8wm4ydb27zj2v1v3wczqx6dql6cz6azma10w1484l7"
   }
  },
  {
@@ -118365,11 +118871,11 @@
   "repo": "ideasman42/emacs-show-inactive-region",
   "unstable": {
    "version": [
-    20260115,
-    1215
+    20260410,
+    318
    ],
-   "commit": "e5e5db361ee93da72d96f2cc3d7c1c5bf52fbb96",
-   "sha256": "00h2fbg3k0vrmb1x87pk0g0bf785ldrpdx9186h0rhix4550vpfb"
+   "commit": "d2715aba9fb17e38651b434f0f71fa2234eb8576",
+   "sha256": "0q4qxazzvgjql6bcyv2awncgyb7f47yl738wi7ivr08hsf3k179k"
   }
  },
  {
@@ -119055,14 +119561,14 @@
   "repo": "vapniks/simple-call-tree",
   "unstable": {
    "version": [
-    20240713,
-    1008
+    20260321,
+    1821
    ],
    "deps": [
     "anaphora"
    ],
-   "commit": "90de7cb42e1dbfe295516e696df928966f1eede9",
-   "sha256": "19nbwrc2pg44qqryslm3mzjc3isxx1indmdxms39j71qzwgig6ad"
+   "commit": "e25817d4ee692ec32b637dfc5c0989aa7ada546d",
+   "sha256": "0dim6sijl8g5asbjm04420rnjiz7vxgv1x9q7m9r61x3v3cnpcm0"
   }
  },
  {
@@ -119347,11 +119853,11 @@
   "repo": "captainflasmr/simply-annotate",
   "unstable": {
    "version": [
-    20250703,
-    2055
+    20260409,
+    1122
    ],
-   "commit": "7fbeb4d76fd242ec0cdadca20857af5c43e2da5e",
-   "sha256": "1cxacx0nbqihnydxvzlj5i75nhdm7635qzlka5vzkjgrdzficy1q"
+   "commit": "dd3883222a4e214e82323bb091587aa48750ce71",
+   "sha256": "1qvg5alykhrsx7j69m69h87f6pyi00c2v1v6wk6pcw5sn37mh6j4"
   },
   "stable": {
    "version": [
@@ -119758,14 +120264,14 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20260314,
-    2235
+    20260329,
+    2133
    ],
    "deps": [
     "macrostep"
    ],
-   "commit": "3486e38e24deb3c092145478766d9d15ba8556a1",
-   "sha256": "1x7vdqhns601mnajbrxlqk5z22nvwady2zyj7g70zqapjzi4gdp9"
+   "commit": "b2832e7f37d712e23493b51662bc01d7bbd96e55",
+   "sha256": "1p2yhanmbw3l0cicmsdgjm1a307vvk287r3vzzgz0g16nb8b223k"
   },
   "stable": {
    "version": [
@@ -120075,11 +120581,11 @@
   "repo": "joaotavora/sly",
   "unstable": {
    "version": [
-    20251212,
-    0
+    20260402,
+    2249
    ],
-   "commit": "b01993cf1d6626d541998a77dd802483c9687789",
-   "sha256": "0hjskkxcg8g05al3xhsgpdzixya1ihdygmpb351z3qxbl93bj2xv"
+   "commit": "759c0ff8741ced8793257f2b7ed95a23e13e1407",
+   "sha256": "1h4s7jcj1ss17nrs8mlal36lw5fmb284fixygk8xj2sjgpg7wcyc"
   },
   "stable": {
    "version": [
@@ -121460,14 +121966,14 @@
   "repo": "hlissner/emacs-solaire-mode",
   "unstable": {
    "version": [
-    20251224,
-    423
+    20260403,
+    16
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "e44f11a1ff7489ea7173119d62de99b88e29c918",
-   "sha256": "0cc9sxnafvrw0f4inlgpc2nlj62kcw5v12wri98l0xqpchaag0a3"
+   "commit": "1bd0134194e48c8fe4089e9d505517935b2b15e3",
+   "sha256": "1ya579plwjrwxhzbwbsgc5wfx68blzpin78nhh1fz2grxzirp4d2"
   },
   "stable": {
    "version": [
@@ -121505,20 +122011,20 @@
   "repo": "bbatsov/solarized-emacs",
   "unstable": {
    "version": [
-    20250913,
-    451
+    20260329,
+    1559
    ],
-   "commit": "65f6772119462f2e91a9d70f0c4e1085bddd29c9",
-   "sha256": "0czcv8q323zgh3vkafwbj0gli9fp8wxcw42m5cimvwh5sqvm1snr"
+   "commit": "0972a0f1471ed67211b7c8918a3c049380050d7b",
+   "sha256": "17h3kncdkdnn2c64g0hlbl45yvv6vqvvy8akcgzn32iw7nlx7b9a"
   },
   "stable": {
    "version": [
     2,
-    0,
-    5
+    1,
+    0
    ],
-   "commit": "5d136736f76c85a83fef737d10ecd32af4d493fd",
-   "sha256": "0nwyax9dikpw4fcplnk0az9k1pk02wnhkadvfp325s7rl2j8y23b"
+   "commit": "0972a0f1471ed67211b7c8918a3c049380050d7b",
+   "sha256": "17h3kncdkdnn2c64g0hlbl45yvv6vqvvy8akcgzn32iw7nlx7b9a"
   }
  },
  {
@@ -122431,25 +122937,25 @@
   "repo": "dakra/speed-type",
   "unstable": {
    "version": [
-    20260318,
-    237
+    20260330,
+    1430
    ],
    "deps": [
     "compat"
    ],
-   "commit": "4acdd8d45c806305e8ca0b07807c8d60f5f8e52b",
-   "sha256": "0rwfp8gfrx0jgn3cl1pshryxr6klhh72lqjgb2ckdlp9jnynig62"
+   "commit": "f349c000c4d9541cc0e9dcf072555c7f4c9f9a46",
+   "sha256": "0y2vi01agwwjgklxsfaf1hh9q1mnn82s2rnkkmqnqrycpa0p1wzk"
   },
   "stable": {
    "version": [
     1,
-    6
+    7
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0e22fe420b5e24c2d0571896558b3d92c99f4736",
-   "sha256": "1aqgi20sh30f6bhjsmw921vgsbv9cxpsnpmv4mwqcgnhpa1iyf3z"
+   "commit": "2eb87803ed1349b10eef46ce0fe3eda0dbf42f00",
+   "sha256": "0jx43w36v10par4lz23pc9h1292dkzxcbcwbvvj9yn0rrchi1q9q"
   }
  },
  {
@@ -123159,11 +123665,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20260117,
-    910
+    20260403,
+    411
    ],
-   "commit": "4a54c3b6b74663864696c4755a7653af1c959337",
-   "sha256": "1pbaz14ykdshvh44hs2yl5ldsrawznpc2wbhg6vkwsv3j2a32540"
+   "commit": "272df3cae401da0853dc50344500b522f96a9286",
+   "sha256": "1rbisgin3vs2yicyxs0acf6j59hzrr14vddv89vf223r40ipgwqp"
   },
   "stable": {
    "version": [
@@ -123362,19 +123868,19 @@
   "repo": "WardBrian/stan-ts-mode",
   "unstable": {
    "version": [
-    20260316,
-    1347
+    20260320,
+    1817
    ],
-   "commit": "211f4cfedbb2edacf042f02ece41c0cc1da5cf34",
-   "sha256": "01mr4kmzdldlhkm6whj8n8d29v8yn56hhz95lmksddg575v2vm0w"
+   "commit": "14e85d2dd8930935899db4c3156db21c7980c613",
+   "sha256": "1d2j27sxqaxha0ibhi2g043g221r0cws8clhsv0xdvnz1nl81vqs"
   },
   "stable": {
    "version": [
     0,
-    1
+    2
    ],
-   "commit": "211f4cfedbb2edacf042f02ece41c0cc1da5cf34",
-   "sha256": "01mr4kmzdldlhkm6whj8n8d29v8yn56hhz95lmksddg575v2vm0w"
+   "commit": "8cc2b9680bf9f3fef7d740eb8115764510803f61",
+   "sha256": "0rq4hfg4i4prlj5g0sbmmd2pbks8v7azwdj8864y6ihqdwa98ag6"
   }
  },
  {
@@ -124040,20 +124546,20 @@
   "repo": "jamescherti/stripspace.el",
   "unstable": {
    "version": [
-    20260315,
-    1547
+    20260324,
+    55
    ],
-   "commit": "da2f6ffcbd88e43859d8c397753a0fc90b4b8c9f",
-   "sha256": "1jqcsn0fw67qml8mlwms6gs96dc2i8168vi2n4vyiw9pn133q12y"
+   "commit": "e77dadb7ad15e8eeff8c874118f8ce461b70dd44",
+   "sha256": "0vh45vhk873mqg2m9f6ym7n19r9d9wndd9zdr0g000qdbvmrmn9v"
   },
   "stable": {
    "version": [
     1,
     0,
-    3
+    4
    ],
-   "commit": "99004e3a2539686e7d714ef4f7290726f3ad6fe3",
-   "sha256": "0k80f1xqwcyaqjcwry54d61in6j8h81kysx6h2z956jj170gxpd2"
+   "commit": "e77dadb7ad15e8eeff8c874118f8ce461b70dd44",
+   "sha256": "0vh45vhk873mqg2m9f6ym7n19r9d9wndd9zdr0g000qdbvmrmn9v"
   }
  },
  {
@@ -124434,8 +124940,8 @@
   "repo": "kiyoka/Sumibi",
   "unstable": {
    "version": [
-    20260307,
-    127
+    20260408,
+    1334
    ],
    "deps": [
     "deferred",
@@ -124443,13 +124949,13 @@
     "popup",
     "unicode-escape"
    ],
-   "commit": "9a0b51f9a6b5147228e9c928646cf2843c2f429b",
-   "sha256": "0cnl21ssgzhwg58gi3k3x5513alsyhhrhmsq397adah0z9vsdkgh"
+   "commit": "e52bd87416458bd8bb920b33fac9afdee27140d5",
+   "sha256": "0zbpycvymqhjx8jrfq9rszl9yyvjjk35a2fkd45ghg7kfcqhlsk3"
   },
   "stable": {
    "version": [
-    5,
-    4,
+    6,
+    0,
     0
    ],
    "deps": [
@@ -124458,8 +124964,8 @@
     "popup",
     "unicode-escape"
    ],
-   "commit": "9a0b51f9a6b5147228e9c928646cf2843c2f429b",
-   "sha256": "0cnl21ssgzhwg58gi3k3x5513alsyhhrhmsq397adah0z9vsdkgh"
+   "commit": "e52bd87416458bd8bb920b33fac9afdee27140d5",
+   "sha256": "0zbpycvymqhjx8jrfq9rszl9yyvjjk35a2fkd45ghg7kfcqhlsk3"
   }
  },
  {
@@ -126332,11 +126838,11 @@
   "repo": "antonhibl/tardis-theme",
   "unstable": {
    "version": [
-    20230212,
-    2152
+    20260401,
+    2230
    ],
-   "commit": "352b1579d13e99cff9367b08208c1e241d76c89e",
-   "sha256": "1faccksanpla4agr2br36hghlvin3dnmqmp4hjlai8spjs8jvkbq"
+   "commit": "15deab6b9234eb5e44ac8ecce0d307effa19c970",
+   "sha256": "0llk7lan5wjpc51s833b0d0kx94gvai4g0h5qmz56qjlzlx0lb1c"
   }
  },
  {
@@ -126553,15 +127059,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20260305,
-    320
+    20260409,
+    1708
    ],
    "deps": [
     "transient",
     "visual-fill-column"
    ],
-   "commit": "d5a52a1a9f76cc4a4c601b48544d28afa8f55a80",
-   "sha256": "0fpnbbaaffvicpi79qnmck6qrn3zf1ch37j8slw69blg5i3am1wz"
+   "commit": "59e919e65ef123fd26c937a9bbba1aaf80b96458",
+   "sha256": "1rbhkvhmnzb2fsgjia6x37x661l7gpmz2bv2pah4952q58vlvx7p"
   },
   "stable": {
    "version": [
@@ -127526,6 +128032,21 @@
    "sha256": "08g7fan1y3wi4w7cdij14awadqss6prqg3k7qzf0wrnbm13dzhmk"
   }
  },
+ {
+  "ename": "tetris-60",
+  "commit": "24e1db14ccfcbb79730cc9fb195f026643c31ea9",
+  "sha256": "19f7xqxczbr0jsfy803h0p840h2sjg6qifbigw0hlqqi9kx0vhi4",
+  "fetcher": "github",
+  "repo": "suxiaogang223/tetris-60",
+  "unstable": {
+   "version": [
+    20260329,
+    1134
+   ],
+   "commit": "7e56b57ef4bd769235ab60aaa77029239cc568b4",
+   "sha256": "0fh3h1cz5zi4gjn24i1y1djbr851v3kx3kpq63gg16mhksn8cg82"
+  }
+ },
  {
   "ename": "tex-smart-umlauts",
   "commit": "be27e728327016b819535ef8cae10020e5a07c2e",
@@ -127917,25 +128438,25 @@
   "repo": "davep/thinks.el",
   "unstable": {
    "version": [
-    20170802,
-    1128
+    20260331,
+    1814
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "15e0437f5b635bdcf738ca092e26aa6d8ecdba36",
-   "sha256": "1i2i8c53z8n48407jaz641adszv13yjg8cvq4k3hijddp651k555"
+   "commit": "60c3d0adaabe78ea705466077fcdb2f7dcb15dde",
+   "sha256": "05m3dqwgz074gfqg512kzw5glcg182s77alg8y5fqqx4dcihzmnn"
   },
   "stable": {
    "version": [
     1,
-    12
+    13
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "7bdc418ff946d0cc9ea4cc73d38b3c71ffaa838d",
-   "sha256": "0wf3nikpnn0yivlmp6plyaiydm56mp3f91lljb1kay64nqgnfq65"
+   "commit": "60c3d0adaabe78ea705466077fcdb2f7dcb15dde",
+   "sha256": "05m3dqwgz074gfqg512kzw5glcg182s77alg8y5fqqx4dcihzmnn"
   }
  },
  {
@@ -128003,21 +128524,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20260316,
-    1127
+    20260406,
+    813
    ],
-   "commit": "ee54e1eff8d408680029621a22c57087eb46458d",
-   "sha256": "1wf7ap4h4jggc1k1x2cbcy9dfyh3g12fl60nskvm3yi2h9hw7c5x"
+   "commit": "a7c84a7072e9b839def6239da266315c08bce5fa",
+   "sha256": "0ipqrkm5xv5sln3rc3zayv1zaq9vh7j9z7xz8rnld4ls1sa76cyg"
   },
   "stable": {
    "version": [
     2026,
-    3,
-    16,
+    4,
+    6,
     0
    ],
-   "commit": "ee54e1eff8d408680029621a22c57087eb46458d",
-   "sha256": "1wf7ap4h4jggc1k1x2cbcy9dfyh3g12fl60nskvm3yi2h9hw7c5x"
+   "commit": "a7c84a7072e9b839def6239da266315c08bce5fa",
+   "sha256": "0ipqrkm5xv5sln3rc3zayv1zaq9vh7j9z7xz8rnld4ls1sa76cyg"
   }
  },
  {
@@ -128222,6 +128743,21 @@
    "sha256": "1qxhrm852j93sqi1lznlrjn7s0vscsixm48g46ja70gl320chyzm"
   }
  },
+ {
+  "ename": "tiles",
+  "commit": "42f93817ad8bd73b531a3eb8de772da82dc51f0d",
+  "sha256": "1sxhycka1cffpq3x5j20s6b1byfg9gfdkxjazwn8g62d3xchi4m9",
+  "fetcher": "github",
+  "repo": "ctanas/tiles",
+  "unstable": {
+   "version": [
+    20260315,
+    2112
+   ],
+   "commit": "f77e2cf19b4895cd7da50922db3a622e3b848ec8",
+   "sha256": "0yyxdl2qvncghhic7h9n99hv7hqxkrq075d9m35ipiqr36461867"
+  }
+ },
  {
   "ename": "time-block",
   "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
@@ -129082,21 +129618,21 @@
   "repo": "gongo/emacs-toml",
   "unstable": {
    "version": [
-    20260316,
-    1129
+    20260321,
+    1321
    ],
-   "commit": "141a5f24ac6e727955393f749217c46c9c497087",
-   "sha256": "1qasp94yi76xwf98nvcjvbyak1325ighcc6ffa7b9j2sk07897v7"
+   "commit": "77d7ef684515c1b93ae23f52c450e7496ac4eb14",
+   "sha256": "0kk2g1a2mry56sfagr6k70pmr3s2idppc2552z1x4p9k9crpz7fk"
   },
   "stable": {
    "version": [
     1,
-    0,
+    1,
     0,
     0
    ],
-   "commit": "0b733e42afa655f507ea7a9eb7197345e51c6e74",
-   "sha256": "1fcbbbsgjckvaxa51gc0v18wm3cwg1zr3kh2y3fvziw63bdnwadw"
+   "commit": "77d7ef684515c1b93ae23f52c450e7496ac4eb14",
+   "sha256": "0kk2g1a2mry56sfagr6k70pmr3s2idppc2552z1x4p9k9crpz7fk"
   }
  },
  {
@@ -129776,16 +130312,16 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20260317,
-    1412
+    20260401,
+    2145
    ],
    "deps": [
     "compat",
     "cond-let",
     "seq"
    ],
-   "commit": "c8e4251fd165acd32e014e6310f2219991bea357",
-   "sha256": "030ppzwfwi32d1rcx3qd77yk5vfx9g2vfx1cj78i6z6ysrxcd50w"
+   "commit": "8b14203107950d6eba0e17d14867e05547725219",
+   "sha256": "0khb5pzipnhb21s7wdq42mx9pbsq6fqljz3xhqdsgbjbxx1p6fcl"
   },
   "stable": {
    "version": [
@@ -130254,26 +130790,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20260316,
-    32
+    20260405,
+    1707
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "adddf398dd86631362fb7489bce10ef256d38f63",
-   "sha256": "0j264b08sfg4zbwinr87mc9pg4ahcaxki21kf3mq1zqa65ld8645"
+   "commit": "af477536132d2df4ddd2754b4a53e32b914a84cc",
+   "sha256": "02g5xwbq2m2m09296i9kfiy1sr212lr33x3j1gs6f9anw0kyq622"
   },
   "stable": {
    "version": [
     0,
     13,
-    34
+    41
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "adddf398dd86631362fb7489bce10ef256d38f63",
-   "sha256": "0j264b08sfg4zbwinr87mc9pg4ahcaxki21kf3mq1zqa65ld8645"
+   "commit": "af477536132d2df4ddd2754b4a53e32b914a84cc",
+   "sha256": "02g5xwbq2m2m09296i9kfiy1sr212lr33x3j1gs6f9anw0kyq622"
   }
  },
  {
@@ -130284,26 +130820,26 @@
   "repo": "purplg/treebundel",
   "unstable": {
    "version": [
-    20250515,
-    2241
+    20260404,
+    2133
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5c98d9aac3b3859bdfb490436dd8225aaa6f5ae9",
-   "sha256": "1d510k2cydlslb8ws8zhdmca3vvmnawwgaa2dp5ljq04r71aals9"
+   "commit": "35e55a21914772e2f125fd1c4682f7e239f192d3",
+   "sha256": "1ipypcrc2xgyrvwv6hk3hvwrkamsf4rrpnm13xczz19bqp1svjqp"
   },
   "stable": {
    "version": [
     0,
     3,
-    0
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7b4613878815f8e26aaf17007228aa9063a4e82d",
-   "sha256": "0fpmm3jb95lksamxqz9850x2vcmcvq6bx29sn0fci6ny4cvpnq5k"
+   "commit": "35e55a21914772e2f125fd1c4682f7e239f192d3",
+   "sha256": "1ipypcrc2xgyrvwv6hk3hvwrkamsf4rrpnm13xczz19bqp1svjqp"
   }
  },
  {
@@ -131111,11 +131647,20 @@
   "repo": "davorg/tt-mode",
   "unstable": {
    "version": [
-    20130804,
-    1110
+    20260403,
+    1450
+   ],
+   "commit": "39f907c67d049c3c5d31db0b0b16e84edc323005",
+   "sha256": "0rpfnx42v79i0jfv0m6lmjlmadc474z8ais1q93rcg1ycpbj55p6"
+  },
+  "stable": {
+   "version": [
+    1,
+    2,
+    0
    ],
-   "commit": "85ed3832e7eef391f7879d9990d59c7a3493c15e",
-   "sha256": "1gvqxk67cf779szyg907815i4m9jzrpmn5cnsmnwd62k3r3z4nxm"
+   "commit": "39f907c67d049c3c5d31db0b0b16e84edc323005",
+   "sha256": "0rpfnx42v79i0jfv0m6lmjlmadc474z8ais1q93rcg1ycpbj55p6"
   }
  },
  {
@@ -131956,20 +132501,20 @@
   "repo": "jamescherti/ultisnips-mode.el",
   "unstable": {
    "version": [
-    20260316,
-    2218
+    20260324,
+    101
    ],
-   "commit": "892560e050a7faa343bc5fa6d7b73c602d86b85f",
-   "sha256": "1gpgcyh4697v760kjjjwq0v89p18k8c77caa5q7jqy501362f3yx"
+   "commit": "1ccd9d4bfd12545de299974083da9d2fbeec194b",
+   "sha256": "074pwsps3ib7wnc8nqicqqpdg76688bwm4agfdjii6fh34w0w7wz"
   },
   "stable": {
    "version": [
     1,
     0,
-    2
+    3
    ],
-   "commit": "17b62058aceeb593d3241a9eda2cc12638162862",
-   "sha256": "1500jqha8x0n77k66cn0j5m83wd26p52bsz9jakxlg8zlvwbh6m4"
+   "commit": "1ccd9d4bfd12545de299974083da9d2fbeec194b",
+   "sha256": "074pwsps3ib7wnc8nqicqqpdg76688bwm4agfdjii6fh34w0w7wz"
   }
  },
  {
@@ -131980,19 +132525,19 @@
   "repo": "jdtsmith/ultra-scroll",
   "unstable": {
    "version": [
-    20260113,
-    2343
+    20260325,
+    2311
    ],
-   "commit": "bfd7871bb5b1c05ee586883a1bbda4311e3a40f0",
-   "sha256": "1b2sads7nkwaq9ac3ah5w1kvxffdhzb59byv0y0vjgzwq1q9h5b9"
+   "commit": "0a03e5f9f70f63a660623198179963c7c06a07c1",
+   "sha256": "0a3m1aapcrbf2b78712xh0lx4bblq3jx3n0bnhm9m9qs8889w7ir"
   },
   "stable": {
    "version": [
     0,
-    5
+    6
    ],
-   "commit": "21c568b1a26e597714ad65b40f246dd6e9f71fdd",
-   "sha256": "041jfjfck7lkf3zcbm3gkz8v0w8r3bbw0incvriskbl2iws0ap9i"
+   "commit": "0a03e5f9f70f63a660623198179963c7c06a07c1",
+   "sha256": "0a3m1aapcrbf2b78712xh0lx4bblq3jx3n0bnhm9m9qs8889w7ir"
   }
  },
  {
@@ -132551,14 +133096,14 @@
   "repo": "tbanel/uniline",
   "unstable": {
    "version": [
-    20260318,
-    811
+    20260407,
+    1917
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "2916cabe8e9c588a612fd896d0be4611bd1ad4e8",
-   "sha256": "0gzv7xkwr1bz0498vkbp6i1byxk3rkmxb46m78ndb48s7f234wz4"
+   "commit": "be9f828997049c1a3bc5851e1e04f6b90a64555a",
+   "sha256": "11rph2f7npyq1dpc6sikpj5ipf7ci6k0xj2kj86k1nadvci0iv4q"
   }
  },
  {
@@ -133330,14 +133875,11 @@
   "stable": {
    "version": [
     2,
-    16,
+    17,
     0
    ],
-   "deps": [
-    "tuareg"
-   ],
-   "commit": "bd6a1546e5c73c7a626e456fac5e81027106e4d6",
-   "sha256": "1d7zbqlz1jfy84gpqy1m53z7rhgfzzii11np0kikh0dd69cyz8kz"
+   "commit": "918cd14b1e1e78f23010ade3accd628680e96d28",
+   "sha256": "1fq0w321y0phhvb63sqqvmhrbx0766dh3ar6dwcs44bz6nl1bik9"
   }
  },
  {
@@ -135238,11 +135780,29 @@
   "repo": "akermu/emacs-libvterm",
   "unstable": {
    "version": [
-    20251119,
-    1653
+    20260406,
+    134
    ],
-   "commit": "a01a2894a1c1e81a39527835a9169e35b7ec5dec",
-   "sha256": "0j8ngl6k0i5nfhkrqvw0bdrk2m3yzjd7vsf3r9hz2gg2pln4za8p"
+   "commit": "54c29d14bca05bdd8ae60cda01715d727831e3f9",
+   "sha256": "1jwby4pyzqv4n7fi8d617j93bbgdr3hkcpkkv2cqqpz1lfy0cab5"
+  }
+ },
+ {
+  "ename": "vterm-editor",
+  "commit": "551a03a9392a364aaad8ac722ec14b8fbb244efb",
+  "sha256": "1cxmxw7ywhgdcrzm4lxyxk5mf9i3cq84cad21svip25bviic8980",
+  "fetcher": "git",
+  "url": "https://git.andros.dev/andros/vterm-editor.el.git",
+  "unstable": {
+   "version": [
+    20260330,
+    845
+   ],
+   "deps": [
+    "vterm"
+   ],
+   "commit": "239782cdf2411aed27a4f053c30e05c90047351b",
+   "sha256": "1i3b9jbv684r47hkdrfjsqlv9h3yrda3w2mb2b44h6f70ipr9s5n"
   }
  },
  {
@@ -135513,15 +136073,15 @@
   "repo": "d12frosted/vulpea-ui",
   "unstable": {
    "version": [
-    20260201,
-    944
+    20260331,
+    601
    ],
    "deps": [
     "vui",
     "vulpea"
    ],
-   "commit": "2d06f4ba4f21394ee2861c8c99348563a7c68bdd",
-   "sha256": "1l5slm4ql8qm50nixsis0x67ljc0pc9zz4n31n5fiq2wqc7biq1n"
+   "commit": "5bf32360d5107053a2b7ee9e75e647faa1f099c7",
+   "sha256": "04n5c3rl9y479cg98j37l5r4k13bc5jjnzl43yn9czyf9556b0vd"
   },
   "stable": {
    "version": [
@@ -136252,11 +136812,11 @@
   "repo": "fxbois/web-mode",
   "unstable": {
    "version": [
-    20251214,
-    1728
+    20260331,
+    1441
    ],
-   "commit": "1e7694aee87722f9e51b6e39c35d175d83a1fb2c",
-   "sha256": "1b0m0lwai3qiz5mac321slxb0pbvaqi2yg89nni4869j9b2xmz3s"
+   "commit": "e93b3fb89fd6345a5ff59795bed712abd486200a",
+   "sha256": "02xn5wqmjv46nqrd73prddzx20c3r5idyg55rchbzvd4wwxjc9a6"
   },
   "stable": {
    "version": [
@@ -138459,26 +139019,26 @@
   "repo": "cjennings/emacs-wttrin",
   "unstable": {
    "version": [
-    20260221,
-    1311
+    20260404,
+    2146
    ],
    "deps": [
     "xterm-color"
    ],
-   "commit": "b74b98f177d92d50ddbede900ba41212e07c5f63",
-   "sha256": "1whxfyq0gdgln7sj9dsg4911qg5r1p1kgnbig0vgxnff9r8v3hf4"
+   "commit": "a0f1b4f07c98ab3d4d4b50a330822d0991b733a7",
+   "sha256": "1b28z8zl53lf5cvybynsnkhs85jz346y7vvhd32l1ypwsr7s0p4d"
   },
   "stable": {
    "version": [
     0,
-    2,
-    4
+    3,
+    1
    ],
    "deps": [
     "xterm-color"
    ],
-   "commit": "9b98fedc44b1ddcebaa48df2975493b37797c2fb",
-   "sha256": "180amp1n0qdn6m6vlzg0ddfxfqf37fjaswfxdxn03298j0jgzw14"
+   "commit": "a0f1b4f07c98ab3d4d4b50a330822d0991b733a7",
+   "sha256": "1b28z8zl53lf5cvybynsnkhs85jz346y7vvhd32l1ypwsr7s0p4d"
   }
  },
  {
@@ -138580,14 +139140,14 @@
   "repo": "jobbflykt/x509-mode",
   "unstable": {
    "version": [
-    20251105,
-    1853
+    20260410,
+    723
    ],
    "deps": [
     "compat"
    ],
-   "commit": "02e62ebd857946de629e45bff6a7de533f9022bc",
-   "sha256": "16dyzhm7h19w64y40ma8x2bnmmg9ww5hhwp80sdqfcckyrzw08sm"
+   "commit": "c5dc5a97469166b5a4e835b878ca3c0ed2df055a",
+   "sha256": "03k3lk2viplhivq01j5f088b6kv9dc5iz2zf6i0mlba45jm8vp5f"
   }
  },
  {
@@ -140396,20 +140956,20 @@
   "repo": "bbatsov/zenburn-emacs",
   "unstable": {
    "version": [
-    20251028,
-    1226
+    20260329,
+    1838
    ],
-   "commit": "d9557cf5ab9c03dc70693e3892f5ffdc5d345d22",
-   "sha256": "12h0xq6nicp6yz7mclr8kr4hqca4b85n9dxxm2s07w9jvzi487fp"
+   "commit": "1022240b1061369ecb605d55fa074d20d5c84aae",
+   "sha256": "17rl292240j2c8db01irpp5khsqwwwwcjlzwa52adyirc5bdb74v"
   },
   "stable": {
    "version": [
     2,
-    8,
+    9,
     0
    ],
-   "commit": "8a1f9d28f503615e5d9b3eac59a2f3c14e75fc20",
-   "sha256": "00zyx2knfchxkml19kf4wfgigsbgzqf47mvbgrmk3nfznnnnyvmf"
+   "commit": "1022240b1061369ecb605d55fa074d20d5c84aae",
+   "sha256": "17rl292240j2c8db01irpp5khsqwwwwcjlzwa52adyirc5bdb74v"
   }
  },
  {
