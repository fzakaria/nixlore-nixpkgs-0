From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.323 -> 2.1.325
Date: Sat, 14 Nov 2026 10:43:48 +0000
Message-ID: <588066.patch.b6153960faa9@nixpkgs.nixlore.dev>
In-Reply-To: <588066@nixpkgs.nixlore.dev>
References: <588066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588066/commits/b6153960faa90703ad474f1dae3a8b78df89d695
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 52 +++++++++----------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 2c22141f3927..ac621e5b8164 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,62 +1,60 @@
 {
-  "version": "2.1.323",
+  "version": "2.1.325",
   "manifestSignatureEnforcement": "flag",
-  "commit": "66b1ade1dce6269a9b608cea1920135b24a97a66",
-  "buildDate": "2026-11-12T19:31:05Z",
+  "commit": "a360e7297ecfcddeae9ec99fb3c93153ed86aca4",
+  "buildDate": "2026-11-13T19:17:00Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "20788f38f520395da5dc315ba6ef2f86c6a0850d9104e6b870cd980697e81055",
-      "size": 118781257,
+      "checksum": "5117df01bb8150ced024d8944a9706034e0c9bf6e28ee527b8d7735397aca6db",
+      "size": 119662237,
       "bundle": {
-        "checksum": "a5f13aba4b80632e135ba16cdc4447e09e6bda8b50ef161e56425e1814ddcd6a",
-        "size": 118784495
+        "checksum": "485fdac4332e02d74388bf7824d4bcc82207e7ded75c151869324ab0ab5d8ba8",
+        "size": 119664793
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "429ba46778e710d5aa2ad1f393bbaa50ed1caec06f2857bf7f4aeb37a5d04590",
-      "size": 126286053,
+      "checksum": "d92be13773f84a1cb0a378dcb0aa67dcd2c8262645f25bfa0dd7b1af21972cf2",
+      "size": 127207855,
       "bundle": {
-        "checksum": "67b9e2580ee4409ed0cd96a0abc025ad780957dde929673d77d8df14bc13cc46",
-        "size": 126295354
+        "checksum": "75357a81506001c34829251a40912ed73c33b8bb05e6822c6cd217c436c0257e",
+        "size": 127197217
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "fe84a70e49198b4489aeadbe08cdbfb6a01abf2ca0d8dfe861d5f933e4e1516b",
-      "size": 129532075
+      "checksum": "9e0304bfa6890a8badad29f40061f90a2a6fd704d9d47b44efc10ab74184a0ee",
+      "size": 130929554
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "d5f85ac4e9b7ca95e6bbeeeaf05af7c20ff62ddd2a0f49b1f4a0699c30ab0686",
-      "size": 130777066
+      "checksum": "00b1b977bcc3f32eb69129f0ac3277aafb1aecbfb87c17c0af53806832ed436a",
+      "size": 132357990
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "bd2ae28831539361063fef4ca91f7f64f72536357d48e0ed074162ce9eba9d36",
-      "size": 124223178
+      "checksum": "0ba3d79a4b1706f14a4815098b0dc630e41dfcc5119f2e3feb7ae6eb2fda1469",
+      "size": 125096445
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "ea6b603ed1bba741d15a29768fdc9c17a316f5532603aefa372d4f15a6b32f9e",
-      "size": 125706864
+      "checksum": "584ee8c7767aa49101410d09e7b58067ca749de8ce06827448ccef11d94d9943",
+      "size": 126606790
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "d64c7b91dc852ac94aea1cd02cffd5665b181ccc8b78e26750b9089978d3ff5a",
-      "size": 133390457
+      "checksum": "806e0a45e6f5e6ce201e4ef133dd41a30e235dc2745caceeba2351aed7878792",
+      "size": 134865344
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "840ae1b96055acd8c82773453798020ca302e5eafaa9aaf708622b03bb3642dd",
-      "size": 127315254
+      "checksum": "bb79f03fa3c4d6b1e36149891c01c27b2b42a31076c61db5f27d9e0f11d83264",
+      "size": 128711245
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.289",
-      "0.3.290",
       "0.3.291",
       "0.3.292",
       "0.3.293",
@@ -84,7 +82,9 @@
       "0.3.318",
       "0.3.319",
       "0.3.321",
-      "0.3.322"
+      "0.3.322",
+      "0.3.323",
+      "0.3.324"
     ],
     "harnessSchema": 1
   }
