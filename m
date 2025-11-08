From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-scm: 9.0.1 -> 9.2.2
Date: Sat, 08 Nov 2025 20:34:19 +0000
Message-ID: <459866.patch.89dc12ad4de5@nixpkgs.nixlore.dev>
In-Reply-To: <459866@nixpkgs.nixlore.dev>
References: <459866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459866/commits/89dc12ad4de56b3e0746604b1d26a0a6e9310d8e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pypa/setuptools_scm/blob/9.2.2/CHANGELOG.md
---
 pkgs/development/python-modules/setuptools-scm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
index a576af2ce364..64817d0d7cdb 100644
--- a/pkgs/development/python-modules/setuptools-scm/default.nix
+++ b/pkgs/development/python-modules/setuptools-scm/default.nix
@@ -19,13 +19,13 @@
 
 buildPythonPackage rec {
   pname = "setuptools-scm";
-  version = "9.0.1";
+  version = "9.2.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "setuptools_scm";
     inherit version;
-    hash = "sha256-RuHPfooJZSthP5uk/ptV8vSW56Iz5OANJafLQflMPAs=";
+    hash = "sha256-HGdKtGZWhqCIfX4kwDqyXyQgHCE+guponS8+Fp7371c=";
   };
 
   postPatch =
