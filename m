From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python3Packages.boto3-stubs: 1.44.18 -> 1.44.19
Date: Sat, 05 Dec 2026 10:28:52 +0000
Message-ID: <597879.patch.3565444506e1@nixpkgs.nixlore.dev>
In-Reply-To: <597879@nixpkgs.nixlore.dev>
References: <597879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597879/commits/3565444506e159eb06a03c43122b07b6b43b444b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 6a384d0b25e8..ad66581aff8a 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.18";
+  version = "1.44.19";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-DguaAAXULPMmesBJuRNTcMoiFkmVZVu9RK3P6rD3oeo=";
+    hash = "sha256-ISg6/4Rg1yw6eRJZm6TGvgRbfW+Ziaf0NF3E9wqSuUc=";
   };
 
   build-system = [ setuptools ];
