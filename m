From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/59] python3Packages.polygraphy: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:51 +0000
Message-ID: <584769.patch.9a01921af188@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/9a01921af18801d02dbc837000a3e13680a7358a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/polygraphy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/polygraphy/default.nix b/pkgs/development/python-modules/polygraphy/default.nix
index f2105c779629..2d259874a0d0 100644
--- a/pkgs/development/python-modules/polygraphy/default.nix
+++ b/pkgs/development/python-modules/polygraphy/default.nix
@@ -30,7 +30,6 @@ buildPythonPackage (finalAttrs: {
   # change. It also fails where cudaPackages uses an older TensorRT, such as with Jetson capabilities.
   version = "0.53.6";
   pyproject = true;
-  __structuredAttrs = true;
 
   # cudaPackages.tensorrt-samples's source, the TensorRT OSS release of cudaPackages.tensorrt, so that Nixpkgs has one
   # TensorRT OSS tree
