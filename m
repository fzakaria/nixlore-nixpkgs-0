From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint: 0.24.1 -> 0.28.1
Date: Sat, 06 Dec 2025 16:56:59 +0000
Message-ID: <468470.patch.19c71fd02e02@nixpkgs.nixlore.dev>
In-Reply-To: <468470@nixpkgs.nixlore.dev>
References: <468470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468470/commits/19c71fd02e021855444944c9b960c07b9678d2a3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mint-lang/mint/compare/0.24.1...0.28.1
---
 pkgs/by-name/mi/mint/package.nix | 4 ++--
 pkgs/by-name/mi/mint/shards.nix  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mint/package.nix b/pkgs/by-name/mi/mint/package.nix
index b6b98791ac96..4f0f65ea4487 100644
--- a/pkgs/by-name/mi/mint/package.nix
+++ b/pkgs/by-name/mi/mint/package.nix
@@ -8,13 +8,13 @@
 
 crystal.buildCrystalPackage rec {
   pname = "mint";
-  version = "0.24.1";
+  version = "0.28.1";
 
   src = fetchFromGitHub {
     owner = "mint-lang";
     repo = "mint";
     tag = version;
-    hash = "sha256-gMR/FUp/pOC0TQy6ENH3pIxK43hrHEciT17aGqXVKc8=";
+    hash = "sha256-CC3+ygs2JnqtKRGOlP5hZqnVARrgLjV5EewAP+jDM0M=";
   };
 
   format = "shards";
diff --git a/pkgs/by-name/mi/mint/shards.nix b/pkgs/by-name/mi/mint/shards.nix
index 53ceabfa26dd..4fb68ebe0329 100644
--- a/pkgs/by-name/mi/mint/shards.nix
+++ b/pkgs/by-name/mi/mint/shards.nix
@@ -6,8 +6,8 @@
   };
   ameba = {
     url = "https://github.com/crystal-ameba/ameba.git";
-    rev = "v1.6.4";
-    sha256 = "1kzr4ynd4r5w87y2czzrlir1dvqmv43ijm07804kgsy1g20k00fs";
+    rev = "37fe65d0d86477ecd6cf0bab2d519f2235fea6b5";
+    sha256 = "135jlnxqgg5haxfp5wprw3s0hqhhay2k22vgy2fy6vilk8rlcy7w";
   };
   ansi-escapes = {
     url = "https://github.com/gtramontina/ansi-escapes.cr.git";
