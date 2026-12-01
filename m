From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cssselect2: 0.9.0 -> 0.10.1
Date: Tue, 01 Dec 2026 08:38:02 +0000
Message-ID: <596014.patch.476cefb6f3f4@nixpkgs.nixlore.dev>
In-Reply-To: <596014@nixpkgs.nixlore.dev>
References: <596014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596014/commits/476cefb6f3f4fd0a0f215639e2d156369f62ec7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kozea/cssselect2/releases/tag/0.10.1

Adds support for the ::note-call, ::note-marker and ::note-callback
pseudo-elements, required by weasyprint 70.0.

Assisted-by: omp (Claude Opus 5.5)
(cherry picked from commit f882caf4fbc0c68b829e939bed1cc924a4494932)
---
 pkgs/development/python-modules/cssselect2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cssselect2/default.nix b/pkgs/development/python-modules/cssselect2/default.nix
index 27c8c0201064..a01477c9ae95 100644
--- a/pkgs/development/python-modules/cssselect2/default.nix
+++ b/pkgs/development/python-modules/cssselect2/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "cssselect2";
-  version = "0.9.0";
+  version = "0.10.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dZqiLCFjJjVvZeYueR1mFgoPnJHRQk6NitxedN3fxvs=";
+    hash = "sha256-g7DYIO9YnauvaTKJtkfC9bQQ920oX1beupEf+nWnudE=";
   };
 
   postPatch = ''
