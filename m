From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whirlpool-sixth-sense: 2.1.1 -> 2.2.0
Date: Fri, 13 Nov 2026 21:26:36 +0000
Message-ID: <587849.patch.24a733bbd596@nixpkgs.nixlore.dev>
In-Reply-To: <587849@nixpkgs.nixlore.dev>
References: <587849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587849/commits/24a733bbd596404ffffe286f03577d3fb5077bcc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/abmantis/whirlpool-sixth-sense/compare/2.1.1...2.2.0

Changelog: https://github.com/abmantis/whirlpool-sixth-sense/releases/tag/2.2.0
---
 .../python-modules/whirlpool-sixth-sense/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
index 6238a0fd8752..b1da0847d864 100644
--- a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
+++ b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "whirlpool-sixth-sense";
-  version = "2.1.1";
+  version = "2.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "abmantis";
     repo = "whirlpool-sixth-sense";
     tag = finalAttrs.version;
-    hash = "sha256-s3chUYo3rMWLnDYioI3kPrd5GLERtnMihfWh6eqgI0Q=";
+    hash = "sha256-Tw+Denbgr1poQ8btQdvE34Flb7kpwfON8MZeqf9A1BQ=";
   };
 
   build-system = [ setuptools ];
