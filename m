From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsbeautifier: 1.15.4 -> 2.0.3
Date: Sun, 19 Jul 2026 13:48:32 +0000
Message-ID: <543517.patch.b4ff22af6f06@nixpkgs.nixlore.dev>
In-Reply-To: <543517@nixpkgs.nixlore.dev>
References: <543517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543517/commits/b4ff22af6f06c45492f934a23377fe95fc3f078c
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsbeautifier/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/jsbeautifier/default.nix b/pkgs/development/python-modules/jsbeautifier/default.nix
index ea43e25bc41a..a4bbe47ae31e 100644
--- a/pkgs/development/python-modules/jsbeautifier/default.nix
+++ b/pkgs/development/python-modules/jsbeautifier/default.nix
@@ -4,24 +4,24 @@
   buildPythonPackage,
   editorconfig,
   pytestCheckHook,
-  six,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "jsbeautifier";
-  version = "1.15.4";
+  version = "2.0.3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-W7GNnvuTMdglc1+8U2DujxqsXlJ4AEKAOUOqf4VPdZI=";
+    pname = "jsbeautifier";
+    inherit (finalAttrs) version;
+    hash = "sha256-lXnU6duqADg/Pv3/TJjIFAu4W6MZOY6Ll82ronq9a6M=";
   };
 
   build-system = [ setuptools ];
   dependencies = [
     editorconfig
-    six
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
