From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eyedropper: 2.2.1 -> 2.2.2
Date: Sun, 29 Nov 2026 08:49:08 +0000
Message-ID: <594949.patch.0821b3f6f1a6@nixpkgs.nixlore.dev>
In-Reply-To: <594949@nixpkgs.nixlore.dev>
References: <594949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594949/commits/0821b3f6f1a6faad20f06bd184f38fba51a35ed8
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/FineFindus/eyedropper/compare/v2.2.1...v2.2.2

Changelog: https://github.com/FineFindus/eyedropper/releases/tag/v2.2.2
---
 pkgs/by-name/ey/eyedropper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ey/eyedropper/package.nix b/pkgs/by-name/ey/eyedropper/package.nix
index 007566ff9ca2..e0fb9f32c757 100644
--- a/pkgs/by-name/ey/eyedropper/package.nix
+++ b/pkgs/by-name/ey/eyedropper/package.nix
@@ -20,18 +20,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eyedropper";
-  version = "2.2.1";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "FineFindus";
     repo = "eyedropper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-008VFC2jjLWW6t6e7C8ZEoD+hFFqJVSmlgovO2RHGjw=";
+    hash = "sha256-iDQGR0AJfCsDVHPV6/3bxTP8p9fxvpentxA8eO81xmo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname src version;
-    hash = "sha256-P5Ligi6yfSHPHjO5Gsxsf7ZbXh3GOK/q8k4GqNnsQck=";
+    hash = "sha256-fWw7RW9lnekvtkoX5zOcneOLqQRDLBkzS1Q0+1bf7NQ=";
   };
 
   nativeBuildInputs = [
