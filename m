From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages: DF 53.02 -> DF 53.03; DT 42.1.20 -> DT 42.1.21
Date: Tue, 11 Nov 2025 05:43:42 +0000
Message-ID: <460571.patch.7574226e5e3d@nixpkgs.nixlore.dev>
In-Reply-To: <460571@nixpkgs.nixlore.dev>
References: <460571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460571/commits/7574226e5e3d4ad5fca5b17e9eda57aa87c71cae
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performed the following automatic DF updates:

- DF 53.02 -> DF 53.03
- DT 42.1.20 -> DT 42.1.21
---
 pkgs/games/dwarf-fortress/df.lock.json | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index a31c7c48efde..edc7c2755a7a 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,28 +1,28 @@
 {
   "game": {
     "latest": {
-      "linux": "53.02",
+      "linux": "53.03",
       "darwin": "0.47.05"
     },
     "versions": {
-      "53.02": {
+      "53.03": {
         "df": {
-          "version": "53.02",
+          "version": "53.03",
           "urls": {
             "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_53_02_linux.tar.bz2",
-              "outputHash": "sha256-SprD05MMynNCBr2oKnBYvimm+RmOoceEC2MF9IhCc5Q="
+              "url": "https://www.bay12games.com/dwarves/df_53_03_linux.tar.bz2",
+              "outputHash": "sha256-xvpgkUjZzAeayWEK6KFLHoikDZLwh3PnTmosqjlL3m8="
             }
           }
         },
         "hack": {
-          "version": "53.02-r1",
+          "version": "53.03-r1",
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "53.02-r1",
-            "outputHash": "sha256-ybDaFYNVhNS1xJU/dD8KBzNu3ceetFbvX7xNp5DLzyU="
+            "revision": "53.03-r1",
+            "outputHash": "sha256-q0IWKUGfpFdA8VyXmmsZvx7v9S2kD7pI0fUr74sj4pU="
           },
-          "xmlRev": "99cb51ac849a17652dbb74efa757df5b5716a9ba"
+          "xmlRev": "145f317340ac9327854318c7ba758ee2af5e1928"
         }
       },
       "52.05": {
@@ -136,12 +136,12 @@
     }
   },
   "therapist": {
-    "version": "42.1.20",
-    "maxDfVersion": "52.05",
+    "version": "42.1.21",
+    "maxDfVersion": "53.02",
     "git": {
       "url": "https://github.com/Dwarf-Therapist/Dwarf-Therapist.git",
-      "revision": "v42.1.20",
-      "outputHash": "sha256-nKMQSDrxhqRRaCDUK7GbexFHdxeD/P9c2UDkiMdWsyU="
+      "revision": "v42.1.21",
+      "outputHash": "sha256-chdMle+HEKwALuef36RjKbijYk+zXcNBWQNsaZXs2us="
     }
   }
 }
