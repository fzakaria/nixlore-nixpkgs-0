From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioairzone-cloud: 0.7.2 -> 0.7.3
Date: Sat, 07 Nov 2026 17:33:17 +0000
Message-ID: <584589.patch.9457ba92bff8@nixpkgs.nixlore.dev>
In-Reply-To: <584589@nixpkgs.nixlore.dev>
References: <584589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584589/commits/9457ba92bff8f78d975f6cfaf9e91d3c7c97fc5b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Noltari/aioairzone-cloud/compare/0.7.2...0.7.3

Changelog: https://github.com/Noltari/aioairzone-cloud/releases/tag/0.7.3
---
 pkgs/development/python-modules/aioairzone-cloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioairzone-cloud/default.nix b/pkgs/development/python-modules/aioairzone-cloud/default.nix
index 8f8e6d0d51ea..43767e2612cb 100644
--- a/pkgs/development/python-modules/aioairzone-cloud/default.nix
+++ b/pkgs/development/python-modules/aioairzone-cloud/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aioairzone-cloud";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Noltari";
     repo = "aioairzone-cloud";
     tag = version;
-    hash = "sha256-fWd5feCWE2o0HqvzGhGngWsIkXtS+VdZJ0d6B10Jq1E=";
+    hash = "sha256-tJow5CRdqF5j39XmyuepaZwR+OXxk4SNyPssR6Xv/cI=";
   };
 
   build-system = [ setuptools ];
