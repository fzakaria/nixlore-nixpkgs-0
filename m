From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages.dwarf-fortress-original: 53.11 -> 53.12
Date: Thu, 16 Apr 2026 17:31:50 +0000
Message-ID: <510660.patch.0c69a9a21235@nixpkgs.nixlore.dev>
In-Reply-To: <510660@nixpkgs.nixlore.dev>
References: <510660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510660/commits/0c69a9a2123585437521505a11201502f71e2057
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/df.lock.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index 534cc66f4a90..c57fa9c12263 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,28 +1,28 @@
 {
   "game": {
     "latest": {
-      "linux": "53.11",
+      "linux": "53.12",
       "darwin": "0.47.05"
     },
     "versions": {
-      "53.11": {
+      "53.12": {
         "df": {
-          "version": "53.11",
+          "version": "53.12",
           "urls": {
             "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_53_11_linux.tar.bz2",
-              "outputHash": "sha256-Ss1SHsLr3V9aMWptIpd6PTO9ZmqPZiR8P97vNRBuLZs="
+              "url": "https://www.bay12games.com/dwarves/df_53_12_linux.tar.bz2",
+              "outputHash": "sha256-+YMhu+5hGpqyJBBOXINK2DzAIZ7jPKfqHdOkaJoDihs="
             }
           }
         },
         "hack": {
-          "version": "53.11-r1",
+          "version": "53.12-r1",
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "53.11-r1",
-            "outputHash": "sha256-w2yfR9kOw13Ag3wxEHMXI9tVZMUwfgUWmrSVD1ViU4U="
+            "revision": "53.12-r1",
+            "outputHash": "sha256-ZmCS7Pr8vwDzJ6msJpgUgmiw+FEJwOGS3Gblm3Ykd7A="
           },
-          "xmlRev": "d79288374802cc63b1507900030b32231ffd244b"
+          "xmlRev": "5c432a10a9e50ee7c95bee61bee0564149b1d2bc"
         }
       },
       "52.05": {
