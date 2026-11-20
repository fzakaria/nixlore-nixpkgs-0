From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fontfeatures: 1.9.0 -> 1.10.2
Date: Fri, 20 Nov 2026 21:20:10 +0000
Message-ID: <591004.patch.4a84d6ff6b0f@nixpkgs.nixlore.dev>
In-Reply-To: <591004@nixpkgs.nixlore.dev>
References: <591004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591004/commits/4a84d6ff6b0f87889084cef281d16c961196029a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fontfeatures/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fontfeatures/default.nix b/pkgs/development/python-modules/fontfeatures/default.nix
index d67e7adcbd18..cf564cc935a8 100644
--- a/pkgs/development/python-modules/fontfeatures/default.nix
+++ b/pkgs/development/python-modules/fontfeatures/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "fontfeatures";
-  version = "1.9.0";
+  version = "1.10.2";
 
   pyproject = true;
   build-system = [ setuptools-scm ];
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "fontfeatures";
     inherit version;
-    hash = "sha256-3PpUgaTXyFcthJrFaQqeUOvDYYFosJeXuRFnFrwp0R8=";
+    hash = "sha256-QC4zli+MkUXmlUvXR8JiCid9Q3purzlmY03EXR1/t8E=";
   };
 
   dependencies = [
