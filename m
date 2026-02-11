From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-odoo: 3.3.1 -> 3.3.2
Date: Wed, 11 Feb 2026 06:50:12 +0000
Message-ID: <489336.patch.cd5890889c73@nixpkgs.nixlore.dev>
In-Reply-To: <489336@nixpkgs.nixlore.dev>
References: <489336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489336/commits/cd5890889c73fbb4fdb1bd6c413bd511b76235b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools-odoo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-odoo/default.nix b/pkgs/development/python-modules/setuptools-odoo/default.nix
index b2cb49f1b054..025626b1ef64 100644
--- a/pkgs/development/python-modules/setuptools-odoo/default.nix
+++ b/pkgs/development/python-modules/setuptools-odoo/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "setuptools-odoo";
-  version = "3.3.1";
+  version = "3.3.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "acsone";
     repo = "setuptools-odoo";
     tag = version;
-    hash = "sha256-fTXc3ICJ1VKno1PYBVMhXr5u7awhahLdOuDJ/8czPtA=";
+    hash = "sha256-cGvE/AioSX2R74dsElx4eb2Rp5irA65w/gBE6DFaUiI=";
   };
 
   nativeBuildInputs = [ distutils ];
