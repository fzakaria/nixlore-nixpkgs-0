From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usblog: 0.4.0 -> 0.4.1
Date: Sat, 05 Dec 2026 00:36:35 +0000
Message-ID: <597735.patch.27663f2ce8ae@nixpkgs.nixlore.dev>
In-Reply-To: <597735@nixpkgs.nixlore.dev>
References: <597735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597735/commits/27663f2ce8aeac532f30c3ddf038d9db0650db02
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inradii/usblog/compare/0.4.0...0.4.1

Changelog: https://github.com/inradii/usblog/releases/tag/0.4.1
---
 pkgs/by-name/us/usblog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usblog/package.nix b/pkgs/by-name/us/usblog/package.nix
index 3f873590af8c..501d88034043 100644
--- a/pkgs/by-name/us/usblog/package.nix
+++ b/pkgs/by-name/us/usblog/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "usblog";
-  version = "0.4.0";
+  version = "0.4.1";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "inradii";
     repo = "usblog";
     tag = finalAttrs.version;
-    hash = "sha256-lCB6q2GDGTTUCUA1rjBVgCupCHcBb4VGRi2DDewAwrQ=";
+    hash = "sha256-Qfl6vXpSA+WLP7Lj0k9zz42LZJLGLpbgEEClvkc2AJI=";
   };
 
-  cargoHash = "sha256-OwGCNo+lWM+YObyNu04Q36fKHYmwCcsd7I3nlg0eDU8=";
+  cargoHash = "sha256-0YGKs4Dsltn7aEzN0Z4R55JD8rT+gHBUYujHpiCvG1E=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
