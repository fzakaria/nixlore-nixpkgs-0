From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.alibabacloud-sas20181203: 10.1.0 -> 10.1.2
Date: Fri, 04 Sep 2026 23:57:37 +0000
Message-ID: <560044.patch.c57b1e49066e@nixpkgs.nixlore.dev>
In-Reply-To: <560044@nixpkgs.nixlore.dev>
References: <560044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560044/commits/c57b1e49066e84e2d385cccb53ab55fb591d933b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sas20181203/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
index 65c60c4feb3b..9b53ad0aa4ef 100644
--- a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sas20181203";
-  version = "10.1.0";
+  version = "10.1.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_sas20181203";
     inherit (finalAttrs) version;
-    hash = "sha256-P2S5K15GHzXHgP9krkx51aI2xVwehttmdYL8BN88vQs=";
+    hash = "sha256-mJ/OOHLnui7HJx8f7rlWB+NeFy55ZyCHoP1KIBt8nVk=";
   };
 
   build-system = [ setuptools ];
