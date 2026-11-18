From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.326 -> 2.1.327
Date: Wed, 18 Nov 2026 06:45:05 +0000
Message-ID: <589772.patch.8c6ddff2e7c6@nixpkgs.nixlore.dev>
In-Reply-To: <589772@nixpkgs.nixlore.dev>
References: <589772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589772/commits/8c6ddff2e7c6d56cc9afe2207564f342b6ab67b6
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
index 7f37e4e26c52..9981484bfffc 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.326",
+  "version": "2.1.327",
   "manifestSignatureEnforcement": "flag",
-  "commit": "e601e33ab7cb260b9713df44fa4406cde23c91a0",
-  "buildDate": "2026-11-16T17:28:22Z",
+  "commit": "f467840f2a4cef7025c988cdd4deac9aba5e264a",
+  "buildDate": "2026-11-17T18:31:39Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "54df908478d26bca61942d6745b5e4c6a4f2af1d30f95566df2fe580d987a94c",
-      "size": 121575125,
+      "checksum": "bba95782cd2be6baa993d93fe35719eb7a168ce8cfb12b9967e84f2f31341abb",
+      "size": 121833959,
       "bundle": {
-        "checksum": "c4434d650cb33999939847a668017baf105911f3345d7e63df3dbd22de596ca2",
-        "size": 121572955
+        "checksum": "12b8ad19c8e569093a03dc4ff3de9d93efee384810c05f7e79f2b3b6b2c56aba",
+        "size": 121836633
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "3c36ff5545e026161054cac99a061e7562327506d47838928391fdc8e0129b7e",
-      "size": 129155707,
+      "checksum": "61e0618f147caa94eebfc4b3a5011c95f8ed355fc387fc7597ca58958d942567",
+      "size": 129401570,
       "bundle": {
-        "checksum": "657e649501ff044ed1e8d9f4f321dd1c20e3be6949d8472eba3db29cdf5b9a8d",
-        "size": 129148319
+        "checksum": "d69384a537eef9bc463326f6a2cab8d6d82debbe9f2b3f8e8ffdb11e670334c1",
+        "size": 129401787
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "d5ca836da289593d5ebfc6bac21fa7954ad66f1eaf22f9860916ec0608d1ed2e",
-      "size": 132819275
+      "checksum": "2f2201df61973fc0637e5e50c0c81c75884bec3ca7eed856e3242ab4cfb22e17",
+      "size": 133077941
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "8a6e8f4fdc137f93359285d0677640dcd73e67a35ffabeab8c042d433d685abd",
-      "size": 134248725
+      "checksum": "a7ba3640f5c656d697b743c20bcfa4470e8b4e88aa352be82dafe3041d5f8961",
+      "size": 134515965
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "5879b7b84189ed5c120a3f36179159d56fc42af72272742842b4bf632b7c3aa6",
-      "size": 126991630
+      "checksum": "b138f2d35da647a95a6b3d0ab0c4edd53591cf527507c03f5cc154cc35fc8f35",
+      "size": 127253974
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "b617d2464d17d3d42602072da9a04b0e0615474f8a23747b6b14e0bc2a50623e",
-      "size": 128488017
+      "checksum": "4081ee69a1e09f8e219fd1eb475c275e4ee8a52e92cee1919ccca7bce66f7f3d",
+      "size": 128762925
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "d31a4581af928af7cecf38efc2229a154286b41888d28640ddf5f1f229c64f92",
-      "size": 136770114
+      "checksum": "689a7f718b3653bf7aff96bb4cd3042adc76b5bc74fadcc3af23a548458a48e5",
+      "size": 137009857
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "f6ede2a432939a1ce102304586c28e75778f03adac4c2f781779bf5affd0a8a0",
-      "size": 130606094
+      "checksum": "18418aea0b5879318b2fb1ab3702c944cef79dd6a1c22a7367de3a24b2e208ce",
+      "size": 130871478
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.292",
       "0.3.293",
       "0.3.294",
       "0.3.295",
@@ -84,7 +83,8 @@
       "0.3.322",
       "0.3.323",
       "0.3.324",
-      "0.3.325"
+      "0.3.325",
+      "0.3.326"
     ],
     "harnessSchema": 1
   }
