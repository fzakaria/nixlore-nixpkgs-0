From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.292 -> 2.1.293
Date: Wed, 07 Oct 2026 19:57:20 +0000
Message-ID: <571475.patch.7c715678b772@nixpkgs.nixlore.dev>
In-Reply-To: <571475@nixpkgs.nixlore.dev>
References: <571475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571475/commits/7c715678b77228e4f1aec55d3365ca199e667a62
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 49 +++++++++----------
 1 file changed, 24 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index bb59df14715c..4936e444f544 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,62 +1,61 @@
 {
-  "version": "2.1.292",
+  "version": "2.1.293",
   "manifestSignatureEnforcement": "flag",
-  "commit": "37832d0b7cad7b40bac7c82dff58629313913edf",
-  "modsCommit": "8e60c4cac989c0e0cc6d2c49407a5c67f5a4a8e6",
-  "buildDate": "2026-10-06T05:44:47Z",
+  "commit": "3abc54a9d60b4d12c627afad22d6e5f58a6199d2",
+  "modsCommit": "765f236fe1bfcc678e0ec59af9170fb7d6771a3a",
+  "buildDate": "2026-10-07T06:57:50Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "dfabaa49a309abe3229719ecfaf41d557c831168b2b642cf2c24e7ab0fc40291",
-      "size": 78320219,
+      "checksum": "28388647d76919972795439c4ac43654985a36b9bd18a8a541a9e7c78286ffec",
+      "size": 78779601,
       "bundle": {
-        "checksum": "29f45ff68babc471f404a9dbcd4ac9e380d8cdc0f0abdb4372227f0c7ee969b1",
-        "size": 78334565
+        "checksum": "8433d0d9cd0dc718601daba8da8c58f3eb08976d865458c47746dadffc4bfbc3",
+        "size": 78796164
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "e05d438fc6fd2b2a955f4aa5520dae8dda26b148fa56fd12b3ce8d0cadf1a4ce",
-      "size": 82549522,
+      "checksum": "969a39b6b64c8e2d91ca4751e5f96439c3960e6029c5af4c0bac5e546b0a180d",
+      "size": 82996143,
       "bundle": {
-        "checksum": "ded81c8b0a9cd7278993a4c8549798017bd1ccdf33e4f9e87ecd1eb4eda4e966",
-        "size": 82552065
+        "checksum": "d96fccce310b4c47363a4305afa7944bd942c9d09d94933fcd1f692140c5e614",
+        "size": 83003941
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "e5e4c92326001ce91eeed9cdf165faec2932459d6863a9e087e2649536a9220b",
-      "size": 87405964
+      "checksum": "031f4c6c3489065ffc4942e06b920b6fa52fb03830bb375fae6919c11537d725",
+      "size": 87847361
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "28509427a53a5c15bd94d022d39013cc4b867a8e6305497f48162dcf91576326",
-      "size": 88133859
+      "checksum": "25786da347c30641dc6c50733d090d77cb540f105a61af7e9895b56e39fe16a5",
+      "size": 88583323
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "d23939bd282dc1179756023edac02080b91e36c28d7ebd9b4ed360e8bd97fd12",
-      "size": 85801900
+      "checksum": "befc1849bdc2b0516646c3761340bcbe24fb2f06675c0a2e7dc8e84bef6fb823",
+      "size": 86247982
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "3d5c168338a902acb2fd717fe1a15af658df0da389e1e1aa0273358702fd6ce4",
-      "size": 86587113
+      "checksum": "3ebe36274ca5b43dcf55102774998ebad2f4f36e976a0e18639d995d77964796",
+      "size": 87007611
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "79f8686565d0b5abf02e19f0ae07d7de2a5ba2ed6837bc0711a7938dab8565b9",
-      "size": 90444996
+      "checksum": "83cb0bd7fed48fa6c672a3e6e8a0a752e64bd93cf8d3076fee81bab4f89fb7c8",
+      "size": 90886108
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "e2bfc2a02b4ddac855fe62598be44d50384d71cecbea53f71df62fabccc1b14a",
-      "size": 86774574
+      "checksum": "d4dd9a840bc8a839a57674fac621969a8a91ba05814070d119e114cd1a00b092",
+      "size": 87214350
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.251",
       "0.3.252",
       "0.3.257",
       "0.3.258",
