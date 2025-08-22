From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysatochip: 0.15.1 -> 0.17.0
Date: Fri, 22 Aug 2025 03:30:51 +0000
Message-ID: <435755.patch.63f54f74a2d8@nixpkgs.nixlore.dev>
In-Reply-To: <435755@nixpkgs.nixlore.dev>
References: <435755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435755/commits/63f54f74a2d806a7712af78e1fff1a6310ee0e68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysatochip/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pysatochip/default.nix b/pkgs/development/python-modules/pysatochip/default.nix
index 0921aa790e80..2d656cd9e1b0 100644
--- a/pkgs/development/python-modules/pysatochip/default.nix
+++ b/pkgs/development/python-modules/pysatochip/default.nix
@@ -13,15 +13,15 @@
 
 buildPythonPackage rec {
   pname = "pysatochip";
-  version = "0.15.1";
+  version = "0.17.0";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "toporin";
     repo = "pysatochip";
-    rev = "v${version}";
-    hash = "sha256-7wA9erk2OA1FyNSzOSWJzjyp9QeYq6C+YA8B0Dk2iQE=";
+    tag = "v${version}";
+    hash = "sha256-9QenE9YpgrKwiN9kpS+KWdqFeba7AGXDneW5p+9/t1A=";
   };
 
   propagatedBuildInputs = [
