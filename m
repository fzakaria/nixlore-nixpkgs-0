From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages: DF 53.03 -> DF 53.05
Date: Mon, 24 Nov 2025 08:23:13 +0000
Message-ID: <464497.patch.7deb96a9f427@nixpkgs.nixlore.dev>
In-Reply-To: <464497@nixpkgs.nixlore.dev>
References: <464497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464497/commits/7deb96a9f42726b241af33aa0b87c7a2a9414cc9
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performed the following automatic DF updates:

- DF 53.03 -> DF 53.05
---
 pkgs/games/dwarf-fortress/df.lock.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index edc7c2755a7a..a7c577be9824 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,28 +1,28 @@
 {
   "game": {
     "latest": {
-      "linux": "53.03",
+      "linux": "53.05",
       "darwin": "0.47.05"
     },
     "versions": {
-      "53.03": {
+      "53.05": {
         "df": {
-          "version": "53.03",
+          "version": "53.05",
           "urls": {
             "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_53_03_linux.tar.bz2",
-              "outputHash": "sha256-xvpgkUjZzAeayWEK6KFLHoikDZLwh3PnTmosqjlL3m8="
+              "url": "https://www.bay12games.com/dwarves/df_53_05_linux.tar.bz2",
+              "outputHash": "sha256-9x08aZHZJbH2JUTqFTPY7gkfqjgXHAnYJ0dZ0NimzsA="
             }
           }
         },
         "hack": {
-          "version": "53.03-r1",
+          "version": "53.05-r1",
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "53.03-r1",
-            "outputHash": "sha256-q0IWKUGfpFdA8VyXmmsZvx7v9S2kD7pI0fUr74sj4pU="
+            "revision": "53.05-r1",
+            "outputHash": "sha256-PTDP+UxLHG4VzrHDDwVaerEasSg9m8ut8ZYgN0LO/C4="
           },
-          "xmlRev": "145f317340ac9327854318c7ba758ee2af5e1928"
+          "xmlRev": "2bd33eba052f6ea3f65f4a22670029f2311b07b4"
         }
       },
       "52.05": {
