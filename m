From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages.dwarf-fortress-original: 52.05 -> 53.01
Date: Tue, 04 Nov 2025 10:56:41 +0000
Message-ID: <458424.patch.ee93bf235164@nixpkgs.nixlore.dev>
In-Reply-To: <458424@nixpkgs.nixlore.dev>
References: <458424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458424/commits/ee93bf235164de3d153e9e281f29a4324f81b1a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/df.lock.json | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index f27b80fea6c5..6f9cc398e2ac 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -1,10 +1,30 @@
 {
   "game": {
     "latest": {
-      "linux": "52.05",
+      "linux": "53.01",
       "darwin": "0.47.05"
     },
     "versions": {
+      "53.01": {
+        "df": {
+          "version": "53.01",
+          "urls": {
+            "linux": {
+              "url": "https://www.bay12games.com/dwarves/df_53_01_linux.tar.bz2",
+              "outputHash": "sha256-ZBedbvoYG2GEv5D/HtOD89e7az0dKiB6szTAx50Z674="
+            }
+          }
+        },
+        "hack": {
+          "version": "53.01-r1",
+          "git": {
+            "url": "https://github.com/DFHack/dfhack.git",
+            "revision": "53.01-r1",
+            "outputHash": "sha256-7jgYokJ8Uuxc9kMiAZJRQuQRglpEsQ97yq9qGPsxeHw="
+          },
+          "xmlRev": "c7da8a737657117ff5c8752b7ca08bb5392e02e0"
+        }
+      },
       "52.05": {
         "df": {
           "version": "52.05",
