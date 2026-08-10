From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xstatic-font-awesome: format to pyproject
Date: Mon, 10 Aug 2026 01:37:14 +0000
Message-ID: <550969.patch.afeec6f6f2a1@nixpkgs.nixlore.dev>
In-Reply-To: <550969@nixpkgs.nixlore.dev>
References: <550969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550969/commits/afeec6f6f2a1fbab8d33cee9f66993433586ba21
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../development/python-modules/xstatic-font-awesome/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-font-awesome/default.nix b/pkgs/development/python-modules/xstatic-font-awesome/default.nix
index 915c3c0cce80..93fbe8c1b45c 100644
--- a/pkgs/development/python-modules/xstatic-font-awesome/default.nix
+++ b/pkgs/development/python-modules/xstatic-font-awesome/default.nix
@@ -8,7 +8,7 @@
 buildPythonPackage rec {
   pname = "xstatic-font-awesome";
   version = "6.2.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "XStatic-Font-Awesome";
