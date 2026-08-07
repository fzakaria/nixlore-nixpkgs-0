From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.unidiff: 0.7.5 -> 1.0.0
Date: Fri, 07 Aug 2026 14:51:39 +0000
Message-ID: <550199.patch.154b6af46866@nixpkgs.nixlore.dev>
In-Reply-To: <550199@nixpkgs.nixlore.dev>
References: <550199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550199/commits/154b6af468667d7f84b4b465180f68b4cc441c63
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/matiasb/python-unidiff/raw/v1.0.0/HISTORY
https://github.com/matiasb/python-unidiff/releases/tag/v1.0.0

they migrated to pyproject.toml, but no change is needed on our end ^^
---
 pkgs/development/python-modules/unidiff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unidiff/default.nix b/pkgs/development/python-modules/unidiff/default.nix
index f3babe48eb5c..f70534eed63f 100644
--- a/pkgs/development/python-modules/unidiff/default.nix
+++ b/pkgs/development/python-modules/unidiff/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "unidiff";
-  version = "0.7.5";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    sha256 = "2e5f0162052248946b9f0970a40e9e124236bf86c82b70821143a6fc1dea2574";
+    sha256 = "sha256-Xl1c+rLcmL6Bm3R0erfZ9a+GlTaeyHELk/mrDwrmpEk=";
   };
 
   build-system = [ setuptools ];
