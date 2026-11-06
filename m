From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plugwise: 1.14.8 -> 1.16.0
Date: Fri, 06 Nov 2026 08:09:39 +0000
Message-ID: <583909.patch.5764ca7f596c@nixpkgs.nixlore.dev>
In-Reply-To: <583909@nixpkgs.nixlore.dev>
References: <583909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583909/commits/5764ca7f596c5175c8cf0df2186f72e74f350b5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plugwise/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plugwise/default.nix b/pkgs/development/python-modules/plugwise/default.nix
index 659bc9183856..ecadcbc9514a 100644
--- a/pkgs/development/python-modules/plugwise/default.nix
+++ b/pkgs/development/python-modules/plugwise/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plugwise";
-  version = "1.14.8";
+  version = "1.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plugwise";
     repo = "python-plugwise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tHORVGW9DNbBi7Ph9rd6hNGmaeQpYOrRA2c6NDGhMlg=";
+    hash = "sha256-SSlSiwzxnLWmOX2DGDFQiSxaG80qPPPzs8peHbTr2sk=";
   };
 
   postPatch = ''
