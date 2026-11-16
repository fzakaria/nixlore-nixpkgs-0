From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.succulent: 0.4.5 -> 0.5.1
Date: Mon, 16 Nov 2026 04:55:37 +0000
Message-ID: <588895.patch.3f86bd8a17a0@nixpkgs.nixlore.dev>
In-Reply-To: <588895@nixpkgs.nixlore.dev>
References: <588895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588895/commits/3f86bd8a17a09b3b3d166c8ac6dd9c2b1fdadf91
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/succulent/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/succulent/default.nix b/pkgs/development/python-modules/succulent/default.nix
index ed5b3a13f555..b992cf250ae3 100644
--- a/pkgs/development/python-modules/succulent/default.nix
+++ b/pkgs/development/python-modules/succulent/default.nix
@@ -13,20 +13,18 @@
 
 buildPythonPackage rec {
   pname = "succulent";
-  version = "0.4.5";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firefly-cpp";
     repo = "succulent";
     tag = version;
-    hash = "sha256-hoGYpXIrJYT+EZa0iWPDTv+5D4Egdzw4IzCA6rntyvU=";
+    hash = "sha256-gA+hIwHMdrCl48gAxXc5T8BaLciaUB6Z0uL+nRMTubc=";
   };
 
   pythonRelaxDeps = [
-    "flask"
-    "lxml"
-    "numpy"
+    "pandas"
   ];
 
   build-system = [
