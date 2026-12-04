From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.boto3-stubs: 1.44.16 -> 1.44.18
Date: Fri, 04 Dec 2026 07:53:10 +0000
Message-ID: <597387.patch.415db878d2e6@nixpkgs.nixlore.dev>
In-Reply-To: <597387@nixpkgs.nixlore.dev>
References: <597387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597387/commits/415db878d2e6e0d8beede24f9af8d560685471bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index a6e4c5015a65..6a384d0b25e8 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.16";
+  version = "1.44.18";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-AQrmLBKChZcQf7u2wL+upfBwquriBsjidz8rm/vND5k=";
+    hash = "sha256-DguaAAXULPMmesBJuRNTcMoiFkmVZVu9RK3P6rD3oeo=";
   };
 
   build-system = [ setuptools ];
