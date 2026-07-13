From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.pytest-order: 1.3.0 -> 1.5.0
Date: Mon, 13 Jul 2026 09:37:03 +0000
Message-ID: <541370.patch.9db553de2217@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/9db553de2217b0730640ee77c2388f9b5a83a52a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pytest-dev/pytest-order/compare/v1.3.0...v1.5.0
---
 pkgs/development/python-modules/pytest-order/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-order/default.nix b/pkgs/development/python-modules/pytest-order/default.nix
index cd2c9720b14c..7cb379eec7ca 100644
--- a/pkgs/development/python-modules/pytest-order/default.nix
+++ b/pkgs/development/python-modules/pytest-order/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-order";
-  version = "1.3.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-order";
     tag = "v${version}";
-    hash = "sha256-V1qJGkXn+HhuK5wiwkkJBEbfnv23R4x9Cv0J6ZTj5xE=";
+    hash = "sha256-LLQy5dO3OWmm7W9eI8yfrOFVp9MQOU+pjoAyWl03tZ0=";
   };
 
   build-system = [ setuptools ];
