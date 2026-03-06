From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages.dwarf-fortress-original: 53.10 -> 53.11
Date: Fri, 06 Mar 2026 10:08:29 +0000
Message-ID: <497161.patch.c114b116aec5@nixpkgs.nixlore.dev>
In-Reply-To: <497161@nixpkgs.nixlore.dev>
References: <497161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497161/commits/c114b116aec525ec6743b552b695ecb5cfba3781
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/df.lock.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index f9731927c865..534cc66f4a90 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,28 +1,28 @@
 {
   "game": {
     "latest": {
-      "linux": "53.10",
+      "linux": "53.11",
       "darwin": "0.47.05"
     },
     "versions": {
-      "53.10": {
+      "53.11": {
         "df": {
-          "version": "53.10",
+          "version": "53.11",
           "urls": {
             "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_53_10_linux.tar.bz2",
-              "outputHash": "sha256-JdG48F1EJ1lvnJQUq7fMCgBKWXX2nyJj8odkOtDi/fY="
+              "url": "https://www.bay12games.com/dwarves/df_53_11_linux.tar.bz2",
+              "outputHash": "sha256-Ss1SHsLr3V9aMWptIpd6PTO9ZmqPZiR8P97vNRBuLZs="
             }
           }
         },
         "hack": {
-          "version": "53.10-r1",
+          "version": "53.11-r1",
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "53.10-r1",
-            "outputHash": "sha256-PSmZY8QK9hHgxh+VHYn1bFN9LScpBjpVzFaGHTEGCaY="
+            "revision": "53.11-r1",
+            "outputHash": "sha256-w2yfR9kOw13Ag3wxEHMXI9tVZMUwfgUWmrSVD1ViU4U="
           },
-          "xmlRev": "3826f45ef0fad7bd3357a6d55d5c9d28b56614c2"
+          "xmlRev": "d79288374802cc63b1507900030b32231ffd244b"
         }
       },
       "52.05": {
