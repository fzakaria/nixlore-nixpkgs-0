From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lark-cli: 1.0.88 -> 1.0.98
Date: Thu, 22 Oct 2026 10:58:32 +0000
Message-ID: <577280.patch.ba9827b0e37f@nixpkgs.nixlore.dev>
In-Reply-To: <577280@nixpkgs.nixlore.dev>
References: <577280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577280/commits/ba9827b0e37f985654acd8de852c4a9312c11a9c
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lark-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index 8c502b3f07ce..49281fddf058 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -13,7 +13,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lark-cli";
-  version = "1.0.88";
+  version = "1.0.98";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "larksuite";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MRaFOq+0+ieNPG23ncYot/kp5hyWER7bX95I+trLHbw=";
+    hash = "sha256-EjahQyEig/3ATH/DqbSsATq5wylYUxYdOHV2GsNdMcI=";
   };
 
-  vendorHash = "sha256-WClES7ilNmQ0018Qf13tNHouE/SIwh99MaewZ7VGQ2E=";
+  vendorHash = "sha256-5ecTHuvSeSUVVC3hI/nzZsRFjl7ppgTY3NHuHB4pojA=";
 
   subPackages = [ "." ];
 
@@ -52,7 +52,7 @@ buildGoModule (finalAttrs: {
   metaDataRelease = fetchurl {
     name = "lark-cli-${finalAttrs.version}-linux-amd64.tar.gz";
     url = "https://github.com/larksuite/cli/releases/download/v${finalAttrs.version}/lark-cli-${finalAttrs.version}-linux-amd64.tar.gz";
-    hash = "sha256-SX3iCTms3SquTImP6noMpx1aRZ7VQyAudiqLyzIo7/4=";
+    hash = "sha256-ShLct6CqslmG2LzQRstFsIJ4UxqarDoStTzz2Uc4/oA=";
   };
 
   metaData =
