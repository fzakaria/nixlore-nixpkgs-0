From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inequality: 1.1.1 -> 1.1.2
Date: Wed, 16 Jul 2025 14:50:16 +0000
Message-ID: <425809.patch.cde1ef6d8822@nixpkgs.nixlore.dev>
In-Reply-To: <425809@nixpkgs.nixlore.dev>
References: <425809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425809/commits/cde1ef6d8822a87f4de8d9a1fb8b2b3125e14565
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inequality/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/inequality/default.nix b/pkgs/development/python-modules/inequality/default.nix
index cfdecec90b17..80fc679f5b6a 100644
--- a/pkgs/development/python-modules/inequality/default.nix
+++ b/pkgs/development/python-modules/inequality/default.nix
@@ -16,15 +16,15 @@
 
 buildPythonPackage rec {
   pname = "inequality";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
-  disabled = pythonOlder "3.10";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "pysal";
     repo = "inequality";
     tag = "v${version}";
-    hash = "sha256-JVim2u+VF35dvD+y14WbA2+G4wktAGpin/GMe0uGhjc=";
+    hash = "sha256-GMl/hHwaHPozdLhV9/CPYIMY5lFYeo0X0SPDg4RT1zo=";
   };
 
   build-system = [ setuptools-scm ];
