From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] portmaster: 2.2.4 -> 2.2.8
Date: Sat, 31 Oct 2026 19:33:24 +0000
Message-ID: <581504.patch.7df95151f651@nixpkgs.nixlore.dev>
In-Reply-To: <581504@nixpkgs.nixlore.dev>
References: <581504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581504/commits/7df95151f65135f2ed58ec4c109637a886291ea9
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmaster/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
index 66160a16dc7c..fa2ee2ecb611 100644
--- a/pkgs/by-name/po/portmaster/package.nix
+++ b/pkgs/by-name/po/portmaster/package.nix
@@ -26,7 +26,7 @@
 }:
 
 let
-  version = "2.2.4";
+  version = "2.2.8";
 
   nodejsPython = buildPackages.nodejs.python.withPackages (ps: [ ps.setuptools ]);
 
@@ -34,7 +34,7 @@ let
     owner = "safing";
     repo = "portmaster";
     tag = "v${version}";
-    hash = "sha256-N4FHUY1xmY2P5F0RFnb8mXn2KMMpmYcQC4hcvf1XNrE=";
+    hash = "sha256-INqNYIIxrsIcHj2LVcZVEQnnp1gsc6Qp2tG/NMRqWBs=";
   };
 
   portmasterUI = buildNpmPackage {
@@ -49,7 +49,7 @@ let
     ];
 
     sourceRoot = "${src.name}/desktop/angular";
-    npmDepsHash = "sha256-8SNdZLN4Mn8gfPUvQSBxrWeyS68wpLgjVHsnsOBIsz4=";
+    npmDepsHash = "sha256-Tdoqd/tIG0ZuyWIfBJ2i22IMz44SZc4B50zPBGKN75Y=";
 
     nativeBuildInputs = [ nodejsPython ];
 
@@ -85,7 +85,7 @@ let
     pname = "portmaster-desktop";
     inherit version src;
 
-    cargoHash = "sha256-Tf/0ZVVvxXEDNPpvrlTzeItIWk/p99XoRJaj78gFRPo=";
+    cargoHash = "sha256-RO06OFXjPYhSQGayH7gaClF0AdIyLbxnGWtLElrbJKU=";
     cargoRoot = "desktop/tauri/src-tauri";
     buildAndTestSubdir = finalAttrs.cargoRoot;
 
