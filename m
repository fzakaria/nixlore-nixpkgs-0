From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustnet: 1.2.0 -> 1.3.0
Date: Wed, 06 May 2026 08:33:34 +0000
Message-ID: <517225.patch.8b1c78f402ff@nixpkgs.nixlore.dev>
In-Reply-To: <517225@nixpkgs.nixlore.dev>
References: <517225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517225/commits/8b1c78f402ff4403b7f4632bcbe85284830f0adb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/domcyrus/rustnet/compare/v1.2.0...v1.3.0

Changelog: https://github.com/domcyrus/rustnet/releases/tag/v1.3.0
---
 pkgs/by-name/ru/rustnet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustnet/package.nix b/pkgs/by-name/ru/rustnet/package.nix
index 9b687f956ae2..70081d80608e 100644
--- a/pkgs/by-name/ru/rustnet/package.nix
+++ b/pkgs/by-name/ru/rustnet/package.nix
@@ -13,7 +13,7 @@
 }:
 let
   pname = "rustnet";
-  version = "1.2.0";
+  version = "1.3.0";
 in
 rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
   inherit pname version;
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
     owner = "domcyrus";
     repo = "rustnet";
     tag = "v${version}";
-    hash = "sha256-ZTCcPTKlKnUNlD4Ayf5dV7Yi2BuKwJ/0IwO3YqlB6u8=";
+    hash = "sha256-E2ItYSnT3WRSgPb5B+HDAlAPPmSLdt8qnE+2TiXHPk8=";
   };
 
-  cargoHash = "sha256-5Zgo6Ypyrhy5IHC1IiWxgP4aOOdyBNEBBHWi0rsDji0=";
+  cargoHash = "sha256-B1IdFOKYNaLiq6t64mdR3zUUcvojevcV6/nqYGbsbAY=";
 
   nativeBuildInputs = [
     pkg-config
