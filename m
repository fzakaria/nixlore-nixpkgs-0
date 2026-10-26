From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.gsd: 4.2.0 -> 5.0.1
Date: Mon, 26 Oct 2026 01:49:03 +0000
Message-ID: <579046.patch.a40acf5fa5b2@nixpkgs.nixlore.dev>
In-Reply-To: <579046@nixpkgs.nixlore.dev>
References: <579046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579046/commits/a40acf5fa5b2e558e475fa01c8066f674d6abd9a
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

need latest changes in `gsd` package for `hoomd-blue` test suite

* diff: https://github.com/glotzerlab/gsd/compare/v4.2.0...v5.0.1
* changelog: https://github.com/glotzerlab/gsd/releases/tag/v5.0.1
---
 pkgs/development/python-modules/gsd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gsd/default.nix b/pkgs/development/python-modules/gsd/default.nix
index 0ed34436a423..f62e88806224 100644
--- a/pkgs/development/python-modules/gsd/default.nix
+++ b/pkgs/development/python-modules/gsd/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "gsd";
-  version = "4.2.0";
+  version = "5.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "glotzerlab";
     repo = "gsd";
     tag = "v${version}";
-    hash = "sha256-qswKeZ8HJEjIV27O2UBmjN+Napa2sItECS5r/vb+l7k=";
+    hash = "sha256-jgj5XgBN68E/Rd60YnXwsy0YIJDcPAk8ajnGeVe1k9g=";
   };
 
   build-system = [
