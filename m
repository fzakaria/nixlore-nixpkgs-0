From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyotb: add geospatial team to maintainers
Date: Mon, 12 Jan 2026 05:14:25 +0000
Message-ID: <479240.patch.9a210a62d5f3@nixpkgs.nixlore.dev>
In-Reply-To: <479240@nixpkgs.nixlore.dev>
References: <479240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479240/commits/9a210a62d5f34e3498c738a0885a69ba313498ea
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyotb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyotb/default.nix b/pkgs/development/python-modules/pyotb/default.nix
index 9276da826826..0728317d4338 100644
--- a/pkgs/development/python-modules/pyotb/default.nix
+++ b/pkgs/development/python-modules/pyotb/default.nix
@@ -95,6 +95,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/orfeotoolbox/pyotb";
     changelog = "https://github.com/orfeotoolbox/pyotb/releases/tag/${version}";
     license = lib.licenses.asl20;
+    teams = [ lib.teams.geospatial ];
     maintainers = with lib.maintainers; [ daspk04 ];
   };
 }
