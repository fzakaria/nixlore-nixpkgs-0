From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxisf: 0.2.15 -> 0.2.17
Date: Fri, 06 Nov 2026 23:41:12 +0000
Message-ID: <584204.patch.00412e378631@nixpkgs.nixlore.dev>
In-Reply-To: <584204@nixpkgs.nixlore.dev>
References: <584204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584204/commits/00412e378631ee64762809913de477059b33ce0b
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitea.nouspiro.space/nou/libXISF/releases/tag/v0.2.16
https://gitea.nouspiro.space/nou/libXISF/releases/tag/v0.2.17
---
 pkgs/by-name/li/libxisf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxisf/package.nix b/pkgs/by-name/li/libxisf/package.nix
index 11486b026c07..668dd2e2ef61 100644
--- a/pkgs/by-name/li/libxisf/package.nix
+++ b/pkgs/by-name/li/libxisf/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxisf";
-  version = "0.2.15";
+  version = "0.2.17";
 
   src = fetchFromGitea {
     domain = "gitea.nouspiro.space";
     owner = "nou";
     repo = "libXISF";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TNud3xsGu9lJTfYYp3w3Y0MXH8CxXhOZ3Dp+5UoILak=";
+    hash = "sha256-EewSaLiutiuZklOXzGlIWM05LGVZiei/ouUMjRgS9EY=";
   };
 
   patches = [
