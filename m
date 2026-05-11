From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swgp-go: 1.9.0 -> 1.10.0
Date: Mon, 11 May 2026 19:11:59 +0000
Message-ID: <519120.patch.58169a6b28e2@nixpkgs.nixlore.dev>
In-Reply-To: <519120@nixpkgs.nixlore.dev>
References: <519120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519120/commits/58169a6b28e2abdd0dbea82a54772bdbc061c8d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swgp-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swgp-go/package.nix b/pkgs/by-name/sw/swgp-go/package.nix
index b97c233a0015..a8c6f2c1ea58 100644
--- a/pkgs/by-name/sw/swgp-go/package.nix
+++ b/pkgs/by-name/sw/swgp-go/package.nix
@@ -8,16 +8,16 @@
 
 buildGo126Module (finalAttrs: {
   pname = "swgp-go";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "database64128";
     repo = "swgp-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GnWcpAXViyO0T9u/AwVPr0SxvohuX+60C8j2kZbyKD0=";
+    hash = "sha256-H4fWOh1L99/uhME81uc5DwWBO2r3Ddo+MLxMy/sWZGM=";
   };
 
-  vendorHash = "sha256-qiFFXL2nFZhsUsAZ98FRS2kF4ROaQUat5Skceh1DWaQ=";
+  vendorHash = "sha256-r6h3s84n6sbsyNwF5dX9c/vl9p355SYPNg1pEVu8adU=";
 
   ldflags = [
     "-s"
