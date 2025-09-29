From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.catkin-pkg: Set myself as a maintainer
Date: Mon, 29 Sep 2025 10:45:19 +0000
Message-ID: <447138.patch.8c69f8c3a867@nixpkgs.nixlore.dev>
In-Reply-To: <447138@nixpkgs.nixlore.dev>
References: <447138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447138/commits/8c69f8c3a867fb2a86627b79431e1391b4127277
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was suggested by a former maintainer:
https://github.com/NixOS/nixpkgs/pull/443998#issuecomment-3345661682.
---
 pkgs/development/python-modules/catkin-pkg/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/catkin-pkg/default.nix b/pkgs/development/python-modules/catkin-pkg/default.nix
index c48d1b054b7b..da3644de735b 100644
--- a/pkgs/development/python-modules/catkin-pkg/default.nix
+++ b/pkgs/development/python-modules/catkin-pkg/default.nix
@@ -43,9 +43,7 @@ buildPythonPackage rec {
     homepage = "http://wiki.ros.org/catkin_pkg";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      adhityaravi
-      bepri
-      dstathis
+      wentasah
     ];
   };
 }
