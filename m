From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.canonical-sphinx-extensions: 0.0.33 -> 0.0.34
Date: Fri, 05 Sep 2025 21:43:37 +0000
Message-ID: <440523.patch.04f1bd17b61c@nixpkgs.nixlore.dev>
In-Reply-To: <440523@nixpkgs.nixlore.dev>
References: <440523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440523/commits/04f1bd17b61cf22246f5c0be628f79ac3d8f003f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/canonical-sphinx-extensions/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/canonical-sphinx-extensions/default.nix b/pkgs/development/python-modules/canonical-sphinx-extensions/default.nix
index c4c8d9dab408..a7d349050c57 100644
--- a/pkgs/development/python-modules/canonical-sphinx-extensions/default.nix
+++ b/pkgs/development/python-modules/canonical-sphinx-extensions/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "canonical-sphinx-extensions";
-  version = "0.0.33";
+  version = "0.0.34";
   pyproject = true;
 
   src = fetchPypi {
     pname = "canonical_sphinx_extensions";
     inherit version;
-    hash = "sha256-Rb4FK1e0pb+fub58Fq61i3kMhRm/nekHNr91zft8iJY=";
+    hash = "sha256-y9wiXj4FOkOt3Pt2EFbX5xO+f8V5eaI0G6LzuGbdY0o=";
   };
 
   build-system = [
