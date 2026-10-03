From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kibot: 1.9.1 -> 2_k10_1_9_0
Date: Sat, 03 Oct 2026 11:17:59 +0000
Message-ID: <569759.patch.6ab49dc39e18@nixpkgs.nixlore.dev>
In-Reply-To: <569759@nixpkgs.nixlore.dev>
References: <569759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569759/commits/6ab49dc39e180e0ae02ecdcdf0217b91b4836d05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kibot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kibot/package.nix b/pkgs/by-name/ki/kibot/package.nix
index e4fbc778276b..00f16d565037 100644
--- a/pkgs/by-name/ki/kibot/package.nix
+++ b/pkgs/by-name/ki/kibot/package.nix
@@ -25,14 +25,14 @@ in
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "kibot";
-  version = "1.9.1";
+  version = "2_k10_1_9_0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "INTI-CMNB";
     repo = "KiBot";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-aXlo2Mv9X6pxYo2gmI3zfHVDddeDLBISeo+bu4moBts=";
+    hash = "sha256-8nQLkpFYH69iOLsO+IIrXrk6WB4K4CKO5qt510DsG3w=";
   };
 
   build-system = with python3Packages; [ setuptools ];
