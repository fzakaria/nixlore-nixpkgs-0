From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: 2.0.77 -> 2.1.23
Date: Sat, 24 Oct 2026 13:14:28 +0000
Message-ID: <578320.patch.5d2b569f5f47@nixpkgs.nixlore.dev>
In-Reply-To: <578320@nixpkgs.nixlore.dev>
References: <578320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578320/commits/5d2b569f5f478faa9a69886e325f525331364cbf
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/versions.json | 101 ++++++++++++++++++-------
 1 file changed, 75 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 64d7c2c51506..a9617bad2cd5 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -12,6 +12,18 @@
         "tarDirectory": "arm64",
         "url": "https://factorio.com/get-download/2.1.23/alpha/linux-arm64",
         "version": "2.1.23"
+      },
+      "stable": {
+        "candidateHashFilenames": [
+          "factorio_linux-arm64_2.1.23.tar.xz",
+          "factorio_linux-arm64_2.1.23.tar.xz"
+        ],
+        "name": "factorio_alpha_arm64-2.1.23.tar.xz",
+        "needsAuth": true,
+        "sha256": "c49989f77e2cf5bd53c5b501f3024440e0a8d507ee88aa03feb2365502b58112",
+        "tarDirectory": "arm64",
+        "url": "https://factorio.com/get-download/2.1.23/alpha/linux-arm64",
+        "version": "2.1.23"
       }
     },
     "demo": {
@@ -26,6 +38,18 @@
         "tarDirectory": "arm64",
         "url": "https://factorio.com/get-download/2.1.23/demo/linux-arm64",
         "version": "2.1.23"
+      },
+      "stable": {
+        "candidateHashFilenames": [
+          "factorio-demo_linux-arm64_2.1.23.tar.xz",
+          "factorio-demo_linux-arm64_2.1.23.tar.xz"
+        ],
+        "name": "factorio_demo_arm64-2.1.23.tar.xz",
+        "needsAuth": false,
+        "sha256": "c98da594e45a97f6e3f6257e3d3b4dff76074a7e7963c2d9383f57bb39249c3a",
+        "tarDirectory": "arm64",
+        "url": "https://factorio.com/get-download/2.1.23/demo/linux-arm64",
+        "version": "2.1.23"
       }
     },
     "expansion": {
@@ -40,6 +64,18 @@
         "tarDirectory": "arm64",
         "url": "https://factorio.com/get-download/2.1.23/expansion/linux-arm64",
         "version": "2.1.23"
+      },
+      "stable": {
+        "candidateHashFilenames": [
+          "factorio-space-age_linux-arm64_2.1.23.tar.xz",
+          "factorio-space-age_linux-arm64_2.1.23.tar.xz"
+        ],
+        "name": "factorio_expansion_arm64-2.1.23.tar.xz",
+        "needsAuth": true,
+        "sha256": "1bcf981cd4db5fbc45858e11d50c9303648c1319f56ababd2ceee47bbd4a9ba8",
+        "tarDirectory": "arm64",
+        "url": "https://factorio.com/get-download/2.1.23/expansion/linux-arm64",
+        "version": "2.1.23"
       }
     },
     "headless": {
@@ -55,6 +91,19 @@
         "tarDirectory": "arm64",
         "url": "https://factorio.com/get-download/2.1.23/headless/linux-arm64",
         "version": "2.1.23"
+      },
+      "stable": {
+        "candidateHashFilenames": [
+          "factorio-headless_linux-arm64_2.1.23.tar.xz",
+          "factorio-headless_linux-arm64_2.1.23.tar.xz",
+          "factorio_headless_arm64_2.1.23.tar.xz"
+        ],
+        "name": "factorio_headless_arm64-2.1.23.tar.xz",
+        "needsAuth": false,
+        "sha256": "bf130c30eedbacc0d52ff7c4ef3c9a40c25159736cf5f934d2ef3857ed0c251a",
+        "tarDirectory": "arm64",
+        "url": "https://factorio.com/get-download/2.1.23/headless/linux-arm64",
+        "version": "2.1.23"
       }
     }
   },
@@ -74,15 +123,15 @@
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux64_2.0.77.tar.xz",
-          "factorio_linux_2.0.77.tar.xz"
+          "factorio_linux64_2.1.23.tar.xz",
+          "factorio_linux_2.1.23.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.77.tar.xz",
+        "name": "factorio_alpha_x64-2.1.23.tar.xz",
         "needsAuth": true,
-        "sha256": "2e7c26d999c140335abb82c5e642cdd4c98db559633562d7ad9844aff4f273ff",
+        "sha256": "d49505f6c5ac7ea3a1bac80a9bce2d6926bbd580db42733596413451192a5e18",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.77/alpha/linux64",
-        "version": "2.0.77"
+        "url": "https://factorio.com/get-download/2.1.23/alpha/linux64",
+        "version": "2.1.23"
       }
     },
     "demo": {
@@ -100,15 +149,15 @@
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-demo_linux64_2.0.77.tar.xz",
-          "factorio-demo_linux_2.0.77.tar.xz"
+          "factorio-demo_linux64_2.1.23.tar.xz",
+          "factorio-demo_linux_2.1.23.tar.xz"
         ],
-        "name": "factorio_demo_x64-2.0.77.tar.xz",
+        "name": "factorio_demo_x64-2.1.23.tar.xz",
         "needsAuth": false,
-        "sha256": "f2fc889de1924b551cf52ca2ce2c73251f9c20ee2ae38cc8e973415baffef2a1",
+        "sha256": "66e1e4bcc892b97b145fb57f20952329a884764848fc261aad6ffa89604e5f22",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.77/demo/linux64",
-        "version": "2.0.77"
+        "url": "https://factorio.com/get-download/2.1.23/demo/linux64",
+        "version": "2.1.23"
       }
     },
     "expansion": {
@@ -126,15 +175,15 @@
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux64_2.0.77.tar.xz",
-          "factorio-space-age_linux_2.0.77.tar.xz"
+          "factorio-space-age_linux64_2.1.23.tar.xz",
+          "factorio-space-age_linux_2.1.23.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.77.tar.xz",
+        "name": "factorio_expansion_x64-2.1.23.tar.xz",
         "needsAuth": true,
-        "sha256": "068cd4778459569cb46e8a8acde1c404969ad533d7e479789af9fce0d29f10a4",
+        "sha256": "158cc3888e00d833a8ff402b045067fa3adbbd0b7b2b46a195f3ff901b79279b",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.77/expansion/linux64",
-        "version": "2.0.77"
+        "url": "https://factorio.com/get-download/2.1.23/expansion/linux64",
+        "version": "2.1.23"
       }
     },
     "headless": {
@@ -153,17 +202,17 @@
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux64_2.0.77.tar.xz",
-          "factorio-headless_linux_2.0.77.tar.xz",
-          "factorio_headless_x64_2.0.77.tar.xz"
+          "factorio-headless_linux64_2.1.23.tar.xz",
+          "factorio-headless_linux_2.1.23.tar.xz",
+          "factorio_headless_x64_2.1.23.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.77.tar.xz",
+        "name": "factorio_headless_x64-2.1.23.tar.xz",
         "needsAuth": false,
-        "sha256": "c4efc11529f74d37c96933e291e0db73fd9f5aa4738913d9301b24680b3e947f",
+        "sha256": "4633250f7747676279fb210a1717ba34caed6b9890c951fb3e469eefe43c46b9",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.77/headless/linux64",
-        "version": "2.0.77"
+        "url": "https://factorio.com/get-download/2.1.23/headless/linux64",
+        "version": "2.1.23"
       }
     }
   }
-}
+}
\ No newline at end of file
