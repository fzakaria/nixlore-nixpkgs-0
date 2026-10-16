From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hiredis: 3.4.2 -> 3.5.0
Date: Fri, 16 Oct 2026 06:24:11 +0000
Message-ID: <574720.patch.4d91f9ace289@nixpkgs.nixlore.dev>
In-Reply-To: <574720@nixpkgs.nixlore.dev>
References: <574720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574720/commits/4d91f9ace2890231d4d6b469bd75ebb0ecedc6ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hiredis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hiredis/default.nix b/pkgs/development/python-modules/hiredis/default.nix
index faa8534192fc..111222fc60f4 100644
--- a/pkgs/development/python-modules/hiredis/default.nix
+++ b/pkgs/development/python-modules/hiredis/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hiredis";
-  version = "3.4.2";
+  version = "3.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     repo = "hiredis-py";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-eQvSEjJpswQthTLlhazypo+Q6AtXaTlgOmo4SfVkE7U=";
+    hash = "sha256-D6w9c9HQwET26YUQy737GZoKYyuQFc2JXt63wQb17QY=";
   };
 
   build-system = [ setuptools ];
