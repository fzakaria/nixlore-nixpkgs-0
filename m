From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pot: 0.9.6.post1 -> 0.9.7-unstable-2026-03-05
Date: Wed, 01 Apr 2026 18:18:36 +0000
Message-ID: <505762.patch.c12b9e0c2dbe@nixpkgs.nixlore.dev>
In-Reply-To: <505762@nixpkgs.nixlore.dev>
References: <505762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505762/commits/c12b9e0c2dbe24a6849b3248c731a7b5f094d79d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP version that fixes scipy compatibility (and openmp on Darwin).
---
 pkgs/development/python-modules/pot/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
index 974f96f141fb..5f8c7a3d8152 100644
--- a/pkgs/development/python-modules/pot/default.nix
+++ b/pkgs/development/python-modules/pot/default.nix
@@ -21,14 +21,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pot";
-  version = "0.9.6.post1";
+  version = "0.9.7-unstable-2026-03-05";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PythonOT";
     repo = "POT";
-    tag = finalAttrs.version;
-    hash = "sha256-db4fKXqvg9DEmbI/RTQWcOdw+3ccPk74ME0VDsXZlsQ=";
+    rev = "41a4d57e1ecc88d79e8ebfe825b32ba761132007";
+    # tag = finalAttrs.version;
+    hash = "sha256-xM6GEBXRo6rOjX276glNyF1EIX5eM/3RR+N9fsjTk+Q=";
   };
 
   build-system = [
