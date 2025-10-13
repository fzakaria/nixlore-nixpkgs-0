From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages.dwarf-fortress-original: 52.04 -> 52.05
Date: Mon, 13 Oct 2025 08:36:41 +0000
Message-ID: <451594.patch.a094cc5b8a2e@nixpkgs.nixlore.dev>
In-Reply-To: <451594@nixpkgs.nixlore.dev>
References: <451594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451594/commits/a094cc5b8a2e9579ed51d2ea5e8c09f972979c2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/df.lock.json | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index 4e4c5f3e8bc8..f27b80fea6c5 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,28 +1,28 @@
 {
   "game": {
     "latest": {
-      "linux": "52.04",
+      "linux": "52.05",
       "darwin": "0.47.05"
     },
     "versions": {
-      "52.04": {
+      "52.05": {
         "df": {
-          "version": "52.04",
+          "version": "52.05",
           "urls": {
             "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_52_04_linux.tar.bz2",
-              "outputHash": "sha256-x/v4yWuojnbea0N7KUAINBdhPBjl0DoWy8Pi/eDCpec="
+              "url": "https://www.bay12games.com/dwarves/df_52_05_linux.tar.bz2",
+              "outputHash": "sha256-LPbkt9s/Lx/0tvN5bac6d0r7+nr4P+u3xmDNo+EXHkw="
             }
           }
         },
         "hack": {
-          "version": "52.04-r1",
+          "version": "52.05-r2",
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "52.04-r1",
-            "outputHash": "sha256-DPW+fvurUYnwfGrEqV3JEN1TfllOJPHqGIlNJ3Wha90="
+            "revision": "52.05-r2",
+            "outputHash": "sha256-wv/4sRAIkb90uStGJ6eMdd/cAMVX5Uqtoe0BR+CDy7s="
           },
-          "xmlRev": "7b691d256f9427036e7ff24fa795a0f9334739e7"
+          "xmlRev": "df0ec27701a2aeaa1ccfb81323f4be55b78e1c10"
         }
       },
       "51.13": {
@@ -116,12 +116,12 @@
     }
   },
   "therapist": {
-    "version": "42.1.18",
-    "maxDfVersion": "52.03",
+    "version": "42.1.20",
+    "maxDfVersion": "52.05",
     "git": {
       "url": "https://github.com/Dwarf-Therapist/Dwarf-Therapist.git",
-      "revision": "v42.1.18",
-      "outputHash": "sha256-RdBUpVkjvsNjTowHpQ2FQUCtJiwfqls4dnoUIwKoXGg="
+      "revision": "v42.1.20",
+      "outputHash": "sha256-nKMQSDrxhqRRaCDUK7GbexFHdxeD/P9c2UDkiMdWsyU="
     }
   }
 }
