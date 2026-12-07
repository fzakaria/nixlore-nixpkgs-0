From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.336 -> 2.1.337
Date: Mon, 07 Dec 2026 06:46:04 +0000
Message-ID: <598634.patch.aeb2ec2f2fac@nixpkgs.nixlore.dev>
In-Reply-To: <598634@nixpkgs.nixlore.dev>
References: <598634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598634/commits/aeb2ec2f2facd678408c03854569b753d01d59b0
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
index faf33fe5c6f7..caa23ab5986b 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.336",
+  "version": "2.1.337",
   "manifestSignatureEnforcement": "flag",
-  "commit": "ad4c1fe6f953ed0356b642591e054354ae63a035",
-  "buildDate": "2026-12-03T16:59:22Z",
+  "commit": "880a43ce831a9c306f0191847d8afc895dd017e8",
+  "buildDate": "2026-12-04T05:08:27Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "29ccd88501db103f95eaee154d4b59f91d81fbf6a3f37dc4bca7f8f61b9abab9",
-      "size": 139148466,
+      "checksum": "84368621dcb97a94a811160bd2b00dbe890f14e96251c51d115d9a15e3655eea",
+      "size": 139368897,
       "bundle": {
-        "checksum": "05ae61be7cd06e43e6f0d7b13e5aff8b0c7f9b6c48075f85b2aa9a31db1f9d28",
-        "size": 139167431
+        "checksum": "f5064fa63cce3c1c8672d1043f0581b1f655cf3b6e4b90898ebd01ac8c9a5984",
+        "size": 139372412
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "eade11ef9df0d61ea0e4d4b342b6a3b5ec5ea3c9a04435829cbf4a56ed4d9067",
-      "size": 146851023,
+      "checksum": "73cb73726ce7c0ab53b969a0c143dd26224ecbe859f08493edab13acc7d2358a",
+      "size": 147105616,
       "bundle": {
-        "checksum": "9bc9b50c9bb87cb7971b4660738d54201bec11398d42548228d06e2e0b661fbf",
-        "size": 146852741
+        "checksum": "56ff900bf913a3edb2ae331edd40f2c4371529513768aa803eb614ec5c9e7d05",
+        "size": 147100681
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "2e144d2cc0ed7517747fa28c4f137f0696440ed60b4d46717bc8434b57222d59",
-      "size": 147526216
+      "checksum": "7f5746dff209ed41aa3fdd20c65b1f33b85e77e3748f393d681e846583001523",
+      "size": 147719810
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "7acff5087d2b643ad150053fad712be85caa30a09b6f140664a150bdf97e2909",
-      "size": 150738226
+      "checksum": "ed9c665a03a0c26f0fb42e8b7a1d50772ed0f38bebcbecaf15960b54e5f5c3ca",
+      "size": 150951829
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "e148e7647ff5dfae778d026e85402f3b8ec2b2e67832ad2b303d781518729f5c",
-      "size": 141315974
+      "checksum": "a93bcdc4b275d574e85e8231e40563dc2126051b5270586c457a6b0cd36ce3a9",
+      "size": 141541527
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "f6485daf4df421ef8139a2e5626c15b49de2cbd2a342c39b905ac557e643ff2e",
-      "size": 144135381
+      "checksum": "2499d9d6c86d64d96bc9306c562981d5c6b597f7685262b92b9b092adb63c63d",
+      "size": 144348366
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "d582eebd5769161604befc1dbcce55e4e5d600f9d70659895c16919d9186f599",
-      "size": 132973377
+      "checksum": "898e4a1935aea454a0c3f14cdf70b359403f554cdd2e3dad66d6a0aa712de375",
+      "size": 133164633
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "2a791539b12632b43d1755ab359317dbcb26ce801427c91a880c7a06ab20167e",
-      "size": 148186140
+      "checksum": "3e6610f872eb5c4039a3b391150903496edfbc3df8cea5bcf4a837decbd14e4d",
+      "size": 148401051
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.304",
       "0.3.305",
       "0.3.306",
       "0.3.307",
@@ -84,7 +83,8 @@
       "0.3.332",
       "0.3.333",
       "0.3.334",
-      "0.3.335"
+      "0.3.335",
+      "0.3.336"
     ],
     "harnessSchema": 1
   }
