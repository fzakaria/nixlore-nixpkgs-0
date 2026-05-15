From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ifcopenshell: add geospatial team
Date: Fri, 15 May 2026 10:48:08 +0000
Message-ID: <520390.patch.96de2ba261e7@nixpkgs.nixlore.dev>
In-Reply-To: <520390@nixpkgs.nixlore.dev>
References: <520390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520390/commits/96de2ba261e7fdf8fb5d1b9bde2ab4d991ad567c
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ifcopenshell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
index bcdde4021d10..151303f6bb8e 100644
--- a/pkgs/development/python-modules/ifcopenshell/default.nix
+++ b/pkgs/development/python-modules/ifcopenshell/default.nix
@@ -210,6 +210,6 @@ buildPythonPackage rec {
     description = "Open source IFC library and geometry engine";
     homepage = "https://ifcopenshell.org/";
     license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ autra ];
+    teams = [ lib.teams.geospatial ];
   };
 }
