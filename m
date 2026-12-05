From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vale: 3.28.1 -> 3.30.0
Date: Sat, 05 Dec 2026 23:32:38 +0000
Message-ID: <598134.patch.0b729a53aa8f@nixpkgs.nixlore.dev>
In-Reply-To: <598134@nixpkgs.nixlore.dev>
References: <598134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598134/commits/0b729a53aa8f8360a67763a199a042be703ad3ed
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vale-cli/vale/compare/v3.28.1...v3.30.0

Changelog: https://github.com/vale-cli/vale/releases/tag/v3.30.0
---
 pkgs/by-name/va/vale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vale/package.nix b/pkgs/by-name/va/vale/package.nix
index fea9a2e5edf7..8de2500804f1 100644
--- a/pkgs/by-name/va/vale/package.nix
+++ b/pkgs/by-name/va/vale/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "vale";
-  version = "3.28.1";
+  version = "3.30.0";
 
   subPackages = [ "cmd/vale" ];
 
@@ -18,13 +18,13 @@ buildGoModule (finalAttrs: {
     owner = "vale-cli";
     repo = "vale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CpnGwDR60YQTwzRicQl9ZYwjR6vfbpShkPYr5bFbgSU=";
+    hash = "sha256-8thzD6i0ZN78ZxKOVildLmHIpGhG+Mt+a68BLYEvK9o=";
   };
 
   # go mod vendor prunes go-tree-sitter/php/tree_sitter/ because it is
   # headers-only. see https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-0saUjaPuUzMBBLbo4p4McH5YFYq5vvjuuCZRT0lvvMU=";
+  vendorHash = "sha256-POGX/mjQX6V978w8ZY6l2GfEoJHGXwa/e0kCPtDQKXk=";
 
   ldflags = [
     "-s"
