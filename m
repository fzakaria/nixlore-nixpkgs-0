From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-design: 0.6.1 -> 0.7.0
Date: Mon, 26 Jan 2026 02:17:45 +0000
Message-ID: <483845.patch.2b7370b59bf7@nixpkgs.nixlore.dev>
In-Reply-To: <483845@nixpkgs.nixlore.dev>
References: <483845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483845/commits/2b7370b59bf7b8a997214afafe112d6801a94adb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-design/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-design/default.nix b/pkgs/development/python-modules/sphinx-design/default.nix
index dad95e81b4a3..76c2186f13f7 100644
--- a/pkgs/development/python-modules/sphinx-design/default.nix
+++ b/pkgs/development/python-modules/sphinx-design/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "sphinx-design";
-  version = "0.6.1";
+  version = "0.7.0";
 
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "sphinx_design";
-    hash = "sha256-tE7qNxk4bQTXZcGoJXysorPm+EIdezpedCwP1F+E5jI=";
+    hash = "sha256-0qP1sZwkuRattS+XxfAO+rQAnKM3gSABEJCEp0Dsm3o=";
   };
 
   nativeBuildInputs = [ flit-core ];
