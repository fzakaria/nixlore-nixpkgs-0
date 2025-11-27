From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages: DF 53.05 -> DF 53.06
Date: Thu, 27 Nov 2025 22:55:08 +0000
Message-ID: <465765.patch.0baff0ecb70b@nixpkgs.nixlore.dev>
In-Reply-To: <465765@nixpkgs.nixlore.dev>
References: <465765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465765/commits/0baff0ecb70bcdbf3435116512190c6236b74bf0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performed the following automatic DF updates:

- DF 53.05 -> DF 53.06

(cherry picked from commit 121cd8a8a857c2343c49cc6356e4069094931f6d)
---
 pkgs/games/dwarf-fortress/df.lock.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index a7c577be9824..b3fda97b6897 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,28 +1,28 @@
 {
   "game": {
     "latest": {
-      "linux": "53.05",
+      "linux": "53.06",
       "darwin": "0.47.05"
     },
     "versions": {
-      "53.05": {
+      "53.06": {
         "df": {
-          "version": "53.05",
+          "version": "53.06",
           "urls": {
             "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_53_05_linux.tar.bz2",
-              "outputHash": "sha256-9x08aZHZJbH2JUTqFTPY7gkfqjgXHAnYJ0dZ0NimzsA="
+              "url": "https://www.bay12games.com/dwarves/df_53_06_linux.tar.bz2",
+              "outputHash": "sha256-PSoYP9XVgAYMPih3uP2pCMwkWic3jPkz+V5j9g0KO1A="
             }
           }
         },
         "hack": {
-          "version": "53.05-r1",
+          "version": "53.06-r1",
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "53.05-r1",
-            "outputHash": "sha256-PTDP+UxLHG4VzrHDDwVaerEasSg9m8ut8ZYgN0LO/C4="
+            "revision": "53.06-r1",
+            "outputHash": "sha256-tjhfr7UKGaiuzjanFrYeG8CS20EDjPchB2fQr/hz9HI="
           },
-          "xmlRev": "2bd33eba052f6ea3f65f4a22670029f2311b07b4"
+          "xmlRev": "24322fe4a30209399c1c5fe903726828edd9032b"
         }
       },
       "52.05": {
