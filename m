From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitter: 0-unstable-2026-01-29 -> 0-unstable-2026-06-16
Date: Tue, 30 Jun 2026 07:23:27 +0000
Message-ID: <536913.patch.97fc6daf0ef7@nixpkgs.nixlore.dev>
In-Reply-To: <536913@nixpkgs.nixlore.dev>
References: <536913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536913/commits/97fc6daf0ef721b3ca0d72c89dce8f5cf5936023
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 935a49e91c0ee8f8a48fb68f7618986f5bc232d9)
---
 pkgs/by-name/ni/nitter/lock.json   | 221 +++++++++++++++--------------
 pkgs/by-name/ni/nitter/package.nix |   6 +-
 2 files changed, 114 insertions(+), 113 deletions(-)

diff --git a/pkgs/by-name/ni/nitter/lock.json b/pkgs/by-name/ni/nitter/lock.json
index 6d33994b513b..7a5340b86800 100644
--- a/pkgs/by-name/ni/nitter/lock.json
+++ b/pkgs/by-name/ni/nitter/lock.json
@@ -3,169 +3,193 @@
     {
       "method": "fetchzip",
       "packages": [
-        "asynctools"
+        "jester"
       ],
-      "path": "/nix/store/ahig7j046p8mc01jgidvvvba0afccilr-source",
-      "rev": "pr_fix_compilation",
-      "sha256": "0lip4qzc49ffa9byx65n7pmsy020a589vhnly373xrfhk2zw9jmd",
+      "path": "/nix/store/4dxbw27sjzks7j13gdbprhskmdjylscg-source",
+      "ref": "v0.6.0",
+      "rev": "2dfac077170c62cd6ffc73e3dcfa29d29c641dcf",
+      "sha256": "0d35mbx1bgjfmrv8j1qph56law74wzjp3qvr2d0qj9x9d1cddz0p",
       "srcDir": "",
-      "url": "https://github.com/timotheecour/asynctools/archive/pr_fix_compilation.tar.gz"
+      "url": "https://github.com/dom96/jester/archive/2dfac077170c62cd6ffc73e3dcfa29d29c641dcf.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "dotenv"
+        "karax"
       ],
-      "path": "/nix/store/jkf2p6sp0506crd1awpq2x98m527v4mb-source",
-      "ref": "2.0.2",
-      "rev": "19bb965ef04f57128f4f4ea2e690ff9f7d6a81b1",
-      "sha256": "0dk0ixgpxmaz2kf12a3fvzdaknn38qnwgdhp7yag0m5fbhhz2kjc",
-      "srcDir": "src",
-      "url": "https://github.com/euantorano/dotenv.nim/archive/19bb965ef04f57128f4f4ea2e690ff9f7d6a81b1.tar.gz"
+      "path": "/nix/store/7wwwlplx2r1pra2yci8ld4kg6s4ckyhm-source",
+      "ref": "1.5.0",
+      "rev": "a1eaaa87af756c21db4524c38cad4a004218f740",
+      "sha256": "1xy3cq1z93x8hpf8c5xarg53vhhscgs4d7aq5x2j3c7hnlcr7kak",
+      "srcDir": "",
+      "url": "https://github.com/karaxnim/karax/archive/a1eaaa87af756c21db4524c38cad4a004218f740.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "flatty"
+        "sass"
       ],
-      "path": "/nix/store/21380smf8kyxzc4zf0qjsjx0dp5lv5rj-source",
-      "rev": "e668085",
-      "sha256": "0886lk20rg1pq56jsz1jjd8vrdz46lgdaxvp97az06mcawhbabbz",
+      "path": "/nix/store/d2yidyfsqd850ijxkf3yisp0x61a0crw-source",
+      "ref": "v0.2.0",
+      "rev": "70af832b6eb37b148b0dbbc51085a73163c20041",
+      "sha256": "1xkjygniwpbpqzy2w5w9773jv40dklpwhcc003hbf2rn2ghpvgqw",
       "srcDir": "src",
-      "url": "https://github.com/treeform/flatty/archive/e668085.tar.gz"
+      "url": "https://github.com/dom96/sass/archive/70af832b6eb37b148b0dbbc51085a73163c20041.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "httpbeast"
+        "nimcrypto"
       ],
-      "path": "/nix/store/hx85br48sjcridmda4l35cx7c9imxabg-source",
-      "ref": "v0.4.1",
-      "rev": "abc13d11c210b614960fe8760e581d44cfb2e3e9",
-      "sha256": "1x12ypfj341gjg3rh7zjq1wns8rngfyky6gqgb92lyhlvs7h4xzj",
+      "path": "/nix/store/f2xp1v0vnplwfjnk8nqsi7gd9pnb9gcv-source",
+      "ref": "v0.7.3^{}",
+      "rev": "b3dbc9c4d08e58c5b7bfad6dc7ef2ee52f2f4c08",
+      "sha256": "1v4rz42lwcazs6isi3kmjylkisr84mh0kgmlqycx4i885dn3g0l4",
+      "srcDir": "",
+      "url": "https://github.com/cheatfate/nimcrypto/archive/b3dbc9c4d08e58c5b7bfad6dc7ef2ee52f2f4c08.tar.gz"
+    },
+    {
+      "method": "fetchzip",
+      "packages": [
+        "markdown"
+      ],
+      "path": "/nix/store/3ha9jx6zafxb338r5xi1bydxnjsjppl5-source",
+      "ref": "v0.8.8",
+      "rev": "5a7a7bafd1da23b25332316a7b888e6586f4177a",
+      "sha256": "10b3jmq9dhyfkj3r0jwk9zigrn048jb7xwh7vkbqar5wgfgmqljr",
       "srcDir": "src",
-      "url": "https://github.com/dom96/httpbeast/archive/abc13d11c210b614960fe8760e581d44cfb2e3e9.tar.gz"
+      "url": "https://github.com/soasme/nim-markdown/archive/5a7a7bafd1da23b25332316a7b888e6586f4177a.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "jester"
+        "packedjson"
       ],
-      "path": "/nix/store/jz86cks97is931hwsq5wf35kjwfypp6x-source",
-      "rev": "baca3f",
-      "sha256": "0i8rxsbp5yd9dasis650vqppika43mzfsls4fc7cz8k5j8xpd6zc",
+      "path": "/nix/store/c6wn9azj0kyvl818a40hzqzis0im8gnb-source",
+      "rev": "9e6fbb6",
+      "sha256": "09yxshkfpacgl6x8f77snjcwz37r519vh7rrnqrnh5npvgk3h24j",
       "srcDir": "",
-      "url": "https://github.com/dom96/jester/archive/baca3f.tar.gz"
+      "url": "https://github.com/Araq/packedjson/archive/9e6fbb6.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "jsony"
+        "supersnappy"
       ],
-      "path": "/nix/store/l84av0wdc0s4r4alsvkaxcxhpd6j4bzg-source",
-      "rev": "1de1f08",
-      "sha256": "0rj205cs3v6g80h8ys9flbdq4wyd1csmkwdxv0lz21972zcsrcfh",
+      "path": "/nix/store/v2i65kqvcgcqmlqllx8gb9ipmaqvwisr-source",
+      "ref": "2.1.4",
+      "rev": "4fed6553d539cbbfb17ab5fea16a58b4f1916e7d",
+      "sha256": "1a55c0v2zy4hgzckaj1bb1q9a5vgxrclrr7zqgbrlg78c7il5inf",
       "srcDir": "src",
-      "url": "https://github.com/treeform/jsony/archive/1de1f08.tar.gz"
+      "url": "https://github.com/guzba/supersnappy/archive/4fed6553d539cbbfb17ab5fea16a58b4f1916e7d.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "karax"
+        "redpool"
       ],
-      "path": "/nix/store/5vghbi3cfpf7zvbkn0mk9chrf0rsx4yf-source",
-      "rev": "5cf360c",
-      "sha256": "1fh0jcjlw0vfqmr5dmhk436g569qvcpml9f981x28wmvm1511z2c",
-      "srcDir": "",
-      "url": "https://github.com/karaxnim/karax/archive/5cf360c.tar.gz"
+      "path": "/nix/store/gwh94rsq3viiy85rzk00xiyfg671ig5d-source",
+      "ref": "v0.2.2",
+      "rev": "fc7869f83d168e6ca1413fe97873140fd5805183",
+      "sha256": "1nvcicdkxpixmzx68bf8f7abjz3n3p5rs3lzf0qh4ggr1y4w7sfm",
+      "srcDir": "src",
+      "url": "https://github.com/zedeus/redpool/archive/fc7869f83d168e6ca1413fe97873140fd5805183.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "markdown"
+        "redis"
       ],
-      "path": "/nix/store/6jpq2dp02mhjl8pkxzs0a1sjvgyg5h1r-source",
-      "rev": "158efe3",
-      "sha256": "1701q0i8yd9rrjraf5fzgcvilwnwgw3wyzzfwpr2drmn3x9pd8fj",
+      "path": "/nix/store/d2ccdhm958z9rzampbi2din88753sbia-source",
+      "ref": "v0.4.1",
+      "rev": "a533ab242510e893f75cd8a7c9fac24a6243ec3d",
+      "sha256": "1d0aqfzbsl164lhh3fgk8kzmzz6sg96szzlhgqdaazmyzhg7mhz7",
       "srcDir": "src",
-      "url": "https://github.com/soasme/nim-markdown/archive/158efe3.tar.gz"
+      "url": "https://github.com/zedeus/redis/archive/a533ab242510e893f75cd8a7c9fac24a6243ec3d.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "nimcrypto"
+        "zippy"
       ],
-      "path": "/nix/store/zyr8zwh7vaiycn1s4r8cxwc71f2k5l0h-source",
-      "rev": "a079df9",
-      "sha256": "1dmdmgb6b9m5f8dyxk781nnd61dsk3hdxqks7idk9ncnpj9fng65",
-      "srcDir": "",
-      "url": "https://github.com/cheatfate/nimcrypto/archive/a079df9.tar.gz"
+      "path": "/nix/store/y7jw44rcmvhwbwd02qh6d6mnrg4xk00v-source",
+      "ref": "0.10.19",
+      "rev": "bcb8c1e1be6abb0a0e35a3c6040cdd9391cc993f",
+      "sha256": "0vk10ap93jqrmzxjjnwm1w45x7fvbihxjqc92nb1ic2y9x33i5v3",
+      "srcDir": "src",
+      "url": "https://github.com/guzba/zippy/archive/bcb8c1e1be6abb0a0e35a3c6040cdd9391cc993f.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "oauth"
+        "flatty"
       ],
-      "path": "/nix/store/bwmrrzs6xpwizmww35461x3lqpgd0942-source",
-      "rev": "b8c163b",
-      "sha256": "0k5slyzjngbdr6g0b0dykhqmaf8r8n2klbkg2gpid4ckm8hg62v5",
+      "path": "/nix/store/8lxcz0fmm6myip77ka4sn3fms3m502gd-source",
+      "ref": "0.4.0",
+      "rev": "c7091b096bcf275f47b666ef74bce73eda187ee3",
+      "sha256": "1j56hhf4g5b2sm6190lxlr0qih0mdszk0d39ii79hpyzk787a6dy",
       "srcDir": "src",
-      "url": "https://github.com/CORDEA/oauth/archive/b8c163b.tar.gz"
+      "url": "https://github.com/treeform/flatty/archive/c7091b096bcf275f47b666ef74bce73eda187ee3.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "packedjson"
+        "jsony"
       ],
-      "path": "/nix/store/c6wn9azj0kyvl818a40hzqzis0im8gnb-source",
-      "rev": "9e6fbb6",
-      "sha256": "09yxshkfpacgl6x8f77snjcwz37r519vh7rrnqrnh5npvgk3h24j",
-      "srcDir": "",
-      "url": "https://github.com/Araq/packedjson/archive/9e6fbb6.tar.gz"
+      "path": "/nix/store/p34ky5dizbgjilm7g4yfqggz45pdgf2n-source",
+      "ref": "1.1.6",
+      "rev": "bb647e1ca21af25ffdc423bcb96feeeeae963ca2",
+      "sha256": "0f7mp9hf673y14dj84ysdw5xbciqkwx0mn9c12zn105mcmn1f8mm",
+      "srcDir": "src",
+      "url": "https://github.com/treeform/jsony/archive/bb647e1ca21af25ffdc423bcb96feeeeae963ca2.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "redis"
+        "oauth"
       ],
-      "path": "/nix/store/x6l3kz5950fb3d0pr5hmldh0xqkqrl62-source",
-      "rev": "d0a0e6f",
-      "sha256": "166kzflb3wgwvqnv9flyynp8b35xby617lxmk0yas8i4m6vjl00f",
+      "path": "/nix/store/bqfq4db6nwycmkdrql9igsbrayqsw3g2-source",
+      "ref": "v0.11",
+      "rev": "ec2e058fc46f04deaf3cb55eca32b3b83c614953",
+      "sha256": "1wv8v4xid64z0wbb814n31gf3c6dzlqr3b83b5ls0kqby73krlsm",
       "srcDir": "src",
-      "url": "https://github.com/zedeus/redis/archive/d0a0e6f.tar.gz"
+      "url": "https://github.com/CORDEA/oauth/archive/ec2e058fc46f04deaf3cb55eca32b3b83c614953.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "redis"
+        "httpbeast"
       ],
-      "path": "/nix/store/x6l3kz5950fb3d0pr5hmldh0xqkqrl62-source",
-      "rev": "d0a0e6f",
-      "sha256": "166kzflb3wgwvqnv9flyynp8b35xby617lxmk0yas8i4m6vjl00f",
+      "path": "/nix/store/hx85br48sjcridmda4l35cx7c9imxabg-source",
+      "ref": "v0.4.1",
+      "rev": "abc13d11c210b614960fe8760e581d44cfb2e3e9",
+      "sha256": "1x12ypfj341gjg3rh7zjq1wns8rngfyky6gqgb92lyhlvs7h4xzj",
       "srcDir": "src",
-      "url": "https://github.com/zedeus/redis/archive/d0a0e6f.tar.gz"
+      "url": "https://github.com/dom96/httpbeast/archive/abc13d11c210b614960fe8760e581d44cfb2e3e9.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "redpool"
+        "ws"
       ],
-      "path": "/nix/store/pkwc61k47vzvxfdhsckbyx52rrbav0gz-source",
-      "rev": "8b7c1db",
-      "sha256": "10xh5fhwnahnq1nf6j69vvnbi55kixa0ari630gr6cdx80arvbs6",
+      "path": "/nix/store/h214k8m5qdw6ajh45f2wjzld856qcvc6-source",
+      "ref": "0.6.0",
+      "rev": "c9c0c7b51e2e83cc9305a895a0b144a297b4bea8",
+      "sha256": "0x1jahhx0wcfay79v0xqddyadf5ckcilhv25cq1g6rarshcg1zvd",
       "srcDir": "src",
-      "url": "https://github.com/zedeus/redpool/archive/8b7c1db.tar.gz"
+      "url": "https://github.com/treeform/ws/archive/c9c0c7b51e2e83cc9305a895a0b144a297b4bea8.tar.gz"
     },
     {
       "method": "fetchzip",
       "packages": [
-        "sass"
+        "dotenv"
       ],
-      "path": "/nix/store/2nk90ab1k14px5zi8jwa30x8b8sfnbnm-source",
-      "rev": "7dfdd03",
-      "sha256": "19d78787k97l5cis81800hxa9qjr0yzjshlzdp727gh6pn8kc8fj",
+      "path": "/nix/store/jkf2p6sp0506crd1awpq2x98m527v4mb-source",
+      "ref": "2.0.2",
+      "rev": "19bb965ef04f57128f4f4ea2e690ff9f7d6a81b1",
+      "sha256": "0dk0ixgpxmaz2kf12a3fvzdaknn38qnwgdhp7yag0m5fbhhz2kjc",
       "srcDir": "src",
-      "url": "https://github.com/dom96/sass/archive/7dfdd03.tar.gz"
+      "url": "https://github.com/euantorano/dotenv.nim/archive/19bb965ef04f57128f4f4ea2e690ff9f7d6a81b1.tar.gz"
     },
     {
       "method": "fetchzip",
@@ -182,36 +206,13 @@
     {
       "method": "fetchzip",
       "packages": [
-        "supersnappy"
-      ],
-      "path": "/nix/store/kibhdjpd3mvn9adsp67amj35a7zrnk6y-source",
-      "rev": "6c94198",
-      "sha256": "0gxy7ijm4d2i4dkb64wwq51gns0i2d3d3rrd9cra7fyiahaph4xi",
-      "srcDir": "src",
-      "url": "https://github.com/guzba/supersnappy/archive/6c94198.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "ws"
-      ],
-      "path": "/nix/store/zd51j4dphs6h1hyhdbzdv840c8813ai8-source",
-      "ref": "0.5.0",
-      "rev": "9536bf99ddf5948db221ccb7bb3663aa238a8e21",
-      "sha256": "0j8z9jlvzb1h60v7rryvh2wx6vg99lra6i62whf3fknc53l641fz",
-      "srcDir": "src",
-      "url": "https://github.com/treeform/ws/archive/9536bf99ddf5948db221ccb7bb3663aa238a8e21.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "zippy"
+        "asynctools"
       ],
-      "path": "/nix/store/lhkc989wrk27wwglrxs0ahhxp2c650y5-source",
-      "rev": "ca5989a",
-      "sha256": "0rk31ispck48ilvzs0lxpp7z6y238a7d7dh7lmlfwi5i7hx13la6",
-      "srcDir": "src",
-      "url": "https://github.com/guzba/zippy/archive/ca5989a.tar.gz"
+      "path": "/nix/store/qdiiihi53gmbwbj06qa16p8qpks9lvw7-source",
+      "rev": "0e6bdc3ed5bae8c7cc9",
+      "sha256": "111dzyvqlg1r1jngcz3d9px8kfbxpcdi8phs26bxkmbxzjkwrmmv",
+      "srcDir": "",
+      "url": "https://github.com/cheatfate/asynctools/archive/0e6bdc3ed5bae8c7cc9.tar.gz"
     }
   ]
 }
diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
index 91fb44d61a3e..07f8a4888d06 100644
--- a/pkgs/by-name/ni/nitter/package.nix
+++ b/pkgs/by-name/ni/nitter/package.nix
@@ -10,13 +10,13 @@
 buildNimPackage (
   finalAttrs: prevAttrs: {
     pname = "nitter";
-    version = "0-unstable-2026-01-29";
+    version = "0-unstable-2026-06-16";
 
     src = fetchFromGitHub {
       owner = "zedeus";
       repo = "nitter";
-      rev = "a45227b8835719dfb443600052d69374db8b515c";
-      hash = "sha256-e6u+CBdOoxLnxC4L1vE7XFr7YlXQ379Ow+khohSXNpg=";
+      rev = "35882ed88d422b1355b66a1ff8c1144bffdc7bdf";
+      hash = "sha256-U3FDhTZIcTDNKbSjrb0F9+Y5Q6GHLmGnmwXoZ5XfATc=";
     };
 
     lockFile = ./lock.json;
