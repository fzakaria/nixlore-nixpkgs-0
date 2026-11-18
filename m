From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.neopool-modbus: 4.13.0 -> 4.15.0
Date: Wed, 18 Nov 2026 06:19:06 +0000
Message-ID: <589768.patch.80e1604e6b22@nixpkgs.nixlore.dev>
In-Reply-To: <589768@nixpkgs.nixlore.dev>
References: <589768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589768/commits/80e1604e6b22a7fdd9812b7929f99e3cb951120e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/neopool-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/neopool-modbus/default.nix b/pkgs/development/python-modules/neopool-modbus/default.nix
index 2ebf95189872..999f1262232b 100644
--- a/pkgs/development/python-modules/neopool-modbus/default.nix
+++ b/pkgs/development/python-modules/neopool-modbus/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "neopool-modbus";
-  version = "4.13.0";
+  version = "4.15.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "svasek";
     repo = "python-neopool-modbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-du/ivakWHOQTmxIVqVWeBKTurC6oevuiM97En7BAQGc=";
+    hash = "sha256-sgwyKpYNh+lmSOkfIK4WbNplNtXxZvKzEHsG/9LX3is=";
   };
 
   build-system = [ hatchling ];
