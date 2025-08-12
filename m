From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.colormath2: use pytest7 to fix test execution
Date: Tue, 12 Aug 2025 00:14:09 +0000
Message-ID: <432955.patch.bfb2d2f3d92f@nixpkgs.nixlore.dev>
In-Reply-To: <432955@nixpkgs.nixlore.dev>
References: <432955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432955/commits/bfb2d2f3d92f47c60126087dfd23a8698e1e2b06
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colormath2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colormath2/default.nix b/pkgs/development/python-modules/colormath2/default.nix
index 30f081f8cb62..e4175a62e6b4 100644
--- a/pkgs/development/python-modules/colormath2/default.nix
+++ b/pkgs/development/python-modules/colormath2/default.nix
@@ -5,7 +5,7 @@
   setuptools,
   networkx,
   numpy,
-  pytestCheckHook,
+  pytest7CheckHook,
 }:
 
 buildPythonPackage rec {
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     numpy
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytest7CheckHook ];
 
   pythonImportsCheck = [ "colormath2" ];
 
