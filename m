From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rendercanvas: 2.7.2 -> 3.0.0
Date: Wed, 11 Nov 2026 22:24:30 +0000
Message-ID: <586942.patch.1534d4666ba8@nixpkgs.nixlore.dev>
In-Reply-To: <586942@nixpkgs.nixlore.dev>
References: <586942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586942/commits/1534d4666ba851cddaba49a9b5486522afcdbf92
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pygfx/rendercanvas/compare/v2.7.2...v3.0.0

Changelog: https://github.com/pygfx/rendercanvas/releases/tag/v3.0.0
---
 pkgs/development/python-modules/rendercanvas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
index d048419cbee9..d6e24c99ae38 100644
--- a/pkgs/development/python-modules/rendercanvas/default.nix
+++ b/pkgs/development/python-modules/rendercanvas/default.nix
@@ -18,14 +18,14 @@
 }:
 buildPythonPackage rec {
   pname = "rendercanvas";
-  version = "2.7.2";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "rendercanvas";
     tag = "v${version}";
-    hash = "sha256-ht9oFB1pQu+NGQ7CIE+5iWM6NSd8gpgrSgeclGDZJDs=";
+    hash = "sha256-QEXikGCy+5bjyez045L6zLUk3wFwqDveS4Y+qyZP9Dw=";
   };
 
   postPatch = ''
