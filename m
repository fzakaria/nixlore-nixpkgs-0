From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-sq: 1.5.0 -> 1.5.1
Date: Sun, 29 Nov 2026 09:54:45 +0000
Message-ID: <594968.patch.f0c454f301a9@nixpkgs.nixlore.dev>
In-Reply-To: <594968@nixpkgs.nixlore.dev>
References: <594968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594968/commits/f0c454f301a94d04ce4c824e02e858b7638d7b37
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.com/sequoia-pgp/sequoia-sq/-/compare/sequoia-sq%2Fv1.5.0...sequoia-sq%2Fv1.5.1?from_project_id=43628104
---
 pkgs/by-name/se/sequoia-sq/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index 80220950bbff..f501bbba2a0b 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   rustPlatform,
   pkg-config,
+  aws-lc,
   capnproto,
   installShellFiles,
   openssl,
@@ -15,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sequoia-sq";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-sq";
     tag = "sequoia-sq/v${finalAttrs.version}";
-    hash = "sha256-DLJ32QGFbCNcIDZnNAx+JCP7xvL+Qoy3Eju1/xCu/AA=";
+    hash = "sha256-HZQ3/VOuDqwknlyV/hLuQOnEdUtGgx5EnpSxl8UczzE=";
   };
 
-  cargoHash = "sha256-mYrDtPE010isOdGpq70sRzB02y9Tiiei0S1McOM4AVM=";
+  cargoHash = "sha256-8endDRd0t/EoFek6R2Gmgr1fkIfcCQbV3SbZJpanqI4=";
 
   __structuredAttrs = true;
 
@@ -36,6 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
     sqlite
     nettle
