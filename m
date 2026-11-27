From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moyopy: 0.22.0 -> 0.22.2
Date: Fri, 27 Nov 2026 16:38:14 +0000
Message-ID: <594256.patch.64027749b7aa@nixpkgs.nixlore.dev>
In-Reply-To: <594256@nixpkgs.nixlore.dev>
References: <594256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594256/commits/64027749b7aa52c0a08328b4d13b8eb3cfd30afc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moyopy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/moyopy/default.nix b/pkgs/development/python-modules/moyopy/default.nix
index b1e123852d95..06bb76f05e5c 100644
--- a/pkgs/development/python-modules/moyopy/default.nix
+++ b/pkgs/development/python-modules/moyopy/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "moyopy";
-  version = "0.22.0";
+  version = "0.22.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spglib";
     repo = "moyo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kv46GgaYspyyO60TAP0san8nCN9HRTaOwyf17fjSXGY=";
+    hash = "sha256-w0uMZS3TNhxmuuocQrDMRlVdmDhv+F/425xFeR2aN9g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/moyopy";
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
       sourceRoot
       cargoRoot
       ;
-    hash = "sha256-bZxbLd0KBd/iIkMcMC8CgPhNSwWlzMkEDBghJcgt5NE=";
+    hash = "sha256-kUU/LPEQ4rpZSRWuPuJYqNbxaGn2DEx3CbM4KOcFhX0=";
   };
 
   build-system = [
