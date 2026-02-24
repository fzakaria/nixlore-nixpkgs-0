From: "xtqqczze" <45661989+xtqqczze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-shear: update description
Date: Tue, 24 Feb 2026 17:57:02 +0000
Message-ID: <493737.patch.6f3b147fa014@nixpkgs.nixlore.dev>
In-Reply-To: <493737@nixpkgs.nixlore.dev>
References: <493737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493737/commits/6f3b147fa014540c2681d0efed7ba714661b62d7
X-GitHub-Login: xtqqczze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Boshen/cargo-shear/blob/7ea665b0f24b915d000a533b6d5573f04ecd9466/Cargo.toml#L5
---
 pkgs/by-name/ca/cargo-shear/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-shear/package.nix b/pkgs/by-name/ca/cargo-shear/package.nix
index 3b5ac115fac6..4b7e7daf2093 100644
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
