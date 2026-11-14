From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] claude-code: 2.1.322 -> 2.1.323
Date: Sat, 14 Nov 2026 01:43:25 +0000
Message-ID: <587931.patch.46057d5b1cd4@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/46057d5b1cd4cb236c68781206ceb88bae8d81d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index cff9491084fe..2c22141f3927 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.322",
+  "version": "2.1.323",
   "manifestSignatureEnforcement": "flag",
-  "commit": "660928a5946898d0c8d3488f20dd9b0b2da4ec09",
-  "buildDate": "2026-11-10T00:55:10Z",
+  "commit": "66b1ade1dce6269a9b608cea1920135b24a97a66",
+  "buildDate": "2026-11-12T19:31:05Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "a542c514a07d0ca09408df2b8608be6c524389f232327d196b26f5b41056b813",
-      "size": 111935108,
+      "checksum": "20788f38f520395da5dc315ba6ef2f86c6a0850d9104e6b870cd980697e81055",
+      "size": 118781257,
       "bundle": {
-        "checksum": "605c046b1336f2f2735b1a586dc0ec0bb5723aa1b8dca8bb1ac3801a2fe1f3f8",
-        "size": 111942823
+        "checksum": "a5f13aba4b80632e135ba16cdc4447e09e6bda8b50ef161e56425e1814ddcd6a",
+        "size": 118784495
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "d81496870c5f569b718137d2e94ec4a7d05ed3333e904444cf5d99735786689b",
-      "size": 119125058,
+      "checksum": "429ba46778e710d5aa2ad1f393bbaa50ed1caec06f2857bf7f4aeb37a5d04590",
+      "size": 126286053,
       "bundle": {
-        "checksum": "3bcc655bd03ba12a4426f0565162d5912b2a814700a04aed7456d12500d3d705",
-        "size": 119125236
+        "checksum": "67b9e2580ee4409ed0cd96a0abc025ad780957dde929673d77d8df14bc13cc46",
+        "size": 126295354
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "2c6be1e9fca1dcb894e47e11672f4432f4cf8a879f5e530289ad30802100c5d7",
-      "size": 123279227
+      "checksum": "fe84a70e49198b4489aeadbe08cdbfb6a01abf2ca0d8dfe861d5f933e4e1516b",
+      "size": 129532075
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "9bb7558bd992ca457e6458bf1686572f7a3156b8331dd8443391dbfe590c1eed",
-      "size": 124485497
+      "checksum": "d5f85ac4e9b7ca95e6bbeeeaf05af7c20ff62ddd2a0f49b1f4a0699c30ab0686",
+      "size": 130777066
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "e2b0ff03a19f90846b05e95a438f14817e657bc293bec1dbb1154c79d2182ce7",
-      "size": 117279290
+      "checksum": "bd2ae28831539361063fef4ca91f7f64f72536357d48e0ed074162ce9eba9d36",
+      "size": 124223178
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "8db92bd4d8ae22d50e072bc7874f9e62c29fadef0168a7599c28f9226f6f861e",
-      "size": 118677413
+      "checksum": "ea6b603ed1bba741d15a29768fdc9c17a316f5532603aefa372d4f15a6b32f9e",
+      "size": 125706864
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "ccbad6f104f35a2ddd699b733af71078225f1f22d9d5953e30f009a823874b83",
-      "size": 126377085
+      "checksum": "d64c7b91dc852ac94aea1cd02cffd5665b181ccc8b78e26750b9089978d3ff5a",
+      "size": 133390457
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "9d8f5d80c1518d32055c4fe8a74702861c7b9cb037a33f4ec9699a3245c58097",
-      "size": 120408102
+      "checksum": "840ae1b96055acd8c82773453798020ca302e5eafaa9aaf708622b03bb3642dd",
+      "size": 127315254
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.288",
       "0.3.289",
       "0.3.290",
       "0.3.291",
@@ -84,7 +83,8 @@
       "0.3.317",
       "0.3.318",
       "0.3.319",
-      "0.3.321"
+      "0.3.321",
+      "0.3.322"
     ],
     "harnessSchema": 1
   }
