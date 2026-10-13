From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.neopool-modbus: 4.9.0 -> 4.13.0
Date: Tue, 13 Oct 2026 16:17:23 +0000
Message-ID: <573647.patch.6ea252bfd129@nixpkgs.nixlore.dev>
In-Reply-To: <573647@nixpkgs.nixlore.dev>
References: <573647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573647/commits/6ea252bfd1296df763097be7cc3b16637f90c24f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/neopool-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/neopool-modbus/default.nix b/pkgs/development/python-modules/neopool-modbus/default.nix
index aa03ea92d6a1..2ebf95189872 100644
--- a/pkgs/development/python-modules/neopool-modbus/default.nix
+++ b/pkgs/development/python-modules/neopool-modbus/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "neopool-modbus";
-  version = "4.9.0";
+  version = "4.13.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "svasek";
     repo = "python-neopool-modbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ns7ZyoX+YqssfQ8FFX0j8WTjjXi1EDDK9EVJGxW3LEM=";
+    hash = "sha256-du/ivakWHOQTmxIVqVWeBKTurC6oevuiM97En7BAQGc=";
   };
 
   build-system = [ hatchling ];
