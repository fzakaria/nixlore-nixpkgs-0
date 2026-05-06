From: "Jan Roehrich" <jan.roehrich@vcluster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-terminal: 0.2026.04.15.08.45.stable_04 -> 0.2026.04.29.08.57.stable_01
Date: Wed, 06 May 2026 06:25:01 +0000
Message-ID: <517148.patch.cb0fa5588770@nixpkgs.nixlore.dev>
In-Reply-To: <517148@nixpkgs.nixlore.dev>
References: <517148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517148/commits/cb0fa55887707148fa29353aaa2c36a2c30b3fac
X-GitHub-Login: roehrijn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

License changed from unfree to AGPL-3.0/MIT as Warp went open-source on 2026-04-28.
https://www.warp.dev/blog/warp-is-now-open-source
---
 pkgs/by-name/wa/warp-terminal/package.nix   |  5 ++++-
 pkgs/by-name/wa/warp-terminal/versions.json | 12 ++++++------
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 04fa9935dbf8..4b002bdb6b6a 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -122,7 +122,10 @@ let
   meta = {
     description = "Rust-based terminal";
     homepage = "https://www.warp.dev";
-    license = lib.licenses.unfree;
+    license = with lib.licenses; [
+      agpl3Only
+      mit
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
       imadnyc
diff --git a/pkgs/by-name/wa/warp-terminal/versions.json b/pkgs/by-name/wa/warp-terminal/versions.json
index c9b66f380fbc..6df6eb6e6b17 100644
--- a/pkgs/by-name/wa/warp-terminal/versions.json
+++ b/pkgs/by-name/wa/warp-terminal/versions.json
@@ -1,14 +1,14 @@
 {
   "darwin": {
-    "hash": "sha256-Mff9jfrWQJ2YovS+yW7/NhwGDGASIvUFEAaH04YF6rw=",
-    "version": "0.2026.04.15.08.45.stable_04"
+    "hash": "sha256-5HoZzXI2Kwc1vzp+5FuhO4/P/p57X7Z62yQT8ZM1vAc=",
+    "version": "0.2026.04.29.08.57.stable_01"
   },
   "linux_x86_64": {
-    "hash": "sha256-tGhC+pjPQTTd5XTKwQJ/ctnLcQY6lvvI6zRjXByon5g=",
-    "version": "0.2026.04.15.08.45.stable_04"
+    "hash": "sha256-93IBcHfExMduG2idnpCif6hD3vO+/tsQGF7FlgS6meE=",
+    "version": "0.2026.04.29.08.57.stable_01"
   },
   "linux_aarch64": {
-    "hash": "sha256-U7gctUpWhJP2hfF62I7wh/cdE9ixVEVnKd6B1dOoLfc=",
-    "version": "0.2026.04.15.08.45.stable_04"
+    "hash": "sha256-2XGgK20SLFiSBix/WXuW0yCkp46HzBtWJD+5I+H9js8=",
+    "version": "0.2026.04.29.08.57.stable_01"
   }
 }
