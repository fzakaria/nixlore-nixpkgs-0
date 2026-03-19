From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trytond: 7.8.3 -> 7.8.7
Date: Thu, 19 Mar 2026 00:49:42 +0000
Message-ID: <501184.patch.cce6fee0b717@nixpkgs.nixlore.dev>
In-Reply-To: <501184@nixpkgs.nixlore.dev>
References: <501184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501184/commits/cce6fee0b717b6caacc01a26837e8d5a4b2946a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trytond/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trytond/default.nix b/pkgs/development/python-modules/trytond/default.nix
index e3dfe613033d..ac5e1491aa18 100644
--- a/pkgs/development/python-modules/trytond/default.nix
+++ b/pkgs/development/python-modules/trytond/default.nix
@@ -29,12 +29,12 @@
 
 buildPythonPackage rec {
   pname = "trytond";
-  version = "7.8.3";
+  version = "7.8.7";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9X7/+cP4rKUJcfj3wa3ONyMkpXaHz36hrIZxeGvOpp4=";
+    hash = "sha256-f+5nIDfykYvnvKdcapOUkDap5IxKoPaux+u6HQtybTY=";
   };
 
   build-system = [ setuptools ];
