From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reportlab: 5.1.0 -> 5.1.3
Date: Wed, 02 Dec 2026 17:55:43 +0000
Message-ID: <596729.patch.a31e847c0025@nixpkgs.nixlore.dev>
In-Reply-To: <596729@nixpkgs.nixlore.dev>
References: <596729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596729/commits/a31e847c0025688104a7051a7d3f0ce3727060c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reportlab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
index 12abefe4cd7c..76047bee1f02 100644
--- a/pkgs/development/python-modules/reportlab/default.nix
+++ b/pkgs/development/python-modules/reportlab/default.nix
@@ -17,7 +17,7 @@ let
 in
 buildPythonPackage rec {
   pname = "reportlab";
-  version = "5.1.0";
+  version = "5.1.3";
   pyproject = true;
 
   # See https://bitbucket.org/pypy/compatibility/wiki/reportlab%20toolkit
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-aHggBGRSfodnLRnp98/Gu4kOOmkx50rGoajRdUqlVnE=";
+    hash = "sha256-jmotD7SEEHLyFKFH3MTqY56OJ2806XQvvRAoSVvXqmo=";
   };
 
   postPatch = ''
