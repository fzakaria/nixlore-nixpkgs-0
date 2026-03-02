From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cookiecutter: 2.6.0 -> 2.7.1
Date: Mon, 02 Mar 2026 12:39:48 +0000
Message-ID: <495819.patch.ecf0fc8d52e3@nixpkgs.nixlore.dev>
In-Reply-To: <495819@nixpkgs.nixlore.dev>
References: <495819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495819/commits/ecf0fc8d52e32ea0b99671bf027e2faac6c40bcd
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
