From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sphinx-gallery: 0.21.0 -> 0.22.0
Date: Tue, 15 Sep 2026 19:11:20 +0000
Message-ID: <563663.patch.922d11a20c44@nixpkgs.nixlore.dev>
In-Reply-To: <563663@nixpkgs.nixlore.dev>
References: <563663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563663/commits/922d11a20c44ce70cf6ca357ffe51d5c7f4e7bac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-gallery/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-gallery/default.nix b/pkgs/development/python-modules/sphinx-gallery/default.nix
index 357ad1e3d6ff..9f0f77e5dc1c 100644
--- a/pkgs/development/python-modules/sphinx-gallery/default.nix
+++ b/pkgs/development/python-modules/sphinx-gallery/default.nix
@@ -40,7 +40,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sphinx-gallery";
-  version = "0.21.0";
+  version = "0.22.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     owner = "sphinx-gallery";
     repo = "sphinx-gallery";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eWU2xNnguyXi2AZ/PpBp0Pv3IsgL9wQMyPuQpNbn9cY=";
+    hash = "sha256-Uxxt0eD8c3YoptUgWVHlr1VIp5zlEWh5pPiv7RhqnHc=";
   };
 
   build-system = [
