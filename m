From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dux-shell: 2.0.0 -> 2.1.0
Date: Wed, 04 Nov 2026 08:24:57 +0000
Message-ID: <583093.patch.13510077ec86@nixpkgs.nixlore.dev>
In-Reply-To: <583093@nixpkgs.nixlore.dev>
References: <583093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583093/commits/13510077ec86866166a1d7752a479e87224293f5
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-shell/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/du/dux-shell/package.nix b/pkgs/by-name/du/dux-shell/package.nix
index 1e4db45d69b6..2e3f2c1dbd04 100644
--- a/pkgs/by-name/du/dux-shell/package.nix
+++ b/pkgs/by-name/du/dux-shell/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo127Module,
+  buildGoLatestModule,
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
@@ -13,7 +13,7 @@
   qt6,
 }:
 
-buildGo127Module (
+buildGoLatestModule (
   finalAttrs:
   let
     qmlPkgs = with kdePackages; [
@@ -29,7 +29,7 @@ buildGo127Module (
   in
   {
     pname = "dux-shell";
-    version = "2.0.0";
+    version = "2.1.0";
 
     __structuredAttrs = true;
 
@@ -38,12 +38,12 @@ buildGo127Module (
       repo = "dux-shell";
       tag = "v${finalAttrs.version}";
       fetchSubmodules = true;
-      hash = "sha256-TLb0rbQlxBJOFTVzp7PMEZiKytWn4UnJE2Gfpa+wrbk=";
+      hash = "sha256-Qp3Md/8UWjzUdC78IbgwKABY+1F2sOGmzWwavWEVS3o=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/core";
 
-    vendorHash = "sha256-fN7v7DuWaqhtD28cTr0FZUIyW7nUqhQoVuatsL2fuo4=";
+    vendorHash = "sha256-TZVq/BHFu6brw8MMdGDZWUiZUxtjNjKRKxR8SSV7W50=";
 
     tags = [ "withshell" ];
 
