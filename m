From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.language-data: 1.3.0 -> 1.4.0
Date: Fri, 05 Dec 2025 15:19:56 +0000
Message-ID: <468145.patch.ee1fb58a5fe5@nixpkgs.nixlore.dev>
In-Reply-To: <468145@nixpkgs.nixlore.dev>
References: <468145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468145/commits/ee1fb58a5fe574c321c06b92c0e88df8d4aead9a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/georgkrause/language_data/compare/v1.3.0...v1.4.0

Changelog: https://github.com/georgkrause/language_data/releases/tag/v1.4.0
---
 pkgs/development/python-modules/language-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/language-data/default.nix b/pkgs/development/python-modules/language-data/default.nix
index 171e355ace08..5eb6f9518112 100644
--- a/pkgs/development/python-modules/language-data/default.nix
+++ b/pkgs/development/python-modules/language-data/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "language-data";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "georgkrause";
     repo = "language_data";
     tag = "v${version}";
-    hash = "sha256-qHPie07GtVPKP/PFlP72XVVrl6j+5A8fIO729aPRsrc=";
+    hash = "sha256-cWjeb2toGrnNSsK566e18NgWhv6YdQrKEzFPilmBdoA=";
   };
 
   build-system = [ setuptools-scm ];
