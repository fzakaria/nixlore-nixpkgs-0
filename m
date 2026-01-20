From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python313Packages.nbdev: 2.4.7 -> 2.4.14
Date: Tue, 20 Jan 2026 11:17:24 +0000
Message-ID: <481922.patch.623a46531fcf@nixpkgs.nixlore.dev>
In-Reply-To: <481922@nixpkgs.nixlore.dev>
References: <481922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481922/commits/623a46531fcf1a2351caf97f5bb7edce9e447055
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fastai/nbdev/blob/2.4.14/CHANGELOG.md
---
 pkgs/development/python-modules/nbdev/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbdev/default.nix b/pkgs/development/python-modules/nbdev/default.nix
index 6783b65106c1..7aab6cb14667 100644
--- a/pkgs/development/python-modules/nbdev/default.nix
+++ b/pkgs/development/python-modules/nbdev/default.nix
@@ -6,6 +6,7 @@
   setuptools,
   ipywidgets,
   fastcore,
+  fastgit,
   astunparse,
   watchdog,
   execnb,
@@ -15,12 +16,12 @@
 
 buildPythonPackage rec {
   pname = "nbdev";
-  version = "2.4.7";
+  version = "2.4.14";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-SonqSaW/xmM91Cy0aLAkVUrXuNnkjg+ZphZF3I5ZGvQ=";
+    hash = "sha256-zXUbUFf08IncbDO6sHiZP6KFvhF3d+GsFLPp2EuAW3g=";
   };
 
   pythonRelaxDeps = [ "ipywidgets" ];
@@ -34,6 +35,7 @@ buildPythonPackage rec {
     astunparse
     execnb
     fastcore
+    fastgit
     ghapi
     ipywidgets
     pyyaml
