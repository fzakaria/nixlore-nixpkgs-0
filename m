From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portmaster: 2.2.4 -> 2.2.7
Date: Tue, 27 Oct 2026 01:07:09 +0000
Message-ID: <579477.patch.1a7b1bf50340@nixpkgs.nixlore.dev>
In-Reply-To: <579477@nixpkgs.nixlore.dev>
References: <579477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579477/commits/1a7b1bf503403810f71af3d2e023b6cb0278266c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmaster/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
index 7510f3b12fe6..e0449a700a79 100644
--- a/pkgs/by-name/po/portmaster/package.nix
+++ b/pkgs/by-name/po/portmaster/package.nix
@@ -26,7 +26,7 @@
 }:
 
 let
-  version = "2.2.4";
+  version = "2.2.7";
 
   nodejsPython = buildPackages.nodejs.python.withPackages (ps: [ ps.setuptools ]);
 
@@ -34,7 +34,7 @@ let
     owner = "safing";
     repo = "portmaster";
     tag = "v${version}";
-    hash = "sha256-N4FHUY1xmY2P5F0RFnb8mXn2KMMpmYcQC4hcvf1XNrE=";
+    hash = "sha256-eoHBvtYJkAmSWSvSXmR6draRu8jqsPGyb1JySGTOlE0=";
   };
 
   portmasterUI = buildNpmPackage {
@@ -49,7 +49,7 @@ let
     ];
 
     sourceRoot = "${src.name}/desktop/angular";
-    npmDepsHash = "sha256-8SNdZLN4Mn8gfPUvQSBxrWeyS68wpLgjVHsnsOBIsz4=";
+    npmDepsHash = "sha256-Fnw/bAoykMAduSLXh9F1jsKu14W8RWOULxOKdJQc1d8=";
 
     nativeBuildInputs = [ nodejsPython ];
 
@@ -85,7 +85,7 @@ let
     pname = "portmaster-desktop";
     inherit version src;
 
-    cargoHash = "sha256-Tf/0ZVVvxXEDNPpvrlTzeItIWk/p99XoRJaj78gFRPo=";
+    cargoHash = "sha256-ahWQtLwMgUAUfG2cR2V3mA9QTvxbVX/CbdxiSAPP0fU=";
     cargoRoot = "desktop/tauri/src-tauri";
     buildAndTestSubdir = finalAttrs.cargoRoot;
 
