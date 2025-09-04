From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.h2: 4.2.0 -> 4.3.0
Date: Thu, 04 Sep 2025 13:39:05 +0000
Message-ID: <440167.patch.22d0b3593d7b@nixpkgs.nixlore.dev>
In-Reply-To: <440167@nixpkgs.nixlore.dev>
References: <440167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440167/commits/22d0b3593d7bff7756ce622d0d6ca80d13458021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-hyper/h2/blob/v4.3.0/CHANGELOG.rst
---
 pkgs/development/python-modules/h2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/h2/default.nix b/pkgs/development/python-modules/h2/default.nix
index eb3682768c0c..6ba3afe39fde 100644
--- a/pkgs/development/python-modules/h2/default.nix
+++ b/pkgs/development/python-modules/h2/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "h2";
-  version = "4.2.0";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-hyper";
     repo = "h2";
     tag = "v${version}";
-    hash = "sha256-rfCwMn2msiRoIvhsdK6hyp3BjDy5AGziX4Or0cb9bKc=";
+    hash = "sha256-04we2xeh5LtLA4La9WPfXQVczDIz7NpL/6y9TmIELgM=";
   };
 
   build-system = [ setuptools ];
