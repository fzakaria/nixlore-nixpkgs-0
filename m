From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cose: 1.0.1 -> 1.1.0
Date: Tue, 26 Aug 2025 15:17:28 +0000
Message-ID: <437147.patch.ea8222d94309@nixpkgs.nixlore.dev>
In-Reply-To: <437147@nixpkgs.nixlore.dev>
References: <437147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437147/commits/ea8222d9430907dba4b46ac317b4d610a72d093c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cose/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cose/default.nix b/pkgs/development/python-modules/cose/default.nix
index 6ddb5676bef6..087dcc6dbfbf 100644
--- a/pkgs/development/python-modules/cose/default.nix
+++ b/pkgs/development/python-modules/cose/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "cose";
-  version = "1.0.1";
+  version = "1.1.0";
 
   format = "pyproject";
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "TimothyClaeys";
     repo = "pycose";
     rev = "v${version}";
-    hash = "sha256-8d6HebWlSKgx7dmOnT7ZZ5mrMfg6mNWhz1hHPv75XF4=";
+    hash = "sha256-HgGGmOvBadLDTAEkUY6aLC7r0aGKGfQv/Zyl8Orh8U0=";
   };
 
   propagatedBuildInputs = [
