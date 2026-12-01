From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.332 -> 2.1.333
Date: Tue, 01 Dec 2026 06:44:40 +0000
Message-ID: <595974.patch.355d483a4ede@nixpkgs.nixlore.dev>
In-Reply-To: <595974@nixpkgs.nixlore.dev>
References: <595974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595974/commits/355d483a4ede074b6d157d630a437cfa708e76d5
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
index 9457d65526a9..efb5786d4690 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.332",
+  "version": "2.1.333",
   "manifestSignatureEnforcement": "flag",
-  "commit": "f2426755e0f17a3e021ff027d3c7af1ed42aedc2",
-  "buildDate": "2026-11-24T21:02:40Z",
+  "commit": "33658db2733e999325ea930e35305517bd435b9f",
+  "buildDate": "2026-11-30T17:42:26Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "8a4cbdcb6279039c5584562a75154a818f622476c8e46de1f9ae1cbe40c12859",
-      "size": 131482090,
+      "checksum": "193e8ec63a682b58e829a75a1db02d1df49ae80ec4cca684f8e1ad324d120dd4",
+      "size": 135801007,
       "bundle": {
-        "checksum": "06a778666111d240be4c669fed0708b6a8f2f510b2f3f31da9b674ce5076a2b7",
-        "size": 131487264
+        "checksum": "875d9904cb1de6298c6c90cf3ce88ae620f297828f3b4ee578171dd65d2d720c",
+        "size": 135784310
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "b3b85859ab1151dae1c0c2e17f7f4e958a3ad73e00224b8655c1cb71abcc192a",
-      "size": 139249432,
+      "checksum": "1938247fbf7e01038189aecf6ccf049c5f810897fbe3a8b4e5ec95ea77d8910f",
+      "size": 143844800,
       "bundle": {
-        "checksum": "0cea28a126c9adb8aa85aa2ba041f0b182624c40cc6f0c8d65d5940b9b8e8232",
-        "size": 139251195
+        "checksum": "11e1e14e0f9e41a840d2c1021d96572301f42ef557a11943ee9ca5e3dd873bdd",
+        "size": 143837714
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "b76015ad1663566187a721e5641f6190722c0d2f95bfc35ff42ef4781fae0fa3",
-      "size": 141095321
+      "checksum": "1034cd037c9f5450999888e09058e31418b9a4df141a937224b82b69d188f448",
+      "size": 144319159
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "e9f53728e093fb9bea7e9c75094b6cfd7e6a82ee3791efbbf22238d6695f6220",
-      "size": 144349900
+      "checksum": "016e97d633063573c7b8aea756769227eb4e08ec4c1da8bf77ddcd68f37d8c66",
+      "size": 147560369
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "03aecafd85b1f8668bb50bbb18ca5745e68b83c7ba38064dd2acce5d6e0afa5f",
-      "size": 135006887
+      "checksum": "101cd4f85122c625a797874cbab2cf1a0fcf08194f34dd1c3cb45540725a4c33",
+      "size": 138538754
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "d8af975627cf41dea803f68aa04890949cb622d197a5306566489f72ee757553",
-      "size": 137793372
+      "checksum": "3db05a0121b11839c3fb9b89ed4e47cdab2f579a6ffaab815503531ffd576a12",
+      "size": 141335673
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "afa8b6fb4a90f7ba95d3719db840abf2477f32dbfeb7c6a16bfc07a38fa147c0",
-      "size": 145424831
+      "checksum": "6fa833ad9dd75db9d2d85b4e4ebbf6ce56e3041293f8a6ca0b5879a1f6a83b2d",
+      "size": 149423535
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "46e49f9eb07aa817e24ffd378347fd1bd16dceec63cb79766a8ff1833d949f16",
-      "size": 141091150
+      "checksum": "9f13cc97c0248ef29855fb244ae6e0d4fac97222431859c44dddb294287e3b6c",
+      "size": 144992448
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.300",
       "0.3.301",
       "0.3.302",
       "0.3.303",
@@ -84,7 +83,8 @@
       "0.3.328",
       "0.3.329",
       "0.3.330",
-      "0.3.331"
+      "0.3.331",
+      "0.3.332"
     ],
     "harnessSchema": 1
   }
