From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvizio: 0.1.63 -> 0.1.64
Date: Mon, 19 Jan 2026 15:12:52 +0000
Message-ID: <481656.patch.f1d091d832aa@nixpkgs.nixlore.dev>
In-Reply-To: <481656@nixpkgs.nixlore.dev>
References: <481656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481656/commits/f1d091d832aa323d15c970237cd55ce6828af07b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvizio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvizio/default.nix b/pkgs/development/python-modules/pyvizio/default.nix
index 765d24bf70cb..1ec483044d8b 100644
--- a/pkgs/development/python-modules/pyvizio/default.nix
+++ b/pkgs/development/python-modules/pyvizio/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvizio";
-  version = "0.1.63";
+  version = "0.1.64";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-bRdxIqU3euzrtMvD00nPxOD69VWP2vkGZHxUe3O/YP8=";
+    hash = "sha256-P31vxmpaaPYxpKZPXoXDmNi4iNycTJdlXLGa7XjRLeY=";
   };
 
   build-system = [ setuptools ];
