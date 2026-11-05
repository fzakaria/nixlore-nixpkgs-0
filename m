From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-import-export: 4.4.3 -> 4.4.4
Date: Thu, 05 Nov 2026 09:09:55 +0000
Message-ID: <583531.patch.0d3ccfdc2c69@nixpkgs.nixlore.dev>
In-Reply-To: <583531@nixpkgs.nixlore.dev>
References: <583531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583531/commits/0d3ccfdc2c69441658014b339b740ec51c2369f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-import-export/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-import-export/default.nix b/pkgs/development/python-modules/django-import-export/default.nix
index d91dd95994c5..a5bb6cfea8dc 100644
--- a/pkgs/development/python-modules/django-import-export/default.nix
+++ b/pkgs/development/python-modules/django-import-export/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "django-import-export";
-  version = "4.4.3";
+  version = "4.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-import-export";
     repo = "django-import-export";
     tag = version;
-    hash = "sha256-NbeXyL227MeF0hnI8D5yYlQFC9dLkWvvISsptta855I=";
+    hash = "sha256-Mp81Wrrlnzx0cP6CNazsoP776/RF1qxSlpDc0eDL+Mc=";
   };
 
   pythonRelaxDeps = [ "tablib" ];
