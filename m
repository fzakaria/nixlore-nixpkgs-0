From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages.dwarf-fortress-original: 53.08 -> 53.10
Date: Wed, 14 Jan 2026 17:05:49 +0000
Message-ID: <480091.patch.e7a33ed741b5@nixpkgs.nixlore.dev>
In-Reply-To: <480091@nixpkgs.nixlore.dev>
References: <480091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480091/commits/e7a33ed741b544489a8268ff53d4c268e9170164
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/df.lock.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index e17862c54e9c..f9731927c865 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,28 +1,28 @@
 {
   "game": {
     "latest": {
-      "linux": "53.08",
+      "linux": "53.10",
       "darwin": "0.47.05"
     },
     "versions": {
-      "53.08": {
+      "53.10": {
         "df": {
-          "version": "53.08",
+          "version": "53.10",
           "urls": {
             "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_53_08_linux.tar.bz2",
-              "outputHash": "sha256-0h6vA9n33Qt/y4v9UIuQl7p//SuQOkRV8Moe3MYAfIw="
+              "url": "https://www.bay12games.com/dwarves/df_53_10_linux.tar.bz2",
+              "outputHash": "sha256-JdG48F1EJ1lvnJQUq7fMCgBKWXX2nyJj8odkOtDi/fY="
             }
           }
         },
         "hack": {
-          "version": "53.08-r1",
+          "version": "53.10-r1",
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "53.08-r1",
-            "outputHash": "sha256-LM3lsM1SZR1fKyhfTdbYBOYe+qbGcIkpvJYT3j16OSM="
+            "revision": "53.10-r1",
+            "outputHash": "sha256-PSmZY8QK9hHgxh+VHYn1bFN9LScpBjpVzFaGHTEGCaY="
           },
-          "xmlRev": "da0b52eb3ad79866b1228a880be3b734cfac7b55"
+          "xmlRev": "3826f45ef0fad7bd3357a6d55d5c9d28b56614c2"
         }
       },
       "52.05": {
