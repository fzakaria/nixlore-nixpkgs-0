From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hex: 0.7.0 -> 0.7.1
Date: Mon, 12 Oct 2026 08:04:47 +0000
Message-ID: <573096.patch.fd99ea10be4b@nixpkgs.nixlore.dev>
In-Reply-To: <573096@nixpkgs.nixlore.dev>
References: <573096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573096/commits/fd99ea10be4bf5e0553fb8ccb1cb3eb9494a0c7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/hex/package.nix b/pkgs/by-name/he/hex/package.nix
index 3ba38445309b..720079cd8c60 100644
--- a/pkgs/by-name/he/hex/package.nix
+++ b/pkgs/by-name/he/hex/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hex";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "sitkevij";
     repo = "hex";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mqBVoaPKk3gG/drvwX+nHOzIXVM53hbkBJRdKk3a6Lo=";
+    hash = "sha256-Q/h6mIjEErrDY/jJUyldd8TaNlk4Zn770ToHicP2+Ng=";
   };
 
-  cargoHash = "sha256-faZTjori9MXzH4jC73G498WI7THFkGdh31fFb/F6fvA=";
+  cargoHash = "sha256-t+ALA1yhaLOl8gdJRo0jgNBPv8xZ0QriNLcn9L0QxyA=";
 
   passthru.tests.version = testers.testVersion {
     package = hex;
