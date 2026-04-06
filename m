From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.apple-weatherkit: 1.1.3 -> 1.2.0
Date: Mon, 06 Apr 2026 12:37:33 +0000
Message-ID: <507258.patch.8d8530229fea@nixpkgs.nixlore.dev>
In-Reply-To: <507258@nixpkgs.nixlore.dev>
References: <507258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507258/commits/8d8530229fea6c921416fa783d170e6b662bf843
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tjhorner/python-weatherkit/compare/v1.1.3...v1.2.0

Changelog: https://github.com/tjhorner/python-weatherkit/releases/tag/v1.2.0
---
 pkgs/development/python-modules/apple-weatherkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apple-weatherkit/default.nix b/pkgs/development/python-modules/apple-weatherkit/default.nix
index a9afaa51b4b3..c5a064ef50eb 100644
--- a/pkgs/development/python-modules/apple-weatherkit/default.nix
+++ b/pkgs/development/python-modules/apple-weatherkit/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "apple-weatherkit";
-  version = "1.1.3";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tjhorner";
     repo = "python-weatherkit";
     tag = "v${version}";
-    hash = "sha256-JvN8GmlTxz9VGttIFVG6q//c+BhP2pt1tBOhnJhNwJg=";
+    hash = "sha256-6dln/599XTJrIY2wL8n9WdHEjJ75goYeZC5szQ6WNsk=";
   };
 
   build-system = [ poetry-core ];
