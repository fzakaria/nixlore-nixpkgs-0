From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.319 -> 2.1.321
Date: Mon, 09 Nov 2026 20:00:04 +0000
Message-ID: <585666.patch.c6b34ee43fdd@nixpkgs.nixlore.dev>
In-Reply-To: <585666@nixpkgs.nixlore.dev>
References: <585666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585666/commits/c6b34ee43fdd23b2c4e22fb0bc000869cde98ffe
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
index cc24d577dc50..eba0334ed06e 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.319",
+  "version": "2.1.321",
   "manifestSignatureEnforcement": "flag",
-  "commit": "fbdd7e02e8530e4c2ade8cc67d30104e53d2c8f2",
-  "buildDate": "2026-11-05T19:39:56Z",
+  "commit": "76bc735070b3499364675700dea5f5a133152e2e",
+  "buildDate": "2026-11-09T17:03:57Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "82a59698bcec8a2074cb7bacbd130cf557c103523f1a450ad113ab8dd8778a8e",
-      "size": 111335285,
+      "checksum": "2bc9e7541b21ab5a96a77b007f55211c59b5013276f14632f89ce67bf0507e01",
+      "size": 111928716,
       "bundle": {
-        "checksum": "604ca06d6a5bb0b844644ec45230cb0f111e0add43070cb3b960254524b9c31a",
-        "size": 111334988
+        "checksum": "ddbdf2b334e13d8bcd8f7957cbeaa6ebaa5be64e4859e63f9e362bbfee23d4e8",
+        "size": 111941707
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "7e0ce461550d322fabb9f762f420b1599970cce2d54ca544862b98885a23a957",
-      "size": 118519141,
+      "checksum": "af28fbe38aae061afd6a3f9af10475b42d22fb2e09de479e7f981d36eb51a922",
+      "size": 119128550,
       "bundle": {
-        "checksum": "ef9da45c0f87263ebac1313e017afc02e6278167ca2d09fcea63884b733d9cde",
-        "size": 118520064
+        "checksum": "f6694539ba77354bb19bc9bf26dbebbb50ae1388dfc27b90e6ec795cad1b76cc",
+        "size": 119122698
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "fdd8a686cb0d4bba6f2a59d5f120de976b5d5ef976df029e48b802dd15381130",
-      "size": 122648933
+      "checksum": "2921f56ccb6f4a930cf1ccc9d53269ee1595b8b5da167780385aaddee06af0c4",
+      "size": 123265873
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "9977d90303740415af76bc808536b34620d0b30b7f08b0813603689875372ea0",
-      "size": 123849614
+      "checksum": "ded331c1fbf8bdd00518599ac80a888a1d1aff3c799f3a15934adb96662094ff",
+      "size": 124473095
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "208399806e35f559bb2418564a4486f66ec9eb6da012231b07cf567fb6d8bdc1",
-      "size": 116648141
+      "checksum": "6d80aee15ac60895bee01972daff89179aee3a41098e20700b65ff10720996a7",
+      "size": 117273356
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "37e7dd52ce5978369ba465a41491a2d410050fb4928fbc439170f07fa3f2e24a",
-      "size": 118052300
+      "checksum": "df08608308f8fee8ce525acdca6090cbcebb6b609ddb6ea49db3fe9ff89216fb",
+      "size": 118666429
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "74100ed046e9c26d9f71bcf7459291232fafcb5f5d3833c4e6216adba98f835b",
-      "size": 125727473
+      "checksum": "d0e23af87588ccfbc011e18adc0736999957df8d37618802e2e65a6364fb736d",
+      "size": 126378145
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "b762fea3d1aa6388812b8451103eb3efd52053b6201043b6063ae28aa518d8d2",
-      "size": 119791890
+      "checksum": "7689cf83002b2c434b68d94850e121281d1899dafb56b9f51b3d37652d59119c",
+      "size": 120408235
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.286",
       "0.3.287",
       "0.3.288",
       "0.3.289",
@@ -84,7 +83,8 @@
       "0.3.315",
       "0.3.316",
       "0.3.317",
-      "0.3.318"
+      "0.3.318",
+      "0.3.319"
     ],
     "harnessSchema": 1
   }
