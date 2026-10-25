From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustormy: 0.5.2 -> 0.5.3
Date: Sun, 25 Oct 2026 19:30:24 +0000
Message-ID: <578954.patch.b67eb63c30f2@nixpkgs.nixlore.dev>
In-Reply-To: <578954@nixpkgs.nixlore.dev>
References: <578954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578954/commits/b67eb63c30f218fff6ebe4a0113612be11a01bc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustormy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustormy/package.nix b/pkgs/by-name/ru/rustormy/package.nix
index 38938253d773..02c111ad59ce 100644
--- a/pkgs/by-name/ru/rustormy/package.nix
+++ b/pkgs/by-name/ru/rustormy/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustormy";
-  version = "0.5.2";
+  version = "0.5.3";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tairesh";
     repo = "rustormy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LC6hHxCG9TnXcRIxg2jAt6+r8Rm6Iu/TiX/neW5d4fk=";
+    hash = "sha256-03xvbtwZ3KqK36+N71wGTEsZl3Yyfl/JnLMCuBDu53w=";
   };
 
-  cargoHash = "sha256-cvL+OAiGidQEltM/cgjzjeEFbM7IZvhIG5Q3Nxybb1w=";
+  cargoHash = "sha256-wKv198Clvhk8BbnbfPoP/v5YOb4zAMtMNK/pFq1BelA=";
 
   checkFlags = [
     "--skip=tests::test_different_units"
