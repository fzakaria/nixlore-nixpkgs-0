From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages.dwarf-fortress-original: 53.15 -> 53.16
Date: Sun, 09 Aug 2026 04:06:40 +0000
Message-ID: <550688.patch.cd2e71a1ffae@nixpkgs.nixlore.dev>
In-Reply-To: <550688@nixpkgs.nixlore.dev>
References: <550688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550688/commits/cd2e71a1ffaead88b457f710e8d308caccb63302
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/df.lock.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index 3f69718c270e..8d9e68880a6a 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,28 +1,28 @@
 {
   "game": {
     "latest": {
-      "linux": "53.15",
+      "linux": "53.16",
       "darwin": "0.47.05"
     },
     "versions": {
-      "53.15": {
+      "53.16": {
         "df": {
-          "version": "53.15",
+          "version": "53.16",
           "urls": {
             "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_53_15_linux.tar.bz2",
-              "outputHash": "sha256-LreGXGk8Pgmr8Mk37VT3U0tCFOhRKZFdEsXBzmJtN4o="
+              "url": "https://www.bay12games.com/dwarves/df_53_16_linux.tar.bz2",
+              "outputHash": "sha256-L5wBNLJGXMy3BbjT4yLN/wffc3T/v6//6PmC8u9+fn0="
             }
           }
         },
         "hack": {
-          "version": "53.15-r1",
+          "version": "53.16-r1.1",
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "53.15-r1",
-            "outputHash": "sha256-7vNk/JmNu0tQEevZ7XeGX/435EydR15dJJIHEyS1a7c="
+            "revision": "53.16-r1.1",
+            "outputHash": "sha256-ex6//9ylounbyHVpgyDWLLCCibvu59NOXmpComn4cGg="
           },
-          "xmlRev": "80a6267faddb7aa99759c9df94186de3f873dd97"
+          "xmlRev": "1dd01aad64219afa0578f1328cf15bd0c6006d5a"
         }
       },
       "52.05": {
