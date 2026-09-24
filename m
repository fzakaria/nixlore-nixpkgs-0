From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-countries: 9.0.0 -> 9.1.0
Date: Thu, 24 Sep 2026 21:31:23 +0000
Message-ID: <566654.patch.84439b399037@nixpkgs.nixlore.dev>
In-Reply-To: <566654@nixpkgs.nixlore.dev>
References: <566654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566654/commits/84439b399037418b0c5ea0d40d2a4025b9268e45
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/SmileyChris/django-countries/blob/v9.1.0/CHANGES.md
---
 pkgs/development/python-modules/django-countries/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-countries/default.nix b/pkgs/development/python-modules/django-countries/default.nix
index 805bd21b401f..5c7b1e6576b0 100644
--- a/pkgs/development/python-modules/django-countries/default.nix
+++ b/pkgs/development/python-modules/django-countries/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "django-countries";
-  version = "9.0.0";
+  version = "9.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SmileyChris";
     repo = "django-countries";
     tag = "v${version}";
-    hash = "sha256-Lq2wXnC/0sT96AA0eW1TsrIm6qencXE4/3bHSni9nlQ=";
+    hash = "sha256-LR6mD3i/1e6c3DXqBgKqv2BhR0VbXzyskGHkPSXD3Gg=";
   };
 
   postPatch = ''
