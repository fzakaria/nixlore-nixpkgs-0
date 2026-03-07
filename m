From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cookiecutter: 2.6.0 -> 2.7.1
Date: Sat, 07 Mar 2026 07:24:56 +0000
Message-ID: <497473.patch.eca5aa4ac08c@nixpkgs.nixlore.dev>
In-Reply-To: <497473@nixpkgs.nixlore.dev>
References: <497473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497473/commits/eca5aa4ac08c2c2461968ab152c741aa4b0180fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cookiecutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cookiecutter/default.nix b/pkgs/development/python-modules/cookiecutter/default.nix
index c89be0107a43..efb3a9a5939d 100644
--- a/pkgs/development/python-modules/cookiecutter/default.nix
+++ b/pkgs/development/python-modules/cookiecutter/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "cookiecutter";
-  version = "2.6.0";
+  version = "2.7.1";
   pyproject = true;
 
   # not sure why this is broken
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2yH4Fp6k9P3CQI1IykSFk0neJkf75JSp1sPt/AVCwhw=";
+    hash = "sha256-ynu3vIxv9EH79TkhtVN2aAAOONVuKNdjobc5dcZsYTg=";
   };
 
   postPatch = ''
