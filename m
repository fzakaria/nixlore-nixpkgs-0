From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tabula-py: 2.10.0 -> 2.11.0
Date: Mon, 09 Nov 2026 10:56:08 +0000
Message-ID: <585382.patch.90249d8962e9@nixpkgs.nixlore.dev>
In-Reply-To: <585382@nixpkgs.nixlore.dev>
References: <585382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585382/commits/90249d8962e9cc11fad639d45cd4a7fa35965fc3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chezou/tabula-py/compare/v2.10.0...v2.11.0

Changelog: https://github.com/chezou/tabula-py/releases/tag/v2.11.0
---
 pkgs/development/python-modules/tabula-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tabula-py/default.nix b/pkgs/development/python-modules/tabula-py/default.nix
index 7a346370cecb..153652a436e2 100644
--- a/pkgs/development/python-modules/tabula-py/default.nix
+++ b/pkgs/development/python-modules/tabula-py/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "tabula-py";
-  version = "2.10.0";
+  version = "2.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chezou";
     repo = "tabula-py";
     tag = "v${version}";
-    hash = "sha256-PQbwm9ho3XtpmZ7N7ASkrV8gk9Jom+yQKlt2fUa948s=";
+    hash = "sha256-ZAknvFHh1RyGDGkwcK9aQLbXY34eET/04rfj1ZMvYyE=";
   };
 
   postPatch = ''
