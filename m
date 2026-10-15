From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: 1.26.0 -> 1.27.1
Date: Thu, 15 Oct 2026 04:57:03 +0000
Message-ID: <574251.patch.23d62770aada@nixpkgs.nixlore.dev>
In-Reply-To: <574251@nixpkgs.nixlore.dev>
References: <574251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574251/commits/23d62770aada4383acce50e83b4b07ebf226d1c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index e491a2eb7674..ab0b014a3498 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "1.26.0";
+  version = "1.27.1";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mOfx8FlsjtW90NstauqQEkJ1i+oTOADJ4Ns+8wfsbuI=";
+    hash = "sha256-r3F5IsE0t7vnwnANxWFhNxrP1BAV6oyCDZhsH3jgiCg=";
   };
 
-  cargoHash = "sha256-Owv80DIRsW4L0rvsy+Qv8PI4SBlk245LUYTLOugixYM=";
+  cargoHash = "sha256-8J1wkf3CARi5Jxh1DupSezHLMczwqkFRvZSyCIQsKBA=";
 
   checkType = "debug";
   dontUseCargoParallelTests = true;
