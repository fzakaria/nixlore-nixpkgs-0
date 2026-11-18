From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usblog: 0.3.0 -> 0.4.0
Date: Wed, 18 Nov 2026 01:24:40 +0000
Message-ID: <589714.patch.cd6497085884@nixpkgs.nixlore.dev>
In-Reply-To: <589714@nixpkgs.nixlore.dev>
References: <589714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589714/commits/cd6497085884e485d656a512e467e98f3a6f2452
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inradii/usblog/compare/0.3.0...0.4.0

Changelog: https://github.com/inradii/usblog/releases/tag/0.4.0
---
 pkgs/by-name/us/usblog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/us/usblog/package.nix b/pkgs/by-name/us/usblog/package.nix
index 6b49ca312818..3f873590af8c 100644
--- a/pkgs/by-name/us/usblog/package.nix
+++ b/pkgs/by-name/us/usblog/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "usblog";
-  version = "0.3.0";
+  version = "0.4.0";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "inradii";
     repo = "usblog";
     tag = finalAttrs.version;
-    hash = "sha256-Ddkd6ViHrtmAwtUuhKBF3kNAARYS4935LqfkZhoeQP8=";
+    hash = "sha256-lCB6q2GDGTTUCUA1rjBVgCupCHcBb4VGRi2DDewAwrQ=";
   };
 
   cargoHash = "sha256-OwGCNo+lWM+YObyNu04Q36fKHYmwCcsd7I3nlg0eDU8=";
