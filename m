From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-webpack-loader: 3.2.2 -> 3.2.3
Date: Mon, 15 Dec 2025 18:04:56 +0000
Message-ID: <471088.patch.20776d0762be@nixpkgs.nixlore.dev>
In-Reply-To: <471088@nixpkgs.nixlore.dev>
References: <471088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471088/commits/20776d0762be3d0c9ab03a7263041d89ed057288
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-webpack-loader/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-webpack-loader/default.nix b/pkgs/development/python-modules/django-webpack-loader/default.nix
index 589af0cc29a0..7f73c62839e5 100644
--- a/pkgs/development/python-modules/django-webpack-loader/default.nix
+++ b/pkgs/development/python-modules/django-webpack-loader/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "django-webpack-loader";
-  version = "3.2.2";
+  version = "3.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-webpack";
     repo = "django-webpack-loader";
     tag = version;
-    hash = "sha256-ZT+c6oYpES+3idHO1Dty3r8DHGNtD44ljEbBVOlEmW0=";
+    hash = "sha256-W5N6l3GE1OLKLtaBdW0apJ7omlgvsxpPZT4HbIF0Roo=";
   };
 
   build-system = [ setuptools-scm ];
