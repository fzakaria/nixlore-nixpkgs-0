From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.316 -> 2.1.317
Date: Tue, 03 Nov 2026 06:44:25 +0000
Message-ID: <582561.patch.6c0a7de452b7@nixpkgs.nixlore.dev>
In-Reply-To: <582561@nixpkgs.nixlore.dev>
References: <582561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582561/commits/6c0a7de452b77e6fa3c4dd5b44d95d977ce04309
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 47 +++++++++----------
 1 file changed, 23 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 7321e520975b..68bfbf752254 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.316",
+  "version": "2.1.317",
   "manifestSignatureEnforcement": "flag",
-  "commit": "cd7ceb459c6864567b16a11f60101b24421475c1",
-  "buildDate": "2026-10-30T23:49:32Z",
+  "commit": "3d3e7cb16b5577dccaee9520c8dc1189d02d61b7",
+  "buildDate": "2026-11-02T22:41:52Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "e43d57df0ce383e084b22f1d4fb7be6e0bdb1d40b4ceb042f3cfba96d5ec468f",
-      "size": 106990783,
+      "checksum": "f2e220b0994b475e86d96b44a649252d75e083e505a228f2ff0c0fc266481595",
+      "size": 107811821,
       "bundle": {
-        "checksum": "a7a1259e670213d54908d0a86e933e22d6f183b4a97b8535247e9eaac0e588ea",
-        "size": 106996138
+        "checksum": "91184d3d9ba3abb060a7c46a1f6fbaa80af1c3e6f2e94539a90fa68790772661",
+        "size": 107815075
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "df7365b5c8019682aa8cf5e66b5547e9fa4980bc74ed64dbac4c1eb45ef228e5",
-      "size": 113964923,
+      "checksum": "800df9423d5d943779796e184ee30e7d3ca292bb6c2e9952c689e539cab85938",
+      "size": 114808717,
       "bundle": {
-        "checksum": "e0adb0f83a30c29ec48bd3840c6de9810714892f40bd3fd5d499e014fa4bb309",
-        "size": 113970215
+        "checksum": "534c07a0b5d959d30febba6e65888751bae349daea247355d3b76196bc3f85a3",
+        "size": 114804034
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "d4ed34a7ecd889497fccc0951c869867b2369196804e3d83b8e486d424b973e1",
-      "size": 117001734
+      "checksum": "f6279f0c17270c20f47bdd71ef2d5408a53c4dba978c9e805aadac4232f3ea51",
+      "size": 118199636
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "4108764100675c0773d98011d5091f427f30eebfc567aa9f1b5f4d9a54630a10",
-      "size": 118793137
+      "checksum": "cd557f900744b6aa1a554f7fd3f64788680d93f396eb760590414db4c6d53ccb",
+      "size": 120473834
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "de9af064a067f4c2944c65751f76b671c1228465c271a8e1773ac65598ca04cc",
-      "size": 112468657
+      "checksum": "24cf2f4e90958aca3f3e044652a9199f019ad802fd326f191425bfe0079f9754",
+      "size": 113295642
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "113294cd5db89a1a8b94406622cbe2b663a7c922a43b2e0d44bfd7d93d931438",
-      "size": 113886207
+      "checksum": "fb79d8526c880824f39e44172de22f53a780521453a136ba2560e586813e922b",
+      "size": 114717791
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "26af66d4fa70e980047d54c85140579de0271d79a9257ac467f90a0ecdca528d",
-      "size": 122064664
+      "checksum": "a33aa5518497dda9dca73d465d77da3fb56de5373350ff734ec20e88464efa17",
+      "size": 122895826
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "fc420bf59ecf1f27bdf8aff5d06dc6ed01187f6ada3f71411ce45ce392f210fb",
-      "size": 115553923
+      "checksum": "de47e3460753c87942eab9a14ba3cd38b871403c6e79e420b8b7fa3ed5619a7f",
+      "size": 116385677
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.283",
       "0.3.284",
       "0.3.285",
       "0.3.286",
