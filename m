From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: 2.1.252 -> 2.1.257
Date: Tue, 01 Sep 2026 19:44:43 +0000
Message-ID: <558900.patch.b4a4376b2b00@nixpkgs.nixlore.dev>
In-Reply-To: <558900@nixpkgs.nixlore.dev>
References: <558900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558900/commits/b4a4376b2b00964d911cbc16245fb893ed6da26a
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../anthropic.claude-code/default.nix         |  8 ++--
 pkgs/by-name/cl/claude-code/manifest.zst.json | 47 ++++++++++---------
 2 files changed, 28 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index d19d105cf673..e21a64d36fd9 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-o0xEdLOZ9TFQj5BMYP/D2nsuXleOijQvzitKXa5wTro=";
+          hash = "sha256-o0O82OWidTBn67wJceUIMofi6/xdg7e+WNsCoEz+fY8=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-OAZY22k98mhSrnp7b6XV3WuelJXZPrus+n/tO3nwaJU=";
+          hash = "sha256-oJ+CFTVqIGgLhFl286ghOUSgSYAlLsDKhyfn9hoO550=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-xTMwL5WS6i5CIp3T22UdEpve+6kwTFIPfLCnL8bLDDM=";
+          hash = "sha256-hhF4qJDmuTyWeb3suop7p8sRUU6pGIM2qwHB/O/OFyM=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.252";
+      version = "2.1.257";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index fea245fb7512..2e7cd78ad3ab 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,55 +1,56 @@
 {
-  "version": "2.1.252",
-  "commit": "c0778c45886d8f1ed8bd5e7c972b8507d299a548",
-  "buildDate": "2026-08-31T16:12:23Z",
+  "version": "2.1.257",
+  "manifestSignatureEnforcement": "flag",
+  "commit": "2c673eef7f8749077ab2f06e2f2a4139db3ba640",
+  "buildDate": "2026-09-01T05:40:10Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "53476b25cd9916c2f160d8ac6f48161b86b3308fa665a114337f6ee5578276ae",
-      "size": 64300730,
+      "checksum": "cdae82ddc99d35681add074a9bffcc42d05d6a9a03493fa369abd43adbf35e34",
+      "size": 65806396,
       "bundle": {
-        "checksum": "303daadb7cf34455c8bc8af252b9f5004fc5ea01bb64ae1482f24045af079e51",
-        "size": 64299363
+        "checksum": "2d97e870980bcdb05b12430dec1bd67a5ccfd275c02bd5323547c0d7ec6845bf",
+        "size": 65811453
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "395526e6fe4c1b97fa08dff9a7013675262f6fe00733f625bbe71c18b68c7b6f",
-      "size": 68321275,
+      "checksum": "20a4b40ce2a8bf6b9e6def4bf3c43b3c50a146dfdff85bc1458d2875124497c3",
+      "size": 69875512,
       "bundle": {
-        "checksum": "a492c91914d04f8da66b5eb7f74e070d6a23f7cd101294016d849d9d40ab1d82",
-        "size": 68323136
+        "checksum": "1c5296418fc62476469629724a1a35a1e12cb1a4bfd1f55f13c8256a7fbd3d3a",
+        "size": 69876719
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "e552998b7324dd382ad5634d28071de6de1e51ffa8e6a6b92c7001d37806e84d",
-      "size": 73736040
+      "checksum": "06742f7f94a17386acb2769f84524a3d34c5cc12cf12553b37f526ccee4fcf3e",
+      "size": 75033302
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "7b57ceaca9f1c7f79f5b197ea06d555f0d6cc09b1b30fb2d9d9f2c1232ef5cbc",
-      "size": 74368021
+      "checksum": "f1b05baa487f7e102d8e31b6b0c04ecfdf767c5511377003bf4c0f98fc4dbdd5",
+      "size": 75667664
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "c366c4eb4ce682167345a7b0f7f4d53361b4a09a81c188b99362a01fff874a06",
-      "size": 72215510
+      "checksum": "867ddb99ec4bcd5a76bcb91e2b86e87f7f911bea6b14ca0c82f72a91bc56b983",
+      "size": 73516368
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "122b2ae818d6a93c77b8452c7e7331fdcea58b8551b7219308a8f8764d2b81ab",
-      "size": 72880945
+      "checksum": "9696e6b79d67f9fc9d7c440ff0f054204f5c7ecf3c7b96e8ab8bbcbadabae34d",
+      "size": 74185146
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "23b4a70b5c3261e8f8d52274846b8cf48d839b9ef9457490b9dd795f333e1fc0",
-      "size": 76787430
+      "checksum": "7f39419bdb85dfc07bcd22c601efee1fc3841e5b3c3d9b35898914227b319072",
+      "size": 78070415
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "069a0eef1fda76371dbe149c05138f41f59aa25d65888e40c8af127d5f3ae887",
-      "size": 73564585
+      "checksum": "a2be876461a2e320067fb014ed870089363a70d17e2e6508ca972e6377ebbb95",
+      "size": 74811809
     }
   },
   "sdkCompat": {
