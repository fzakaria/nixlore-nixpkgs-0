From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-sas20181203: 12.0.0 -> 12.0.1
Date: Thu, 03 Dec 2026 08:54:17 +0000
Message-ID: <596995.patch.1cdb66b2f2a8@nixpkgs.nixlore.dev>
In-Reply-To: <596995@nixpkgs.nixlore.dev>
References: <596995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596995/commits/1cdb66b2f2a8685c19982a730800e6104fa81081
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sas20181203/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
index 26dd830ff0fd..d734318f84f3 100644
--- a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sas20181203";
-  version = "12.0.0";
+  version = "12.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_sas20181203";
     inherit (finalAttrs) version;
-    hash = "sha256-GW5LShTD45ilF+08bVpLo+DvMLAlLUzNaKTzWYk2Y2U=";
+    hash = "sha256-wSmm/w9VjnTRXHqd+OmwdJuby1FRfVD4tbUlaQ9P7vY=";
   };
 
   build-system = [ setuptools ];
