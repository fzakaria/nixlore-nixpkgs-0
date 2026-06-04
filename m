From: "Rignchen" <rinchendemort@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] worm-hole: 4.1.1 -> 4.2.0
Date: Thu, 04 Jun 2026 23:59:08 +0000
Message-ID: <528166.patch.ae5cbb57df0c@nixpkgs.nixlore.dev>
In-Reply-To: <528166@nixpkgs.nixlore.dev>
References: <528166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528166/commits/ae5cbb57df0cf35233bfdb4024bb82e7679d12bc
X-GitHub-Login: Rignchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note: https://gitlab.com/Rignchen/worm_hole/-/releases/4.2.0
---
 pkgs/by-name/wo/worm-hole/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worm-hole/package.nix b/pkgs/by-name/wo/worm-hole/package.nix
index 5b0dccf786fd..ca431a80f12d 100644
--- a/pkgs/by-name/wo/worm-hole/package.nix
+++ b/pkgs/by-name/wo/worm-hole/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worm-hole";
-  version = "4.1.1";
+  version = "4.2.0";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Rignchen";
     repo = "worm_hole";
     tag = finalAttrs.version;
-    hash = "sha256-f8+PYPWzVMtBovgComgpKaibQhbxhmQjK6RKFpWU0CA=";
+    hash = "sha256-PcyvmpiagjLSJgAr1NPI5WJu/00sq8QpP+xwCHisRTU=";
   };
 
-  cargoHash = "sha256-fCREYEFLkotyzaMv/ki/0Ht/TS1aXryaE5fapC3F5qs=";
+  cargoHash = "sha256-SJyDFdxVS9UivE/jhxD98wfQjMjWjnTDG62M1+iZr9A=";
 
   meta = {
     description = "CLI tool to easily jump between directories";
