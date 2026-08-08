From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] python3Packages.django-ninja: 1.6.2 -> 1.7.1
Date: Sat, 08 Aug 2026 22:40:05 +0000
Message-ID: <550626.patch.dcaf625d88e1@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626/commits/dcaf625d88e133c47bb78d646e020e7fa2291f61
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vitalik/django-ninja/releases/tag/v1.6.3
https://github.com/vitalik/django-ninja/releases/tag/v1.7.0
https://github.com/vitalik/django-ninja/releases/tag/v1.7.1
---
 pkgs/development/python-modules/django-ninja/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-ninja/default.nix b/pkgs/development/python-modules/django-ninja/default.nix
index 54c1be0159ff..13caa6338943 100644
--- a/pkgs/development/python-modules/django-ninja/default.nix
+++ b/pkgs/development/python-modules/django-ninja/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "django-ninja";
-  version = "1.6.2";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vitalik";
     repo = "django-ninja";
     tag = "v${version}";
-    hash = "sha256-nnGIhNGnK7q0nbw7EYJP+xCeS1uiuTrhQxf49dA+Sc8=";
+    hash = "sha256-/KsFq6LgaRMxMHmWO5vuzeVZTsmnERTbuS2ne4jc6eA=";
   };
 
   build-system = [ flit-core ];
