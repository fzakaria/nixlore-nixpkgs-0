From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubico-piv-tool: 2.7.1 -> 2.7.2
Date: Sat, 02 Aug 2025 10:55:18 +0000
Message-ID: <430341.patch.29ed5881f6df@nixpkgs.nixlore.dev>
In-Reply-To: <430341@nixpkgs.nixlore.dev>
References: <430341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430341/commits/29ed5881f6df0311be33f98c9ef5ba0b1acb4c9b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Yubico/yubico-piv-tool/compare/yubico-piv-tool-2.7.1...yubico-piv-tool-2.7.2
Release: https://github.com/Yubico/yubico-piv-tool/releases/tag/yubico-piv-tool-2.7.2
---
 pkgs/by-name/yu/yubico-piv-tool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yu/yubico-piv-tool/package.nix b/pkgs/by-name/yu/yubico-piv-tool/package.nix
index 0f16312e0bb9..12bf09f8c8cc 100644
--- a/pkgs/by-name/yu/yubico-piv-tool/package.nix
+++ b/pkgs/by-name/yu/yubico-piv-tool/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yubico-piv-tool";
-  version = "2.7.1";
+  version = "2.7.2";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Yubico";
     repo = "yubico-piv-tool";
     tag = "yubico-piv-tool-${finalAttrs.version}";
-    hash = "sha256-ow9SS7YGCZzSxds3WKsHx9/Vxloy9RqvDjpIBJUBSb0=";
+    hash = "sha256-1VLSlwwubxCYqdU1ueD2FXEqS5xKtHk4bsJAXOHCDKY=";
   };
 
   postPatch = ''
