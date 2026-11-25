From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.331 -> 2.1.332
Date: Wed, 25 Nov 2026 06:44:40 +0000
Message-ID: <592860.patch.d1c4869be604@nixpkgs.nixlore.dev>
In-Reply-To: <592860@nixpkgs.nixlore.dev>
References: <592860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592860/commits/d1c4869be6041a76e3ae1603ffa3be6d821ce1dd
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
index f8116f9569a1..9457d65526a9 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.331",
+  "version": "2.1.332",
   "manifestSignatureEnforcement": "flag",
-  "commit": "3c6b6136f768e339d752df27c19f2d6b513e2bd6",
-  "buildDate": "2026-11-23T17:22:06Z",
+  "commit": "f2426755e0f17a3e021ff027d3c7af1ed42aedc2",
+  "buildDate": "2026-11-24T21:02:40Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "f129303752e09665843a586b1076e273568d1e5acaa5b2a6e62c316bb1cf6e5a",
-      "size": 130679755,
+      "checksum": "8a4cbdcb6279039c5584562a75154a818f622476c8e46de1f9ae1cbe40c12859",
+      "size": 131482090,
       "bundle": {
-        "checksum": "5cdc5c10ac5c5038e87da4cf2511b1ca38b1697cd6298b653f1ae43de57e25d4",
-        "size": 130690599
+        "checksum": "06a778666111d240be4c669fed0708b6a8f2f510b2f3f31da9b674ce5076a2b7",
+        "size": 131487264
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "1be3d8e06d1225899f4b74875b67928e9b8617fc7cb1c4f243aea1318083c8d4",
-      "size": 138824034,
+      "checksum": "b3b85859ab1151dae1c0c2e17f7f4e958a3ad73e00224b8655c1cb71abcc192a",
+      "size": 139249432,
       "bundle": {
-        "checksum": "5864df22ce05cb199764549973927a0a69c2d44a35e0adf349323a1d674d4aef",
-        "size": 138813330
+        "checksum": "0cea28a126c9adb8aa85aa2ba041f0b182624c40cc6f0c8d65d5940b9b8e8232",
+        "size": 139251195
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "ce1ce2361762fa1944996e1f9a9ffeaf58d8e7383466c05ce4752c6c32d0046c",
-      "size": 141793950
+      "checksum": "b76015ad1663566187a721e5641f6190722c0d2f95bfc35ff42ef4781fae0fa3",
+      "size": 141095321
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "1466fdce6621ff0b69ae75faf43a35c9d2ff6a19523c42aa66a6858f566fcf62",
-      "size": 143316358
+      "checksum": "e9f53728e093fb9bea7e9c75094b6cfd7e6a82ee3791efbbf22238d6695f6220",
+      "size": 144349900
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "eb316cb20845ace1b82a92bc11f6179103ca1781c7e1cf9d66d6ddc7f0884056",
-      "size": 135096877
+      "checksum": "03aecafd85b1f8668bb50bbb18ca5745e68b83c7ba38064dd2acce5d6e0afa5f",
+      "size": 135006887
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "b3e7e6d69be0a7d4498077e3a629abf729be7b01ee75898eed1e0061f88bbf75",
-      "size": 136766695
+      "checksum": "d8af975627cf41dea803f68aa04890949cb622d197a5306566489f72ee757553",
+      "size": 137793372
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "8ceec14ae60c52df90923a0a8d7ffd93b43ed0b392866920aac8d561d45734c8",
-      "size": 146095455
+      "checksum": "afa8b6fb4a90f7ba95d3719db840abf2477f32dbfeb7c6a16bfc07a38fa147c0",
+      "size": 145424831
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "0bf98e4bc2db1130fa3c4535455f5904c102df784e17c61aca0a93e940a9d2b7",
-      "size": 139424528
+      "checksum": "46e49f9eb07aa817e24ffd378347fd1bd16dceec63cb79766a8ff1833d949f16",
+      "size": 141091150
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.299",
       "0.3.300",
       "0.3.301",
       "0.3.302",
@@ -84,7 +83,8 @@
       "0.3.327",
       "0.3.328",
       "0.3.329",
-      "0.3.330"
+      "0.3.330",
+      "0.3.331"
     ],
     "harnessSchema": 1
   }
