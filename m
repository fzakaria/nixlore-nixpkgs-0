From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordcraft: 0.18.0 -> 0.18.1
Date: Thu, 12 Nov 2026 09:58:28 +0000
Message-ID: <587102.patch.1caf4466ccba@nixpkgs.nixlore.dev>
In-Reply-To: <587102@nixpkgs.nixlore.dev>
References: <587102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587102/commits/1caf4466ccba7191ac39036aa83bfa027c033015
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/storytold/wordcraft/compare/v0.18.0...v0.18.1

Changelog: https://github.com/storytold/wordcraft/releases/tag/v0.18.1
---
 pkgs/by-name/wo/wordcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
index 75d7224a7798..50b9c3c4012a 100644
--- a/pkgs/by-name/wo/wordcraft/package.nix
+++ b/pkgs/by-name/wo/wordcraft/package.nix
@@ -39,7 +39,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wordcraft";
-  version = "0.18.0";
+  version = "0.18.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "wordcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yv+G72Ye/EU36/fQQ8yx5XKrl5yIjAKl3WZAqtIrrpI=";
+    hash = "sha256-n8BQIiX6C3D8pd8pil/reM/ffSW+cPEsI/OuQSUrYus=";
   };
 
-  cargoHash = "sha256-L2ebd0JD+2QsQlCeVdzBSlklT4eNO8rbYUVIkHTI6HQ=";
+  cargoHash = "sha256-gsiSbjdpjKKtWfYr2xcyLiGWamy7qGGSKOraRvnaVAM=";
 
   postPatch = ''
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
