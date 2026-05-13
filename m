From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyradio: 0.9.3.11.30 -> 0.9.3.11.31
Date: Wed, 13 May 2026 09:52:15 +0000
Message-ID: <519737.patch.22abfb08e266@nixpkgs.nixlore.dev>
In-Reply-To: <519737@nixpkgs.nixlore.dev>
References: <519737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519737/commits/22abfb08e2668e7efc9dbde0b7b47101bee233ab
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/coderholic/pyradio/releases/tag/0.9.3.11.31
Diff:
https://github.com/coderholic/pyradio/compare/0.9.3.11.30...0.9.3.11.31
---
 pkgs/by-name/py/pyradio/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyradio/package.nix b/pkgs/by-name/py/pyradio/package.nix
index c50a251d5a4c..1bb120b6d112 100644
--- a/pkgs/by-name/py/pyradio/package.nix
+++ b/pkgs/by-name/py/pyradio/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyradio";
-  version = "0.9.3.11.30";
+  version = "0.9.3.11.31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coderholic";
     repo = "pyradio";
     tag = finalAttrs.version;
-    hash = "sha256-b4Euo9rD/A7PjROOaigx2ITel1uA7fa6S6bNi76FeUw=";
+    hash = "sha256-DZ/HffM53uBYpucIq9UEIIzkIeF/WxXCnC1tB++LD9c=";
   };
 
   nativeBuildInputs = [
@@ -28,6 +28,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     netifaces
     psutil
     python-dateutil
+    rapidfuzz
     requests
     rich
   ];
