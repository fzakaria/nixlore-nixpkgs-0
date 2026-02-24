From: "xtqqczze" <45661989+xtqqczze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-shear: update description
Date: Tue, 24 Feb 2026 21:22:49 +0000
Message-ID: <493792.patch.61dd6f844da9@nixpkgs.nixlore.dev>
In-Reply-To: <493792@nixpkgs.nixlore.dev>
References: <493792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493792/commits/61dd6f844da9530bc3e4dcbb944be4bd889edded
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Boshen/cargo-shear/blob/7ea665b0f24b915d000a533b6d5573f04ecd9466/Cargo.toml#L5
(cherry picked from commit 6f3b147fa014540c2681d0efed7ba714661b62d7)
---
 pkgs/by-name/ca/cargo-shear/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-shear/package.nix b/pkgs/by-name/ca/cargo-shear/package.nix
index 613b3dce7aea..3295eb352490 100644
--- a/pkgs/by-name/ca/cargo-shear/package.nix
+++ b/pkgs/by-name/ca/cargo-shear/package.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
-    description = "Detect and remove unused dependencies from Cargo.toml";
+    description = "Detect and fix unused/misplaced dependencies from Cargo.toml";
     mainProgram = "cargo-shear";
     homepage = "https://github.com/Boshen/cargo-shear";
     changelog = "https://github.com/Boshen/cargo-shear/blob/v${finalAttrs.version}/CHANGELOG.md";
