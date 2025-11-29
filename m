From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-picklefield: 3.3.0 -> 3.4.0
Date: Sat, 29 Nov 2025 23:47:53 +0000
Message-ID: <466425.patch.c0854af9d9ed@nixpkgs.nixlore.dev>
In-Reply-To: <466425@nixpkgs.nixlore.dev>
References: <466425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466425/commits/c0854af9d9ed333027236e9b76fa2d698d114750
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-picklefield/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-picklefield/default.nix b/pkgs/development/python-modules/django-picklefield/default.nix
index 88c7b42bd458..378b7086518b 100644
--- a/pkgs/development/python-modules/django-picklefield/default.nix
+++ b/pkgs/development/python-modules/django-picklefield/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "django-picklefield";
-  version = "3.3.0";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gintas";
     repo = "django-picklefield";
     tag = "v${version}";
-    hash = "sha256-/H6spsf2fmJdg5RphD8a4YADggr+5d+twuLoFMfyEac=";
+    hash = "sha256-SvKJGOSsTZhAYJkGO+slL81EjcJtXmaFN7YWCGSX6Ac=";
   };
 
   build-system = [ setuptools ];
