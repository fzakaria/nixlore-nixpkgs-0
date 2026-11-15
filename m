From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faketty: 1.0.20 -> 1.0.21
Date: Sun, 15 Nov 2026 05:58:31 +0000
Message-ID: <588482.patch.8adac98cd599@nixpkgs.nixlore.dev>
In-Reply-To: <588482@nixpkgs.nixlore.dev>
References: <588482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588482/commits/8adac98cd5995a75edae5722a708deb6715841aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faketty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/faketty/package.nix b/pkgs/by-name/fa/faketty/package.nix
index 8c710043b0c2..57d35caab086 100644
--- a/pkgs/by-name/fa/faketty/package.nix
+++ b/pkgs/by-name/fa/faketty/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "faketty";
-  version = "1.0.20";
+  version = "1.0.21";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-1AX2DBFOSUcORSQCo/5Vd8puE4hJU9VDfVqxcZDKrrY=";
+    hash = "sha256-IDikuswaa8QZovwoks31hrmsFDtcniiaIddSXrU5pjI=";
   };
 
-  cargoHash = "sha256-2MVWtCezrCd+uDAkYLzwDNobrc7TQEu1H2eUHlOcpVE=";
+  cargoHash = "sha256-D72i5v/sVCC9bBOMmi62IFy9jPMSnmNcYLTyOaANVM0=";
 
   postPatch = ''
     patchShebangs tests/test.sh
