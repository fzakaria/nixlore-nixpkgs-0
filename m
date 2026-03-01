From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.hatchling: 1.28.0 -> 1.29.0
Date: Sun, 01 Mar 2026 22:21:32 +0000
Message-ID: <495632.patch.ff18392c410c@nixpkgs.nixlore.dev>
In-Reply-To: <495632@nixpkgs.nixlore.dev>
References: <495632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495632/commits/ff18392c410c8d134b427acf32937655a6381598
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pypa/hatch/releases/tag/hatchling-v1.29.0
---
 pkgs/development/python-modules/hatchling/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index a6d6271f4df3..569de133621d 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -19,12 +19,12 @@
 
 buildPythonPackage rec {
   pname = "hatchling";
-  version = "1.28.0";
+  version = "1.29.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TVCwKuzmiSuM0LPObILLIYWU0+xYNtvedb9BohqwBMg=";
+    hash = "sha256-eTwxgW2VLO5AW4NIjOABxxnzJdnNpp8fxM11BSdkDqY=";
   };
 
   # listed in backend/pyproject.toml
