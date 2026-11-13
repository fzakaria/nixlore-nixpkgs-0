From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radian: 0.7.1 -> 0.8.0
Date: Fri, 13 Nov 2026 07:48:29 +0000
Message-ID: <587550.patch.533107459a15@nixpkgs.nixlore.dev>
In-Reply-To: <587550@nixpkgs.nixlore.dev>
References: <587550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587550/commits/533107459a15c8a6127b980f0db3f5d18bf8e1d4
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radian/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radian/package.nix b/pkgs/by-name/ra/radian/package.nix
index 5f3e8649fb2d..afd110e6b212 100644
--- a/pkgs/by-name/ra/radian/package.nix
+++ b/pkgs/by-name/ra/radian/package.nix
@@ -10,7 +10,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "radian";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "randy3k";
     repo = "radian";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M7NyL0arkM9VNnOf65Dt3ITWCmiwmXWwLGXc0/Td+iw=";
+    hash = "sha256-UgAMyn0mqMPH2qr2JXyJXLtp8i4PNnSIhwmToWtPF/k=";
   };
 
   build-system = with python3Packages; [
