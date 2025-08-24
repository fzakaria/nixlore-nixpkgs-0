From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-odoo: 3.3 -> 3.3.1
Date: Sun, 24 Aug 2025 19:34:35 +0000
Message-ID: <436558.patch.ad56eae95821@nixpkgs.nixlore.dev>
In-Reply-To: <436558@nixpkgs.nixlore.dev>
References: <436558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436558/commits/ad56eae95821f8ae8d5262d44b3bbfa8e511bc4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools-odoo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-odoo/default.nix b/pkgs/development/python-modules/setuptools-odoo/default.nix
index 710b70625005..eea6e2bc4d39 100644
--- a/pkgs/development/python-modules/setuptools-odoo/default.nix
+++ b/pkgs/development/python-modules/setuptools-odoo/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "setuptools-odoo";
-  version = "3.3";
+  version = "3.3.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "acsone";
     repo = "setuptools-odoo";
     tag = version;
-    hash = "sha256-38YlkDH/PuJ1yvQ43OYmdnRd1SGJULv6fC/+fitLDJ8=";
+    hash = "sha256-fTXc3ICJ1VKno1PYBVMhXr5u7awhahLdOuDJ/8czPtA=";
   };
 
   nativeBuildInputs = [ distutils ];
