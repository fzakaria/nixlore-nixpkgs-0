From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-timezone-field: 7.2.1 -> 7.2.2
Date: Mon, 08 Jun 2026 12:32:50 +0000
Message-ID: <529508.patch.6d3aa76e4b65@nixpkgs.nixlore.dev>
In-Reply-To: <529508@nixpkgs.nixlore.dev>
References: <529508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529508/commits/6d3aa76e4b65b7131efdaa27c1c074acb24e3a18
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mfogel/django-timezone-field/compare/7.2.1...7.2.2
---
 .../python-modules/django-timezone-field/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-timezone-field/default.nix b/pkgs/development/python-modules/django-timezone-field/default.nix
index 039d6ac6b2a6..e71b35583e64 100644
--- a/pkgs/development/python-modules/django-timezone-field/default.nix
+++ b/pkgs/development/python-modules/django-timezone-field/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "django-timezone-field";
-  version = "7.2.1";
+  version = "7.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mfogel";
     repo = "django-timezone-field";
     tag = version;
-    hash = "sha256-iOdWgLj6qzMYusfpG/aCBk3ca9Ge7Kx2p9herJtpORs=";
+    hash = "sha256-EGjBzKTYXTShrPIHfBIm1LqzYGuxew7ptvlGppXOYSY=";
   };
 
   build-system = [ poetry-core ];
