From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.empy: 4.2 -> 4.2.1
Date: Mon, 09 Feb 2026 05:43:18 +0000
Message-ID: <488600.patch.884ff001bf5e@nixpkgs.nixlore.dev>
In-Reply-To: <488600@nixpkgs.nixlore.dev>
References: <488600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488600/commits/884ff001bf5ef542adbe4bfc776bdf58340fb387
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/empy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/empy/default.nix b/pkgs/development/python-modules/empy/default.nix
index 81f3d07e025e..84180d9212f6 100644
--- a/pkgs/development/python-modules/empy/default.nix
+++ b/pkgs/development/python-modules/empy/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "empy";
-  version = "4.2";
+  version = "4.2.1";
   format = "setuptools";
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-hvFeHal0Pnmi6bLLrPGhPQt/sYNbYlTrJTyXi3Iof08=";
+    hash = "sha256-uDHWQvypVQeCC1N3TAUYAxQrhEG4xCv4AAEdoGukJBs=";
   };
   pythonImportsCheck = [ "em" ];
   meta = {
