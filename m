From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moyopy: 0.22.2 -> 0.22.3
Date: Mon, 07 Dec 2026 16:38:28 +0000
Message-ID: <598824.patch.d9ba590af0a9@nixpkgs.nixlore.dev>
In-Reply-To: <598824@nixpkgs.nixlore.dev>
References: <598824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598824/commits/d9ba590af0a9f474aa4c977aad585b1ae816ece5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moyopy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/moyopy/default.nix b/pkgs/development/python-modules/moyopy/default.nix
index 06bb76f05e5c..655222511c37 100644
--- a/pkgs/development/python-modules/moyopy/default.nix
+++ b/pkgs/development/python-modules/moyopy/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "moyopy";
-  version = "0.22.2";
+  version = "0.22.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spglib";
     repo = "moyo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w0uMZS3TNhxmuuocQrDMRlVdmDhv+F/425xFeR2aN9g=";
+    hash = "sha256-PE5wpza+wbKIxz8mUI7NLtN4ziYAQ9XnEdc2pAZ8+o4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/moyopy";
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
       sourceRoot
       cargoRoot
       ;
-    hash = "sha256-kUU/LPEQ4rpZSRWuPuJYqNbxaGn2DEx3CbM4KOcFhX0=";
+    hash = "sha256-IXmngnpyA9j+9LsKAUIMByW/VTiizq0ahUNPI0W1SRQ=";
   };
 
   build-system = [
