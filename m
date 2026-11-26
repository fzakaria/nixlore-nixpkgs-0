From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/93] python3Packages.svgdigitizer: 0.14.5 -> 0.16.0
Date: Thu, 26 Nov 2026 10:36:42 +0000
Message-ID: <593545.patch.3a58ed226ade@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/3a58ed226aded17d815cb61ad997c17d51f93e4e
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svgdigitizer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
index 978abd15e12a..8006d4923312 100644
--- a/pkgs/development/python-modules/svgdigitizer/default.nix
+++ b/pkgs/development/python-modules/svgdigitizer/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "svgdigitizer";
-  version = "0.14.5";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "echemdb";
     repo = "svgdigitizer";
     tag = finalAttrs.version;
-    hash = "sha256-7a+IY3bxZI3DpkyUx4TQeDNBz80LhfK4s70Bl94liM0=";
+    hash = "sha256-EhUfgaYISkBCybCALgpXFEzAqHRpycGK18V6hjsrGlM=";
   };
 
   build-system = [
