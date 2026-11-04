From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.317 -> 2.1.318
Date: Wed, 04 Nov 2026 06:39:24 +0000
Message-ID: <583021.patch.4525039929c3@nixpkgs.nixlore.dev>
In-Reply-To: <583021@nixpkgs.nixlore.dev>
References: <583021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583021/commits/4525039929c3e4097e1cea4c6938c804f3fdfffb
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 59 +++++++++++--------
 1 file changed, 34 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 68bfbf752254..e35bb3e6716c 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.317",
+  "version": "2.1.318",
   "manifestSignatureEnforcement": "flag",
-  "commit": "3d3e7cb16b5577dccaee9520c8dc1189d02d61b7",
-  "buildDate": "2026-11-02T22:41:52Z",
+  "commit": "ca1fa9dea62c1027756786c841c548788644560d",
+  "buildDate": "2026-11-03T19:23:40Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "f2e220b0994b475e86d96b44a649252d75e083e505a228f2ff0c0fc266481595",
-      "size": 107811821,
+      "checksum": "f49b990254804131f0be0f60260da9b4a55ec9fa73af0252816e423cb0e178dc",
+      "size": 110417800,
       "bundle": {
-        "checksum": "91184d3d9ba3abb060a7c46a1f6fbaa80af1c3e6f2e94539a90fa68790772661",
-        "size": 107815075
+        "checksum": "2d8d81d68faeee59165d30c2e266885f6a05ed17d9314e2ede6901d46fab64da",
+        "size": 110416855
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "800df9423d5d943779796e184ee30e7d3ca292bb6c2e9952c689e539cab85938",
-      "size": 114808717,
+      "checksum": "17e41df7c85b0915a0d062608866de966654a1ddb7c6881465ab99fea5a19599",
+      "size": 117597063,
       "bundle": {
-        "checksum": "534c07a0b5d959d30febba6e65888751bae349daea247355d3b76196bc3f85a3",
-        "size": 114804034
+        "checksum": "37553552f8e1495a18faec8e4b2984ea1111aec0519462ab3f8a29605c3b7963",
+        "size": 117575621
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "f6279f0c17270c20f47bdd71ef2d5408a53c4dba978c9e805aadac4232f3ea51",
-      "size": 118199636
+      "checksum": "579259965c17034f3172b0c31db3f6922cde92e5f183f14541d1615607461d21",
+      "size": 121788996
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "cd557f900744b6aa1a554f7fd3f64788680d93f396eb760590414db4c6d53ccb",
-      "size": 120473834
+      "checksum": "760aaca865c68a315e49d129614a5f5dc9cab99f7de75899257faed68f553f3b",
+      "size": 123000572
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "24cf2f4e90958aca3f3e044652a9199f019ad802fd326f191425bfe0079f9754",
-      "size": 113295642
+      "checksum": "52d0217d29a80b47063bbd52459f9820585aa28f350355c905c04e3fa7186b38",
+      "size": 115798310
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "fb79d8526c880824f39e44172de22f53a780521453a136ba2560e586813e922b",
-      "size": 114717791
+      "checksum": "b1d8be36a41d50a5369835b893f8fcab7aeee8067da152ef6eaa0b9b2383f74d",
+      "size": 117196041
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "a33aa5518497dda9dca73d465d77da3fb56de5373350ff734ec20e88464efa17",
-      "size": 122895826
+      "checksum": "c1b324353077ece04cc245b2eb037716dab4fc6174c6bd0721b7f4dcc5888c14",
+      "size": 124820462
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "de47e3460753c87942eab9a14ba3cd38b871403c6e79e420b8b7fa3ed5619a7f",
-      "size": 116385677
+      "checksum": "5e11b27469741a280a5c90a994aa7c67a8401b6200373adb440a04f5ec790492",
+      "size": 118881914
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.284",
       "0.3.285",
       "0.3.286",
       "0.3.287",
@@ -75,7 +74,17 @@
       "0.3.303",
       "0.3.304",
       "0.3.305",
-      "0.3.306"
+      "0.3.306",
+      "0.3.307",
+      "0.3.308",
+      "0.3.309",
+      "0.3.310",
+      "0.3.311",
+      "0.3.312",
+      "0.3.314",
+      "0.3.315",
+      "0.3.316",
+      "0.3.317"
     ],
     "harnessSchema": 1
   }
