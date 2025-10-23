From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.botocore-stubs: 1.40.73 -> 1.40.74
Date: Thu, 23 Oct 2025 19:59:21 +0000
Message-ID: <455010.patch.2745c9237e55@nixpkgs.nixlore.dev>
In-Reply-To: <455010@nixpkgs.nixlore.dev>
References: <455010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455010/commits/2745c9237e55ff2f7dba428d4818a4dc25d2f459
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index ae2b40a8a998..703da536cb77 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "botocore-stubs";
-  version = "1.40.73";
+  version = "1.40.74";
   pyproject = true;
 
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit version;
-    hash = "sha256-i9UrmWP3DR0q4Z3CMy0X1K2oqlnBbHnDsq/LwUBdryw=";
+    hash = "sha256-CIslnEUAEn7MM9TN6nhdUOADWyRWp5TqqCzlLLOHEQc=";
   };
 
   nativeBuildInputs = [ setuptools ];
