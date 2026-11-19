From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.327 -> 2.1.328
Date: Thu, 19 Nov 2026 06:42:36 +0000
Message-ID: <590249.patch.99e816f3a69d@nixpkgs.nixlore.dev>
In-Reply-To: <590249@nixpkgs.nixlore.dev>
References: <590249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590249/commits/99e816f3a69dfc7bc7406722da95019e265f8eec
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 9981484bfffc..2e00b628f083 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.327",
+  "version": "2.1.328",
   "manifestSignatureEnforcement": "flag",
-  "commit": "f467840f2a4cef7025c988cdd4deac9aba5e264a",
-  "buildDate": "2026-11-17T18:31:39Z",
+  "commit": "e96a84ee7f68e91a62663957e57e2ae3c6cc1e5f",
+  "buildDate": "2026-11-18T21:58:47Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "bba95782cd2be6baa993d93fe35719eb7a168ce8cfb12b9967e84f2f31341abb",
-      "size": 121833959,
+      "checksum": "5c1e357bada5a66373e0705cb0e1213d3e49d086de0dcc11892e3063bc9da5dc",
+      "size": 121772280,
       "bundle": {
-        "checksum": "12b8ad19c8e569093a03dc4ff3de9d93efee384810c05f7e79f2b3b6b2c56aba",
-        "size": 121836633
+        "checksum": "c141a31688d6f65741f837ff72ee5e50e55d414b3a2953802b1b1929d8684a07",
+        "size": 121772371
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "61e0618f147caa94eebfc4b3a5011c95f8ed355fc387fc7597ca58958d942567",
-      "size": 129401570,
+      "checksum": "6e2c9fb67e81932a0ec2255dbdc3e975035ba3dc2bc091de44186330662df54c",
+      "size": 129336341,
       "bundle": {
-        "checksum": "d69384a537eef9bc463326f6a2cab8d6d82debbe9f2b3f8e8ffdb11e670334c1",
-        "size": 129401787
+        "checksum": "5cca01867d63d5ddd68c1d5e3c24e26b936fa523801e4ebf48de19ae0c6e013e",
+        "size": 129358594
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "2f2201df61973fc0637e5e50c0c81c75884bec3ca7eed856e3242ab4cfb22e17",
-      "size": 133077941
+      "checksum": "c92f528d76713f97e5c7f443fc2459670a833182cb4314575ec939dadb4c77b5",
+      "size": 133012109
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "a7ba3640f5c656d697b743c20bcfa4470e8b4e88aa352be82dafe3041d5f8961",
-      "size": 134515965
+      "checksum": "10f24c9cfcbf3c586e6d281815dce9b561eb8acc6b8c0f26b8f0af5e56fa7605",
+      "size": 134447231
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "b138f2d35da647a95a6b3d0ab0c4edd53591cf527507c03f5cc154cc35fc8f35",
-      "size": 127253974
+      "checksum": "a8b32e3e4846288d0c43221093c7c91f602f0e9bdaf5a1e639e61c641218d81f",
+      "size": 127180557
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "4081ee69a1e09f8e219fd1eb475c275e4ee8a52e92cee1919ccca7bce66f7f3d",
-      "size": 128762925
+      "checksum": "b785427a8c4085109ed7f7f30df4d4cf4882585721dd158a658d50d6774d4ab7",
+      "size": 128674948
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "689a7f718b3653bf7aff96bb4cd3042adc76b5bc74fadcc3af23a548458a48e5",
-      "size": 137009857
+      "checksum": "23e64dd91c09d522eb3571647e27efc40c174865ab5aa532d070d2ccb026c9a6",
+      "size": 136951682
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "18418aea0b5879318b2fb1ab3702c944cef79dd6a1c22a7367de3a24b2e208ce",
-      "size": 130871478
+      "checksum": "5ee58c8bfe08c790d5d249a1121cb44ab8efe195535ac016e4a6b543850b873e",
+      "size": 130822681
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.293",
       "0.3.294",
       "0.3.295",
       "0.3.296",
@@ -84,7 +83,8 @@
       "0.3.323",
       "0.3.324",
       "0.3.325",
-      "0.3.326"
+      "0.3.326",
+      "0.3.327"
     ],
     "harnessSchema": 1
   }
