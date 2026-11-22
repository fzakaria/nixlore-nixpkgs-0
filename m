From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py2bit: 1.0.1 -> 1.0.2
Date: Sun, 22 Nov 2026 20:57:11 +0000
Message-ID: <591845.patch.dbba80eae3cf@nixpkgs.nixlore.dev>
In-Reply-To: <591845@nixpkgs.nixlore.dev>
References: <591845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591845/commits/dbba80eae3cfb788a2230d3b67e26bce74dd6528
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py2bit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py2bit/default.nix b/pkgs/development/python-modules/py2bit/default.nix
index 83930c28ba96..ce903b2a0cfa 100644
--- a/pkgs/development/python-modules/py2bit/default.nix
+++ b/pkgs/development/python-modules/py2bit/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "py2bit";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-SXL4XrOETN+6Q+tUqzyDSaBTbgPf19sHyo00Ryha0gw=";
+    hash = "sha256-qeuvc0pFn/Ip1qwQmZoGjUgm7NGK3xppihGLm2knhIQ=";
   };
 
   build-system = [
