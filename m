From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oci: 2.160.0 -> 2.160.2
Date: Tue, 23 Sep 2025 17:15:24 +0000
Message-ID: <445586.patch.d177d251a6f5@nixpkgs.nixlore.dev>
In-Reply-To: <445586@nixpkgs.nixlore.dev>
References: <445586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445586/commits/d177d251a6f55f6623fa414a8f2826f09376bb53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oci/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index b03cfe7928ea..650bab594038 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "oci";
-  version = "2.160.0";
+  version = "2.160.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-python-sdk";
     tag = "v${version}";
-    hash = "sha256-zd1uDjq4gnAfJlrGzYkvNVs+C5iRLQ4jQUPi+IGboMg=";
+    hash = "sha256-+O3C6We3Awg8zsrfGXhMyLRxnKdRKxFiR72uDSe1WTM=";
   };
 
   pythonRelaxDeps = [
