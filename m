From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] claude-code: 2.1.325 -> 2.1.326
Date: Mon, 16 Nov 2026 14:53:47 +0000
Message-ID: <589054.patch.19b5800c86a4@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/19b5800c86a4215d5c3d2fa7e9b9297aefc189ed
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index ac621e5b8164..7f37e4e26c52 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.325",
+  "version": "2.1.326",
   "manifestSignatureEnforcement": "flag",
-  "commit": "a360e7297ecfcddeae9ec99fb3c93153ed86aca4",
-  "buildDate": "2026-11-13T19:17:00Z",
+  "commit": "e601e33ab7cb260b9713df44fa4406cde23c91a0",
+  "buildDate": "2026-11-16T17:28:22Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "5117df01bb8150ced024d8944a9706034e0c9bf6e28ee527b8d7735397aca6db",
-      "size": 119662237,
+      "checksum": "54df908478d26bca61942d6745b5e4c6a4f2af1d30f95566df2fe580d987a94c",
+      "size": 121575125,
       "bundle": {
-        "checksum": "485fdac4332e02d74388bf7824d4bcc82207e7ded75c151869324ab0ab5d8ba8",
-        "size": 119664793
+        "checksum": "c4434d650cb33999939847a668017baf105911f3345d7e63df3dbd22de596ca2",
+        "size": 121572955
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "d92be13773f84a1cb0a378dcb0aa67dcd2c8262645f25bfa0dd7b1af21972cf2",
-      "size": 127207855,
+      "checksum": "3c36ff5545e026161054cac99a061e7562327506d47838928391fdc8e0129b7e",
+      "size": 129155707,
       "bundle": {
-        "checksum": "75357a81506001c34829251a40912ed73c33b8bb05e6822c6cd217c436c0257e",
-        "size": 127197217
+        "checksum": "657e649501ff044ed1e8d9f4f321dd1c20e3be6949d8472eba3db29cdf5b9a8d",
+        "size": 129148319
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "9e0304bfa6890a8badad29f40061f90a2a6fd704d9d47b44efc10ab74184a0ee",
-      "size": 130929554
+      "checksum": "d5ca836da289593d5ebfc6bac21fa7954ad66f1eaf22f9860916ec0608d1ed2e",
+      "size": 132819275
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "00b1b977bcc3f32eb69129f0ac3277aafb1aecbfb87c17c0af53806832ed436a",
-      "size": 132357990
+      "checksum": "8a6e8f4fdc137f93359285d0677640dcd73e67a35ffabeab8c042d433d685abd",
+      "size": 134248725
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "0ba3d79a4b1706f14a4815098b0dc630e41dfcc5119f2e3feb7ae6eb2fda1469",
-      "size": 125096445
+      "checksum": "5879b7b84189ed5c120a3f36179159d56fc42af72272742842b4bf632b7c3aa6",
+      "size": 126991630
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "584ee8c7767aa49101410d09e7b58067ca749de8ce06827448ccef11d94d9943",
-      "size": 126606790
+      "checksum": "b617d2464d17d3d42602072da9a04b0e0615474f8a23747b6b14e0bc2a50623e",
+      "size": 128488017
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "806e0a45e6f5e6ce201e4ef133dd41a30e235dc2745caceeba2351aed7878792",
-      "size": 134865344
+      "checksum": "d31a4581af928af7cecf38efc2229a154286b41888d28640ddf5f1f229c64f92",
+      "size": 136770114
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "bb79f03fa3c4d6b1e36149891c01c27b2b42a31076c61db5f27d9e0f11d83264",
-      "size": 128711245
+      "checksum": "f6ede2a432939a1ce102304586c28e75778f03adac4c2f781779bf5affd0a8a0",
+      "size": 130606094
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.291",
       "0.3.292",
       "0.3.293",
       "0.3.294",
@@ -84,7 +83,8 @@
       "0.3.321",
       "0.3.322",
       "0.3.323",
-      "0.3.324"
+      "0.3.324",
+      "0.3.325"
     ],
     "harnessSchema": 1
   }
