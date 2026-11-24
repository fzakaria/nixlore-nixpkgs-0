From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexpatch: 1.13.1 -> 1.13.2
Date: Tue, 24 Nov 2026 06:46:30 +0000
Message-ID: <592446.patch.2d8d3406e69d@nixpkgs.nixlore.dev>
In-Reply-To: <592446@nixpkgs.nixlore.dev>
References: <592446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592446/commits/2d8d3406e69d18818bccff4d13d49eceb295028c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexpatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/hexpatch/package.nix b/pkgs/by-name/he/hexpatch/package.nix
index 5db0a2954fe6..420d7e1ee861 100644
--- a/pkgs/by-name/he/hexpatch/package.nix
+++ b/pkgs/by-name/he/hexpatch/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hexpatch";
-  version = "1.13.1";
+  version = "1.13.2";
 
   src = fetchFromGitHub {
     owner = "Etto48";
     repo = "HexPatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t6iwJxtQBVYqrTcScITSjj3rs/3tIkQ/+udy3C8UhZo=";
+    hash = "sha256-9UjIgthhkVaf51pICmJ3acONAVGu75YBTS0R1tc2zCk=";
   };
 
-  cargoHash = "sha256-fgLhsJGPF0EjhP0NnIM3+XtD2Y+lYWqvGnQgrWIb2aY=";
+  cargoHash = "sha256-3xQoHSwx0/xXU4nXt6/edZtNjPrusL4OPK4P5amOA0M=";
 
   nativeBuildInputs = [
     cmake
