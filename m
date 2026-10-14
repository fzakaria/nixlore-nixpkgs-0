From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal_1_21: 1.21.0 -> 1.21.1
Date: Wed, 14 Oct 2026 21:34:01 +0000
Message-ID: <574156.patch.1d325de75b09@nixpkgs.nixlore.dev>
In-Reply-To: <574156@nixpkgs.nixlore.dev>
References: <574156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574156/commits/1d325de75b091680ad3d91101ea829c949a80dd4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crystal-lang/crystal/releases/tag/1.21.1
Diff: https://github.com/crystal-lang/crystal/compare/1.21.0...1.21.1
---
 pkgs/development/compilers/crystal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 3fb917cb20d7..e4b057e9e524 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -359,8 +359,8 @@ rec {
   };
 
   crystal_1_21 = generic {
-    version = "1.21.0";
-    sha256 = "sha256-QnFj6JIWdfkTLKvqT3R9LwdImwunkLz+YTDVmPtKSzk=";
+    version = "1.21.1";
+    sha256 = "sha256-/vXpN0COkLYzPU5YtUcyhQtRRiPLtMcWAwjQtawymFo=";
     binary = binaryCrystal_1_10;
     llvmPackages = llvmPackages_22;
     doCheck = false;
