From: "emz" <307707176+emzbtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glance: 0.8.6 -> 0.8.7
Date: Sat, 17 Oct 2026 12:45:01 +0000
Message-ID: <575239.patch.29040e5b16cc@nixpkgs.nixlore.dev>
In-Reply-To: <575239@nixpkgs.nixlore.dev>
References: <575239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575239/commits/29040e5b16cc0e1edf8160669cd3fe0c04443e9d
X-GitHub-Login: emzbtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/glanceapp/glance/compare/v0.8.6...v0.8.7

Changelog: https://github.com/glanceapp/glance/releases/tag/v0.8.7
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
