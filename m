From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylookyloo: 1.43.0 -> 1.43.1
Date: Fri, 13 Nov 2026 20:47:07 +0000
Message-ID: <587832.patch.3655972c308c@nixpkgs.nixlore.dev>
In-Reply-To: <587832@nixpkgs.nixlore.dev>
References: <587832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587832/commits/3655972c308cb2af460d0efe5195357fc5ae5b03
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lookyloo/PyLookyloo/compare/v1.43.0...v1.43.1

Changelog: https://github.com/Lookyloo/PyLookyloo/releases/tag/v1.43.1
---
 pkgs/development/python-modules/pylookyloo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylookyloo/default.nix b/pkgs/development/python-modules/pylookyloo/default.nix
index 1dd4e38f8133..a99ec241695a 100644
--- a/pkgs/development/python-modules/pylookyloo/default.nix
+++ b/pkgs/development/python-modules/pylookyloo/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylookyloo";
-  version = "1.43.0";
+  version = "1.43.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lookyloo";
     repo = "PyLookyloo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lIFhS2o+8cTT6A93cVbmuW/WUe1YWdS0FuNzGv7i2FY=";
+    hash = "sha256-N9WPo/STVoxXyNwW76genzEtUN2Sn9d9k44yR7cjbo8=";
   };
 
   build-system = [ poetry-core ];
