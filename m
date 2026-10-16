From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.alibabacloud-sas20181203: 10.2.1 -> 10.3.1
Date: Fri, 16 Oct 2026 19:44:53 +0000
Message-ID: <574956.patch.531e5df8165e@nixpkgs.nixlore.dev>
In-Reply-To: <574956@nixpkgs.nixlore.dev>
References: <574956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574956/commits/531e5df8165e9e04f8550b7fe46a63f6e2b8d49a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sas20181203/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
index c564cbaad9b3..3e63bb2312e1 100644
--- a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sas20181203";
-  version = "10.2.1";
+  version = "10.3.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_sas20181203";
     inherit (finalAttrs) version;
-    hash = "sha256-0zHDaDxNsOv6zui31e1dcRd3XQ0cAyh0KKnRYJD1KBM=";
+    hash = "sha256-EvAXpMP0jYFqO0Os2yI1VYiL3F62J/pkOuVWrgKA80k=";
   };
 
   build-system = [ setuptools ];
