From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xnviewmp: 1.9.0 -> 1.9.3
Date: Thu, 28 Aug 2025 08:25:47 +0000
Message-ID: <437835.patch.e2b52d9f2ad5@nixpkgs.nixlore.dev>
In-Reply-To: <437835@nixpkgs.nixlore.dev>
References: <437835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437835/commits/e2b52d9f2ad5ddf61ce44e26c30958385363ee0c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.xnview.com/mantisbt/changelog_page.php
---
 pkgs/by-name/xn/xnviewmp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xn/xnviewmp/package.nix b/pkgs/by-name/xn/xnviewmp/package.nix
index 6a9f862f991b..e0c53a0a50bc 100644
--- a/pkgs/by-name/xn/xnviewmp/package.nix
+++ b/pkgs/by-name/xn/xnviewmp/package.nix
@@ -20,16 +20,16 @@ let
         };
       }
       ''
-        convert $src $out
+        magick $src -resize 512x512 $out
       '';
 in
 appimageTools.wrapType2 rec {
   pname = "xnviewmp";
-  version = "1.9.0";
+  version = "1.9.3";
 
   src = fetchurl {
     url = "https://download.xnview.com/old_versions/XnView_MP/XnView_MP-${version}.glibc2.17-x86_64.AppImage";
-    hash = "sha256-lj6yLxg6VsNq4/3nZG8QuYYL+N+XRlpaN1Lmi307b8Q=";
+    hash = "sha256-Aai88JrjStkUVYCb1up662jyqBo+vmj+nu/i2vBe8XI=";
   };
 
   nativeBuildInputs = [
