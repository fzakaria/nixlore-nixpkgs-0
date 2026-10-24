From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gale: 1.23.1 -> 1.23.2
Date: Sat, 24 Oct 2026 08:03:44 +0000
Message-ID: <578199.patch.3578ef260b79@nixpkgs.nixlore.dev>
In-Reply-To: <578199@nixpkgs.nixlore.dev>
References: <578199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578199/commits/3578ef260b79ef4b2af256f1aeb8a4b116752d82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index b454bfae1755..1a6e087d411d 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -38,13 +38,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gale";
-  version = "1.23.1";
+  version = "1.23.2";
 
   src = fetchFromGitHub {
     owner = "Kesomannen";
     repo = "gale";
     tag = finalAttrs.version;
-    hash = "sha256-inPZP1I7dqGu0T4aMGo7wbfvNQ9vxJi0hvQA/PVz2J8=";
+    hash = "sha256-+5dJglKw0aK2FuqqSYpRwo3eA/GA2ighLPTVN6pkTo0=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-c7Ad7HEXiS2k/8BeIjczgulvEJ/9t8H7qKIBrB95LgY=";
+  cargoHash = "sha256-F23Bpkk0ujh4dFzp9tCNEdn/c9rk9IdVt5ipxzMOw+c=";
 
   checkFlags = [
     "--skip=config::bepinex::tests::check_from_string" # Fails a left == right check, even with left and right data being identical
