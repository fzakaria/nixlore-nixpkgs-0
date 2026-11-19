From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portmaster: 2.2.8 -> 2.2.9
Date: Thu, 19 Nov 2026 22:45:01 +0000
Message-ID: <590642.patch.2496be094683@nixpkgs.nixlore.dev>
In-Reply-To: <590642@nixpkgs.nixlore.dev>
References: <590642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590642/commits/2496be094683749a49b8719867f92c0a90ec40b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmaster/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
index 35ee19ff9222..5a4743aabab2 100644
--- a/pkgs/by-name/po/portmaster/package.nix
+++ b/pkgs/by-name/po/portmaster/package.nix
@@ -26,7 +26,7 @@
 }:
 
 let
-  version = "2.2.8";
+  version = "2.2.9";
 
   nodejsPython = buildPackages.nodejs.python.withPackages (ps: [ ps.setuptools ]);
 
@@ -34,7 +34,7 @@ let
     owner = "safing";
     repo = "portmaster";
     tag = "v${version}";
-    hash = "sha256-INqNYIIxrsIcHj2LVcZVEQnnp1gsc6Qp2tG/NMRqWBs=";
+    hash = "sha256-Cz47Tlxc4HLDoRPN4kds53dYfpCQc7NIggYXM8cgWII=";
   };
 
   portmasterUI = buildNpmPackage {
@@ -49,7 +49,7 @@ let
     ];
 
     sourceRoot = "${src.name}/desktop/angular";
-    npmDepsHash = "sha256-Tdoqd/tIG0ZuyWIfBJ2i22IMz44SZc4B50zPBGKN75Y=";
+    npmDepsHash = "sha256-oFo1jXgCSgZYO4NZkVDkeUwI01MsOnw41fyubtGn3Vo=";
 
     nativeBuildInputs = [ nodejsPython ];
 
@@ -85,7 +85,7 @@ let
     pname = "portmaster-desktop";
     inherit version src;
 
-    cargoHash = "sha256-RO06OFXjPYhSQGayH7gaClF0AdIyLbxnGWtLElrbJKU=";
+    cargoHash = "sha256-GkuG610sJ2MyS+U6McRxr7JenV2Vxd9IhYOJ0YqtwdE=";
     cargoRoot = "desktop/tauri/src-tauri";
     buildAndTestSubdir = finalAttrs.cargoRoot;
 
