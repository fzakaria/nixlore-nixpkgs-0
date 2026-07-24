From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lhpapi: 1.0.10 -> 1.0.11 release note: https://github.com/stephan192/lhpapi/releases/tag/v1.0.11
Date: Fri, 24 Jul 2026 18:33:29 +0000
Message-ID: <545337.patch.6b38ccd02926@nixpkgs.nixlore.dev>
In-Reply-To: <545337@nixpkgs.nixlore.dev>
References: <545337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545337/commits/6b38ccd02926b80e3377702707bdf115bc70e81f
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lhpapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lhpapi/default.nix b/pkgs/development/python-modules/lhpapi/default.nix
index 04cde62792f9..c3c15ed85f5d 100644
--- a/pkgs/development/python-modules/lhpapi/default.nix
+++ b/pkgs/development/python-modules/lhpapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "lhpapi";
-  version = "1.0.10";
+  version = "1.0.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stephan192";
     repo = "lhpapi";
     tag = "v${version}";
-    hash = "sha256-Q9X1STaWWbWWy8wmCQ3Cx+z19+X3EcGl0u/Mmc49rAM=";
+    hash = "sha256-tz1/+NTg8wI0mWcPfM1zk7EheUwShv8eCoYA7wAb/lM=";
   };
 
   dependencies = [
