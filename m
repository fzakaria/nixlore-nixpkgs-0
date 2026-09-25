From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.towncrier: 25.8.0 -> 26.9.0
Date: Fri, 25 Sep 2026 11:01:30 +0000
Message-ID: <566809.patch.002c89fe4d60@nixpkgs.nixlore.dev>
In-Reply-To: <566809@nixpkgs.nixlore.dev>
References: <566809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566809/commits/002c89fe4d604b8fe858b92e2e8b21812b47eaa6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/towncrier/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/towncrier/default.nix b/pkgs/development/python-modules/towncrier/default.nix
index 12120c516745..89ab43067758 100644
--- a/pkgs/development/python-modules/towncrier/default.nix
+++ b/pkgs/development/python-modules/towncrier/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "towncrier";
-  version = "25.8.0";
+  version = "26.9.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7vFtKfgxrVers64yoFZXOYZiGfHr+90pfTKJTrmUDrE=";
+    hash = "sha256-rOkDFjHHGMwHCRB7h1Xm4xNQ64rNyHevQ98xd63bmlU=";
   };
 
   build-system = [ hatchling ];
