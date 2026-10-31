From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: 2.1.314 -> 2.1.316
Date: Sat, 31 Oct 2026 08:42:42 +0000
Message-ID: <581308.patch.28d9d63ae8ff@nixpkgs.nixlore.dev>
In-Reply-To: <581308@nixpkgs.nixlore.dev>
References: <581308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581308/commits/28d9d63ae8ff23cd53846b778a08695a86ec63aa
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 48 +++++++++----------
 1 file changed, 23 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 94433db49352..7321e520975b 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,62 +1,60 @@
 {
-  "version": "2.1.314",
+  "version": "2.1.316",
   "manifestSignatureEnforcement": "flag",
-  "commit": "5c99a5b6399766569a32979c715862fdb61c7efa",
-  "buildDate": "2026-10-29T23:01:46Z",
+  "commit": "cd7ceb459c6864567b16a11f60101b24421475c1",
+  "buildDate": "2026-10-30T23:49:32Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "a23ee5ca645a7e342f0960464c948baeb7c4218894ba25836da12c289ada56ca",
-      "size": 94571356,
+      "checksum": "e43d57df0ce383e084b22f1d4fb7be6e0bdb1d40b4ceb042f3cfba96d5ec468f",
+      "size": 106990783,
       "bundle": {
-        "checksum": "77aa04c73e1117a20a7d92ed72d911a189bd133b413f0bbc15d328d514310efe",
-        "size": 94578963
+        "checksum": "a7a1259e670213d54908d0a86e933e22d6f183b4a97b8535247e9eaac0e588ea",
+        "size": 106996138
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "1ceb09cb91340b3b4de212c97b093ce39c9b05b92592402b7a6f180e968170ab",
-      "size": 100220791,
+      "checksum": "df7365b5c8019682aa8cf5e66b5547e9fa4980bc74ed64dbac4c1eb45ef228e5",
+      "size": 113964923,
       "bundle": {
-        "checksum": "9ae05b0e79420e92d9358cae8487706e0c72ef26ca98113724a80c5f5f12f771",
-        "size": 100216724
+        "checksum": "e0adb0f83a30c29ec48bd3840c6de9810714892f40bd3fd5d499e014fa4bb309",
+        "size": 113970215
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "5ad42d08f44e02d56922ca82d88db6388e93564a8fc03fef02e4279b23204214",
-      "size": 105147380
+      "checksum": "d4ed34a7ecd889497fccc0951c869867b2369196804e3d83b8e486d424b973e1",
+      "size": 117001734
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "e8c6f963a5417a93eb19a8db70f4609c039d827426120971d2eff34e90c704b3",
-      "size": 107353846
+      "checksum": "4108764100675c0773d98011d5091f427f30eebfc567aa9f1b5f4d9a54630a10",
+      "size": 118793137
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "12dd7ef6e7e07bfe38f70d298931f85dfa1d763cca7389eb13b13f190bfa0ec3",
-      "size": 102121171
+      "checksum": "de9af064a067f4c2944c65751f76b671c1228465c271a8e1773ac65598ca04cc",
+      "size": 112468657
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "14238b2f775d6ae2f85ed6e958c603984fbb23119d670bec2963c48c6c779404",
-      "size": 103217626
+      "checksum": "113294cd5db89a1a8b94406622cbe2b663a7c922a43b2e0d44bfd7d93d931438",
+      "size": 113886207
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "dd9a764520cc9336dcd1580504b23de08f218a2a994dc04b39e9a38d922c81af",
-      "size": 108263820
+      "checksum": "26af66d4fa70e980047d54c85140579de0271d79a9257ac467f90a0ecdca528d",
+      "size": 122064664
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "6ccba3912b025a5e7a848549785b1ef44885150faa599261bfb9217bb55bd203",
-      "size": 103400908
+      "checksum": "fc420bf59ecf1f27bdf8aff5d06dc6ed01187f6ada3f71411ce45ce392f210fb",
+      "size": 115553923
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.281",
-      "0.3.282",
       "0.3.283",
       "0.3.284",
       "0.3.285",
