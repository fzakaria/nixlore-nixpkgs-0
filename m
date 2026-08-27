From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pgcli: 4.5.0 -> 4.6.0
Date: Thu, 27 Aug 2026 12:48:09 +0000
Message-ID: <557040.patch.751d89b7b3a5@nixpkgs.nixlore.dev>
In-Reply-To: <557040@nixpkgs.nixlore.dev>
References: <557040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557040/commits/751d89b7b3a534791b8db1224cc00854c12811a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgcli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pgcli/default.nix b/pkgs/development/python-modules/pgcli/default.nix
index 1c38e1185be1..f2f962c828a0 100644
--- a/pkgs/development/python-modules/pgcli/default.nix
+++ b/pkgs/development/python-modules/pgcli/default.nix
@@ -26,12 +26,12 @@
 # integrating with ipython-sql
 buildPythonPackage rec {
   pname = "pgcli";
-  version = "4.5.0";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-nc4H9bYoBoFWJWy4GOUZGnc6/m7rcFTyEPqJKBNiXj4=";
+    hash = "sha256-SwYzps51PqOPsf4txUtmtzLE0LKfrfSMrXiy5/ZjbZ0=";
   };
 
   pythonRelaxDeps = [ "click" ];
