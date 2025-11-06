From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-webpack-loader: 3.2.1 -> 3.2.2
Date: Thu, 06 Nov 2025 19:44:18 +0000
Message-ID: <459241.patch.2df0be874e16@nixpkgs.nixlore.dev>
In-Reply-To: <459241@nixpkgs.nixlore.dev>
References: <459241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459241/commits/2df0be874e169725d5af8f6a87d5242aed0c4d61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-webpack-loader/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-webpack-loader/default.nix b/pkgs/development/python-modules/django-webpack-loader/default.nix
index 1d9693514dca..201c5546a2aa 100644
--- a/pkgs/development/python-modules/django-webpack-loader/default.nix
+++ b/pkgs/development/python-modules/django-webpack-loader/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "django-webpack-loader";
-  version = "3.2.1";
+  version = "3.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-webpack";
     repo = "django-webpack-loader";
     tag = version;
-    hash = "sha256-2CmIaVDSZlqfSJVPVBmOcT89znjxQhe7ZHhe7i6DCGY=";
+    hash = "sha256-ZT+c6oYpES+3idHO1Dty3r8DHGNtD44ljEbBVOlEmW0=";
   };
 
   build-system = [ setuptools-scm ];
