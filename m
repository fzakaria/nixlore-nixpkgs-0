From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-terminal: 0.2025.12.17.17.17.stable_02 -> 0.2026.02.18.08.22.stable_02
Date: Sun, 22 Feb 2026 08:28:07 +0000
Message-ID: <492971.patch.a02b9f5982d1@nixpkgs.nixlore.dev>
In-Reply-To: <492971@nixpkgs.nixlore.dev>
References: <492971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492971/commits/a02b9f5982d1be8ebdaf1fb368c1ddb24793176a
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warp-terminal/package.nix   |  2 ++
 pkgs/by-name/wa/warp-terminal/versions.json | 12 ++++++------
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 85574bd97d63..04fa9935dbf8 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -18,6 +18,7 @@
   libxcursor,
   libx11,
   libxcb,
+  xz, # liblzma
   zlib,
   makeWrapper,
   waylandSupport ? false,
@@ -57,6 +58,7 @@ let
       fontconfig
       (lib.getLib stdenv.cc.cc) # libstdc++.so libgcc_s.so
       zlib
+      xz
     ];
 
     runtimeDependencies = [
diff --git a/pkgs/by-name/wa/warp-terminal/versions.json b/pkgs/by-name/wa/warp-terminal/versions.json
index c8960f2d2887..643b7ffe2131 100644
--- a/pkgs/by-name/wa/warp-terminal/versions.json
+++ b/pkgs/by-name/wa/warp-terminal/versions.json
@@ -1,14 +1,14 @@
 {
   "darwin": {
-    "hash": "sha256-C4NvlFEVIN3Qi//o7vPkpBGtkOBRCPOA8CUGc/3Rz0E=",
-    "version": "0.2025.12.17.17.17.stable_02"
+    "hash": "sha256-HiMDB8x72zL8XZJ36M2mVfF2CiPDCh//MnKC1ZJYWvU=",
+    "version": "0.2026.02.18.08.22.stable_02"
   },
   "linux_x86_64": {
-    "hash": "sha256-VGNIXVhrVu9Kqtg09E9MPPjvX87tNT6E7Ls6/+JkhO0=",
-    "version": "0.2025.12.17.17.17.stable_02"
+    "hash": "sha256-+CRcerac94LJjwamaEVVyl2GxHRbxydNe/xlIMQfcfU=",
+    "version": "0.2026.02.18.08.22.stable_02"
   },
   "linux_aarch64": {
-    "hash": "sha256-mTon/ue6QYTIGhG8jgA/jtTbAu5aA1xCE2yE3bdc5Pw=",
-    "version": "0.2025.12.17.17.17.stable_02"
+    "hash": "sha256-OQikiIpdegjQ7u3H6kRLc6s/4biN6l25KrHo01aEd6o=",
+    "version": "0.2026.02.18.08.22.stable_02"
   }
 }
