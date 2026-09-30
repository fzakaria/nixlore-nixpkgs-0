From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liteparse: 2.14.6 -> 2.15.0
Date: Wed, 30 Sep 2026 15:57:39 +0000
Message-ID: <568719.patch.093b91703845@nixpkgs.nixlore.dev>
In-Reply-To: <568719@nixpkgs.nixlore.dev>
References: <568719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568719/commits/093b917038456c80877ea5c3e35dddb69ac3e329
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liteparse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
index 498ea53d0bd4..a6d09b803839 100644
--- a/pkgs/by-name/li/liteparse/package.nix
+++ b/pkgs/by-name/li/liteparse/package.nix
@@ -64,14 +64,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "liteparse";
-  version = "2.14.6";
+  version = "2.15.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "liteparse";
     tag = "crates-v${finalAttrs.version}";
-    hash = "sha256-sEZYU41C3AzVJBtDlJFhtU+L1zhx25y1UAF3e5b4kXg=";
+    hash = "sha256-9TWMqE6DtRet9VzfURbsacgxmsMsKolYcb6NyS5sLF4=";
   };
 
   postPatch = ''
@@ -106,7 +106,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tesseract
   ];
 
-  cargoHash = "sha256-LUiE4bAEhsP98LuCp7qhJS+ybg5qSQVdIfF6lDruO+U=";
+  cargoHash = "sha256-mQ8OaYM36B5HpWCCJsO8CqeOO+pJyMMf0DlJl7EdlOw=";
   cargoBuildFlags = [
     "--package"
     "liteparse"
