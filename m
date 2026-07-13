From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.setuptools-rust: 1.12.0 -> 1.13.0
Date: Mon, 13 Jul 2026 09:36:18 +0000
Message-ID: <541370.patch.00f4abe0876b@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/00f4abe0876be63a420fb84bd2f4cdbfb749a683
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PyO3/setuptools-rust/releases/tag/v1.13.0
---
 pkgs/development/python-modules/setuptools-rust/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
index a13c0e7be526..71e2bda6fd30 100644
--- a/pkgs/development/python-modules/setuptools-rust/default.nix
+++ b/pkgs/development/python-modules/setuptools-rust/default.nix
@@ -17,13 +17,13 @@
 }:
 buildPythonPackage rec {
   pname = "setuptools-rust";
-  version = "1.12.0";
+  version = "1.13.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "setuptools_rust";
     inherit version;
-    hash = "sha256-2UqT8Ml3UcFwFFZfB73DJL7kXTls0buoPY56+SuUXww=";
+    hash = "sha256-8q/PS67uaJkQzknPqKrU4IzOcvQXRJvMMokbhmT9xyY=";
   };
 
   build-system = [
