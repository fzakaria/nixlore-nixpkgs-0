From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] factorio-experimental, factorio-headless-experimental: 2.1.21 -> 2.1.22
Date: Thu, 15 Oct 2026 12:13:56 +0000
Message-ID: <574430.patch.3f59731c72f9@nixpkgs.nixlore.dev>
In-Reply-To: <574430@nixpkgs.nixlore.dev>
References: <574430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574430/commits/3f59731c72f9220eb10fc9b5c0f6192f53be3d26
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/versions.json | 104 ++++++++++++++-----------
 1 file changed, 59 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 433f95f12899..67b8d40b18a9 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,44 +3,58 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux-arm64_2.1.21.tar.xz",
-          "factorio_linux-arm64_2.1.21.tar.xz"
+          "factorio_linux-arm64_2.1.22.tar.xz",
+          "factorio_linux-arm64_2.1.22.tar.xz"
         ],
-        "name": "factorio_alpha_arm64-2.1.21.tar.xz",
+        "name": "factorio_alpha_arm64-2.1.22.tar.xz",
         "needsAuth": true,
-        "sha256": "264044a4a42eb9a993ebfcc73f905812d35158632370fefc52c4a1a1a955aa5f",
+        "sha256": "5d6ff79eb190a29d4fb78b86d50fa28e099feffbc8b394c3d4f515a886ab5bf1",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.21/alpha/linux-arm64",
-        "version": "2.1.21"
+        "url": "https://factorio.com/get-download/2.1.22/alpha/linux-arm64",
+        "version": "2.1.22"
+      }
+    },
+    "demo": {
+      "experimental": {
+        "candidateHashFilenames": [
+          "factorio-demo_linux-arm64_2.1.22.tar.xz",
+          "factorio-demo_linux-arm64_2.1.22.tar.xz"
+        ],
+        "name": "factorio_demo_arm64-2.1.22.tar.xz",
+        "needsAuth": false,
+        "sha256": "e3f0c92f0a23bc89118e2ff97ad5fc4937e2df5383a928c7bf69a480e1b89745",
+        "tarDirectory": "arm64",
+        "url": "https://factorio.com/get-download/2.1.22/demo/linux-arm64",
+        "version": "2.1.22"
       }
     },
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux-arm64_2.1.21.tar.xz",
-          "factorio-space-age_linux-arm64_2.1.21.tar.xz"
+          "factorio-space-age_linux-arm64_2.1.22.tar.xz",
+          "factorio-space-age_linux-arm64_2.1.22.tar.xz"
         ],
-        "name": "factorio_expansion_arm64-2.1.21.tar.xz",
+        "name": "factorio_expansion_arm64-2.1.22.tar.xz",
         "needsAuth": true,
-        "sha256": "49c6e25a2e6e91351d47115ec1f10a52b761323bec42461642feb151efca4628",
+        "sha256": "47ce7c8d72f20b3265522bdb9ae31485dcb5097c25d1e8e13097d7f63824ea94",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.21/expansion/linux-arm64",
-        "version": "2.1.21"
+        "url": "https://factorio.com/get-download/2.1.22/expansion/linux-arm64",
+        "version": "2.1.22"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux-arm64_2.1.21.tar.xz",
-          "factorio-headless_linux-arm64_2.1.21.tar.xz",
-          "factorio_headless_arm64_2.1.21.tar.xz"
+          "factorio-headless_linux-arm64_2.1.22.tar.xz",
+          "factorio-headless_linux-arm64_2.1.22.tar.xz",
+          "factorio_headless_arm64_2.1.22.tar.xz"
         ],
-        "name": "factorio_headless_arm64-2.1.21.tar.xz",
+        "name": "factorio_headless_arm64-2.1.22.tar.xz",
         "needsAuth": false,
-        "sha256": "8ded7ed5a0eac128b686df6383815401852ff4402249daf43bc9885d38b93be7",
+        "sha256": "98142951e553a5a7b00bd49c3a15608165f502c9116c2868a672e485dca10b00",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.21/headless/linux-arm64",
-        "version": "2.1.21"
+        "url": "https://factorio.com/get-download/2.1.22/headless/linux-arm64",
+        "version": "2.1.22"
       }
     }
   },
@@ -48,15 +62,15 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux64_2.1.21.tar.xz",
-          "factorio_linux_2.1.21.tar.xz"
+          "factorio_linux64_2.1.22.tar.xz",
+          "factorio_linux_2.1.22.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.1.21.tar.xz",
+        "name": "factorio_alpha_x64-2.1.22.tar.xz",
         "needsAuth": true,
-        "sha256": "795252971d6fd33d2160721c3c2f678640cd08216bb5e11ce5244a32bc0d8be8",
+        "sha256": "2241fde5b8a5e3ccee712dd4336f571f4efcfc1bf72dc73acb27203a6838c13d",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.21/alpha/linux64",
-        "version": "2.1.21"
+        "url": "https://factorio.com/get-download/2.1.22/alpha/linux64",
+        "version": "2.1.22"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -74,15 +88,15 @@
     "demo": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-demo_linux64_2.0.77.tar.xz",
-          "factorio-demo_linux_2.0.77.tar.xz"
+          "factorio-demo_linux64_2.1.22.tar.xz",
+          "factorio-demo_linux_2.1.22.tar.xz"
         ],
-        "name": "factorio_demo_x64-2.0.77.tar.xz",
+        "name": "factorio_demo_x64-2.1.22.tar.xz",
         "needsAuth": false,
-        "sha256": "f2fc889de1924b551cf52ca2ce2c73251f9c20ee2ae38cc8e973415baffef2a1",
+        "sha256": "a7dfd5e20f2d5bd2e56a4cf8f99169c9e123a8a870995e70a98756ad5acbe81d",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.77/demo/linux64",
-        "version": "2.0.77"
+        "url": "https://factorio.com/get-download/2.1.22/demo/linux64",
+        "version": "2.1.22"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -100,15 +114,15 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux64_2.1.21.tar.xz",
-          "factorio-space-age_linux_2.1.21.tar.xz"
+          "factorio-space-age_linux64_2.1.22.tar.xz",
+          "factorio-space-age_linux_2.1.22.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.1.21.tar.xz",
+        "name": "factorio_expansion_x64-2.1.22.tar.xz",
         "needsAuth": true,
-        "sha256": "3289ecfbea0852e1a398a0984fbe3ed6abbd6437af6e83edf0f9fe28735b4571",
+        "sha256": "e916f96f04d61842033e05f3510dbbe38697371fefeba1405978acd639739d73",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.21/expansion/linux64",
-        "version": "2.1.21"
+        "url": "https://factorio.com/get-download/2.1.22/expansion/linux64",
+        "version": "2.1.22"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -126,16 +140,16 @@
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux64_2.1.21.tar.xz",
-          "factorio-headless_linux_2.1.21.tar.xz",
-          "factorio_headless_x64_2.1.21.tar.xz"
+          "factorio-headless_linux64_2.1.22.tar.xz",
+          "factorio-headless_linux_2.1.22.tar.xz",
+          "factorio_headless_x64_2.1.22.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.1.21.tar.xz",
+        "name": "factorio_headless_x64-2.1.22.tar.xz",
         "needsAuth": false,
-        "sha256": "ff634a91048841483f5c000c070447999cc860d61b552d3f82b612c8a87372d8",
+        "sha256": "b0e30171c695cd55df360a1d519d330d6f4a1701be47667ffd052660e99d4595",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.21/headless/linux64",
-        "version": "2.1.21"
+        "url": "https://factorio.com/get-download/2.1.22/headless/linux64",
+        "version": "2.1.22"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -152,4 +166,4 @@
       }
     }
   }
-}
+}
\ No newline at end of file
