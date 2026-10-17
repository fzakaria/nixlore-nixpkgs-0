From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glance: 0.8.6 -> 0.8.7
Date: Sat, 17 Oct 2026 14:33:12 +0000
Message-ID: <575285.patch.90dd8eab3c27@nixpkgs.nixlore.dev>
In-Reply-To: <575285@nixpkgs.nixlore.dev>
References: <575285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575285/commits/90dd8eab3c2736e4599286ba4de230c108b4259a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/glanceapp/glance/releases/tag/v0.8.7
Diff: https://github.com/glanceapp/glance/compare/v0.8.6...v0.8.7

(cherry picked from commit 0b99a5b1a5c625e00f6a71d5d9078b2dc436201e)
---
 pkgs/by-name/gl/glance/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glance/package.nix b/pkgs/by-name/gl/glance/package.nix
index 1ec486b75fcf..0fc564598d72 100644
--- a/pkgs/by-name/gl/glance/package.nix
+++ b/pkgs/by-name/gl/glance/package.nix
@@ -9,13 +9,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "glance";
-  version = "0.8.6";
+  version = "0.8.7";
 
   src = fetchFromGitHub {
     owner = "glanceapp";
     repo = "glance";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qwDinEolS5YdWOmMjrDyEPM1yjXKg1ixeTgeFB6Bgsc=";
+    hash = "sha256-M6HTqZOx0wH34r6NHC/j1u3XaVnAVAui4Zz/If8AuOI=";
   };
 
   vendorHash = "sha256-LDrwxkWKNPWUiJOG3NAOquWstdYX88KiOe2LO42WliA=";
