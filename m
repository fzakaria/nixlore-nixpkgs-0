From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tola: 0.7.1 -> 0.8.0
Date: Wed, 07 Oct 2026 21:28:10 +0000
Message-ID: <571505.patch.cf84d60c0ab3@nixpkgs.nixlore.dev>
In-Reply-To: <571505@nixpkgs.nixlore.dev>
References: <571505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571505/commits/cf84d60c0ab33bb829d34326f17cd8b13f8fd70f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tola/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
index 322c8a55fe0c..507f022dde53 100644
--- a/pkgs/by-name/to/tola/package.nix
+++ b/pkgs/by-name/to/tola/package.nix
@@ -10,13 +10,13 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
   pname = "tola";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "tola-rs";
     repo = "tola-ssg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zgPKsIRXp5na2d0X7j5+9xJBGFSlvIKIRmzVVo/dcLk=";
+    hash = "sha256-nFM+EXi3njnyfUxEGYPvk4izmmVs4ZW2ebOEGCwey+I=";
   };
 
   nativeBuildInputs = [
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
-  cargoHash = "sha256-3Y7+UJD2QyNs+GjijvOAyTQ9ZP7lRf/MpaWThN2/e5s=";
+  cargoHash = "sha256-0cpAm4QHvgH0VlZm65/5pmD82nTBl23kHkNouiyXFyE=";
 
   # There are not any tests in source project.
   doCheck = false;
