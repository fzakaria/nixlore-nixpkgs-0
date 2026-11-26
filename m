From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dwdwfsapi: 1.1.0 -> 1.2.0
Date: Thu, 26 Nov 2026 07:39:58 +0000
Message-ID: <593475.patch.e061b9f16c8e@nixpkgs.nixlore.dev>
In-Reply-To: <593475@nixpkgs.nixlore.dev>
References: <593475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593475/commits/e061b9f16c8ee0657e99d55342bfabfefeaff4f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dwdwfsapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dwdwfsapi/default.nix b/pkgs/development/python-modules/dwdwfsapi/default.nix
index baaab20bc95d..32543d936501 100644
--- a/pkgs/development/python-modules/dwdwfsapi/default.nix
+++ b/pkgs/development/python-modules/dwdwfsapi/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "dwdwfsapi";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7dIVD+4MiYtsjAM5j67MlbiUN2Q5DpK6bUU0ZuHN2rk=";
+    hash = "sha256-Xj1SUPmtZ773+trXkdvZK+uUF1+wmUnMlRltsCmhtCM=";
   };
 
   build-system = [ hatchling ];
