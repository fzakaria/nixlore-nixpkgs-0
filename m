From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.gpytorch: relax mpmath
Date: Thu, 21 May 2026 10:44:53 +0000
Message-ID: <522614.patch.5476d3d39818@nixpkgs.nixlore.dev>
In-Reply-To: <522614@nixpkgs.nixlore.dev>
References: <522614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522614/commits/5476d3d39818b406788baf554ffb66600c12a583
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpytorch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gpytorch/default.nix b/pkgs/development/python-modules/gpytorch/default.nix
index a6cacfc63e87..a2256c02a1ce 100644
--- a/pkgs/development/python-modules/gpytorch/default.nix
+++ b/pkgs/development/python-modules/gpytorch/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-1CavS+qrV8YqnsT87GjmJV2LOtvExFYQE5YpYZEw9ts=";
   };
 
+  pythonRelaxDeps = [ "mpmath" ];
+
   build-system = [
     setuptools
     setuptools-scm
