From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqltrie: 0.11.3 -> 0.12.0
Date: Mon, 30 Nov 2026 17:08:11 +0000
Message-ID: <595672.patch.d6e9a7ff9064@nixpkgs.nixlore.dev>
In-Reply-To: <595672@nixpkgs.nixlore.dev>
References: <595672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595672/commits/d6e9a7ff90648ef1908fd8bb986a58fe914e0a79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqltrie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqltrie/default.nix b/pkgs/development/python-modules/sqltrie/default.nix
index 2cf7eec53565..b53087459d7d 100644
--- a/pkgs/development/python-modules/sqltrie/default.nix
+++ b/pkgs/development/python-modules/sqltrie/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "sqltrie";
-  version = "0.11.3";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "treeverse";
     repo = "sqltrie";
     tag = version;
-    hash = "sha256-sBu82SDOBqlQLONYgQ4eCw6MVFsLIs5/LfevP4cUDTo=";
+    hash = "sha256-9o/aBlCaOIJOqtRQp0j4CkYT3iTbnUPYxl5xvohG/jk=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
