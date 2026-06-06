From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.pystemmer: migrate to pyproject
Date: Sat, 06 Jun 2026 22:05:13 +0000
Message-ID: <528957.patch.67304ae10a48@nixpkgs.nixlore.dev>
In-Reply-To: <528957@nixpkgs.nixlore.dev>
References: <528957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528957/commits/67304ae10a484294cafddab48158873d7937e98d
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystemmer/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pystemmer/default.nix b/pkgs/development/python-modules/pystemmer/default.nix
index cf9d85ec00c0..7e5eae7f9bed 100644
--- a/pkgs/development/python-modules/pystemmer/default.nix
+++ b/pkgs/development/python-modules/pystemmer/default.nix
@@ -11,8 +11,7 @@
 buildPythonPackage rec {
   pname = "pystemmer";
   version = "3.0.0";
-  format = "setuptools";
-  pyproejct = true;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snowballstem";
