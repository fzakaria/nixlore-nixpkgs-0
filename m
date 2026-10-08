From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.preshed: pin cython to 3.2 to fix spacy build
Date: Thu, 08 Oct 2026 18:10:38 +0000
Message-ID: <571813.patch.cec90f011d45@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/cec90f011d45ed9087b4d0163d6eaa639cf50ead
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/348905640
---
 pkgs/development/python-modules/preshed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/preshed/default.nix b/pkgs/development/python-modules/preshed/default.nix
index cebbc5800b47..dff6b8941e9c 100644
--- a/pkgs/development/python-modules/preshed/default.nix
+++ b/pkgs/development/python-modules/preshed/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   cymem,
-  cython,
+  cython_3_2,
   fetchPypi,
   murmurhash,
   pytestCheckHook,
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     hash = "sha256-119xi7/ZfpkveCfg+n+vapG92cki1bqktQ1icxOWy4k=";
   };
 
-  nativeBuildInputs = [ cython ];
+  nativeBuildInputs = [ cython_3_2 ];
 
   propagatedBuildInputs = [
     cymem
