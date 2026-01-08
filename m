From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages.dwarf-fortress-original: 53.08 -> 52.05
Date: Thu, 08 Jan 2026 02:33:08 +0000
Message-ID: <477946.patch.c0401a376fec@nixpkgs.nixlore.dev>
In-Reply-To: <477946@nixpkgs.nixlore.dev>
References: <477946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477946/commits/c0401a376fec9e77fefa70a34068acfdab1aa32b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/df.lock.json | 22 +---------------------
 1 file changed, 1 insertion(+), 21 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index e17862c54e9c..bd0324704d9f 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,30 +1,10 @@
 {
   "game": {
     "latest": {
-      "linux": "53.08",
+      "linux": "52.05",
       "darwin": "0.47.05"
     },
     "versions": {
-      "53.08": {
-        "df": {
-          "version": "53.08",
-          "urls": {
-            "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_53_08_linux.tar.bz2",
-              "outputHash": "sha256-0h6vA9n33Qt/y4v9UIuQl7p//SuQOkRV8Moe3MYAfIw="
-            }
-          }
-        },
-        "hack": {
-          "version": "53.08-r1",
-          "git": {
-            "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "53.08-r1",
-            "outputHash": "sha256-LM3lsM1SZR1fKyhfTdbYBOYe+qbGcIkpvJYT3j16OSM="
-          },
-          "xmlRev": "da0b52eb3ad79866b1228a880be3b734cfac7b55"
-        }
-      },
       "52.05": {
         "df": {
           "version": "52.05",
