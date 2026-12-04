From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.svgdigitizer: 0.16.0 -> 0.16.1
Date: Fri, 04 Dec 2026 19:51:54 +0000
Message-ID: <597626.patch.5eafcdde1504@nixpkgs.nixlore.dev>
In-Reply-To: <597626@nixpkgs.nixlore.dev>
References: <597626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597626/commits/5eafcdde15049a40fe940cff57d7d6259aa1aa29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svgdigitizer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
index 8006d4923312..ebf2b73b0d05 100644
--- a/pkgs/development/python-modules/svgdigitizer/default.nix
+++ b/pkgs/development/python-modules/svgdigitizer/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "svgdigitizer";
-  version = "0.16.0";
+  version = "0.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "echemdb";
     repo = "svgdigitizer";
     tag = finalAttrs.version;
-    hash = "sha256-EhUfgaYISkBCybCALgpXFEzAqHRpycGK18V6hjsrGlM=";
+    hash = "sha256-2R9Iy1RU3BcWPDpI+ZqB+l5GGoa9ZednCoTjjaL7Wkg=";
   };
 
   build-system = [
