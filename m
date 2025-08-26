From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.citeproc-py: 0.8.2 -> 0.9.0
Date: Tue, 26 Aug 2025 02:03:09 +0000
Message-ID: <436977.patch.732fdb161f52@nixpkgs.nixlore.dev>
In-Reply-To: <436977@nixpkgs.nixlore.dev>
References: <436977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436977/commits/732fdb161f52d40638651416e832c7c64c2840dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/citeproc-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/citeproc-py/default.nix b/pkgs/development/python-modules/citeproc-py/default.nix
index d14f1a653754..1f29b5102146 100644
--- a/pkgs/development/python-modules/citeproc-py/default.nix
+++ b/pkgs/development/python-modules/citeproc-py/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "citeproc-py";
-  version = "0.8.2";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "citeproc_py";
     inherit version;
-    hash = "sha256-swsQocrDW4IaQEQiOdGEdL34rns+NrjufmsujuQt0ZI=";
+    hash = "sha256-WHgdilY+h8p8zrQ9CL6soQ3N+fPPd93zsXiUBx7cJ8g=";
   };
 
   build-system = [ setuptools ];
