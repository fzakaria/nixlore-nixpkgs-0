From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages: DF 52.05 -> DF 53.02
Date: Thu, 06 Nov 2025 04:51:01 +0000
Message-ID: <459036.patch.44095df8301d@nixpkgs.nixlore.dev>
In-Reply-To: <459036@nixpkgs.nixlore.dev>
References: <459036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459036/commits/44095df8301d900594aab65673c9e2f89095dac3
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performed the following automatic DF updates:

- DF 52.05 -> DF 53.02
---
 pkgs/games/dwarf-fortress/df.lock.json | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index f27b80fea6c5..a31c7c48efde 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,10 +1,30 @@
 {
   "game": {
     "latest": {
-      "linux": "52.05",
+      "linux": "53.02",
       "darwin": "0.47.05"
     },
     "versions": {
+      "53.02": {
+        "df": {
+          "version": "53.02",
+          "urls": {
+            "linux": {
+              "url": "https://www.bay12games.com/dwarves/df_53_02_linux.tar.bz2",
+              "outputHash": "sha256-SprD05MMynNCBr2oKnBYvimm+RmOoceEC2MF9IhCc5Q="
+            }
+          }
+        },
+        "hack": {
+          "version": "53.02-r1",
+          "git": {
+            "url": "https://github.com/DFHack/dfhack.git",
+            "revision": "53.02-r1",
+            "outputHash": "sha256-ybDaFYNVhNS1xJU/dD8KBzNu3ceetFbvX7xNp5DLzyU="
+          },
+          "xmlRev": "99cb51ac849a17652dbb74efa757df5b5716a9ba"
+        }
+      },
       "52.05": {
         "df": {
           "version": "52.05",
