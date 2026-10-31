From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxisf: 0.2.14 -> 0.2.15
Date: Sat, 31 Oct 2026 01:43:59 +0000
Message-ID: <581223.patch.a25b97528c3d@nixpkgs.nixlore.dev>
In-Reply-To: <581223@nixpkgs.nixlore.dev>
References: <581223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581223/commits/a25b97528c3d79b22cce8f744755bf108356cd37
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitea.nouspiro.space/nou/libXISF/releases/tag/v0.2.15
---
 pkgs/by-name/li/libxisf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxisf/package.nix b/pkgs/by-name/li/libxisf/package.nix
index ded74f5ca87b..11486b026c07 100644
--- a/pkgs/by-name/li/libxisf/package.nix
+++ b/pkgs/by-name/li/libxisf/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxisf";
-  version = "0.2.14";
+  version = "0.2.15";
 
   src = fetchFromGitea {
     domain = "gitea.nouspiro.space";
     owner = "nou";
     repo = "libXISF";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-t7QnXLJ2Btimjyq+KiYL1YGLllpCDilknX1xq4ka5YQ=";
+    hash = "sha256-TNud3xsGu9lJTfYYp3w3Y0MXH8CxXhOZ3Dp+5UoILak=";
   };
 
   patches = [
