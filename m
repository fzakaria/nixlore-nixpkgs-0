From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistune: 3.1.3 -> 3.1.4
Date: Sat, 30 Aug 2025 01:48:55 +0000
Message-ID: <438473.patch.097eac95943b@nixpkgs.nixlore.dev>
In-Reply-To: <438473@nixpkgs.nixlore.dev>
References: <438473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438473/commits/097eac95943ba9e1807a856589a7530c76655122
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lepture/mistune/compare/v3.1.3...v3.1.4

Changelog: https://github.com/lepture/mistune/blob/v3.1.4/docs/changes.rst
---
 pkgs/development/python-modules/mistune/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mistune/default.nix b/pkgs/development/python-modules/mistune/default.nix
index 02a0c37d9148..a1e6e5940b55 100644
--- a/pkgs/development/python-modules/mistune/default.nix
+++ b/pkgs/development/python-modules/mistune/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "mistune";
-  version = "3.1.3";
+  version = "3.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lepture";
     repo = "mistune";
     tag = "v${version}";
-    hash = "sha256-aD+c41nuSmLUoYzK8adP0eLYRU0FihHEqG4e0b0GZ9k=";
+    hash = "sha256-mCqOcLrgLtUL1le82Y+QVqqXGq+n0ZY76hqtyJsCKhE=";
   };
 
   dependencies = lib.optionals (pythonOlder "3.11") [
