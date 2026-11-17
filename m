From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.validators: 0.35.0 -> 0.36.0
Date: Tue, 17 Nov 2026 09:42:25 +0000
Message-ID: <589427.patch.d4ad02fe0df5@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/d4ad02fe0df50c5bc0f15f4c77f6e4c120727b50
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-validators/validators/blob/0.36.0/CHANGES.md
---
 pkgs/development/python-modules/validators/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validators/default.nix b/pkgs/development/python-modules/validators/default.nix
index 3fd3c0a01782..9f2b7cb080b0 100644
--- a/pkgs/development/python-modules/validators/default.nix
+++ b/pkgs/development/python-modules/validators/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "validators";
-  version = "0.35.0";
+  version = "0.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-validators";
     repo = "validators";
     tag = version;
-    hash = "sha256-b3kjKbqmfny6YnU0rlrralTgvYT06sUpckI4EDKDleA=";
+    hash = "sha256-uQ2jJJRljMegFZqPZZSffvKkgabxD0wwQXe1d1i5HtE=";
   };
 
   build-system = [ setuptools ];
