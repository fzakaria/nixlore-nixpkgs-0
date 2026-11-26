From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-binstall: 1.27.0 -> 1.28.0
Date: Thu, 26 Nov 2026 03:14:07 +0000
Message-ID: <593413.patch.2051b5eff481@nixpkgs.nixlore.dev>
In-Reply-To: <593413@nixpkgs.nixlore.dev>
References: <593413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593413/commits/2051b5eff4816dbe9265192dde3a89e1af96c1da
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cargo-bins/cargo-binstall/compare/v1.27.0...v1.28.0

Changelog: https://github.com/cargo-bins/cargo-binstall/releases/tag/v1.28.0
(cherry picked from commit 6fcf50ebce8e455b3aa9660322f50dc072ca464b)
---
 pkgs/by-name/ca/cargo-binstall/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-binstall/package.nix b/pkgs/by-name/ca/cargo-binstall/package.nix
index 12b84c126acb..3e26ba4702ec 100644
--- a/pkgs/by-name/ca/cargo-binstall/package.nix
+++ b/pkgs/by-name/ca/cargo-binstall/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPackages_1_98,
+  rustPackages_1_100,
   fetchFromGitHub,
   pkg-config,
   bzip2,
@@ -9,18 +9,18 @@
   versionCheckHook,
 }:
 
-rustPackages_1_98.rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-binstall";
-  version = "1.27.0";
+  version = "1.28.0";
 
   src = fetchFromGitHub {
     owner = "cargo-bins";
     repo = "cargo-binstall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UeYTqLo5v/qAsPRVkRo3Ty662fFwZt2/0zuoOGEpfCY=";
+    hash = "sha256-zbWrRPtdPB2NUo5XQV2+9TFXTqZWwvJPRmHUmltUy3Y=";
   };
 
-  cargoHash = "sha256-FRkwWKhb+S8wngBz6YjbdoxYOqU+WlKPQBXplkurkB0=";
+  cargoHash = "sha256-QRckKN7k31rF7apr9fCuhwWLhDSjcAj7Xx+qWJEU5v8=";
 
   nativeBuildInputs = [
     pkg-config
