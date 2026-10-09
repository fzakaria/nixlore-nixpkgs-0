From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpantom-lsp: 0.10.0 -> 0.11.1
Date: Fri, 09 Oct 2026 06:29:20 +0000
Message-ID: <572023.patch.cb49d8bc167b@nixpkgs.nixlore.dev>
In-Reply-To: <572023@nixpkgs.nixlore.dev>
References: <572023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572023/commits/cb49d8bc167bbe2ff4b8b891a079948cb81c78af
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpantom-lsp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpantom-lsp/package.nix b/pkgs/by-name/ph/phpantom-lsp/package.nix
index 6e23b1b44151..ee2928dfcec7 100644
--- a/pkgs/by-name/ph/phpantom-lsp/package.nix
+++ b/pkgs/by-name/ph/phpantom-lsp/package.nix
@@ -16,7 +16,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "phpantom-lsp";
-  version = "0.10.0";
+  version = "0.11.1";
 
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "PHPantom-dev";
     repo = "phpantom_lsp";
     tag = finalAttrs.version;
-    hash = "sha256-P5adooUaNCidGTIh/PDKzwvtIXCQ0y8tUMbLUC4sk98=";
+    hash = "sha256-OTMe7T/TK9lpQGXPQA8VIfZ+SA6/7T/2WBdwym3A+0E=";
   };
 
   postPatch = ''
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       > stubs/jetbrains/phpstorm-stubs/.commit
   '';
 
-  cargoHash = "sha256-tZh1cn7Zu47FRVXozDjcoKW4MoxaaaxPmDX5OzlxnAs=";
+  cargoHash = "sha256-PH2Q38v2eX51jwHjGEObbaiJKZdv4qf/8eup0d97Iis=";
 
   checkFlags = [
     "--test"
