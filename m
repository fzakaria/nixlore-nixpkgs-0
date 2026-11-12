From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fractal: 14.1 -> 14.3
Date: Thu, 12 Nov 2026 20:36:12 +0000
Message-ID: <587364.patch.c818e7849e3e@nixpkgs.nixlore.dev>
In-Reply-To: <587364@nixpkgs.nixlore.dev>
References: <587364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587364/commits/c818e7849e3e296863760045120097c8c7fd3117
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/fractal/-/compare/14.1...14.3

Changelog: https://gitlab.gnome.org/World/fractal/-/releases/14.3
---
 pkgs/by-name/fr/fractal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
index 053eda4000a6..0daa6aec8184 100644
--- a/pkgs/by-name/fr/fractal/package.nix
+++ b/pkgs/by-name/fr/fractal/package.nix
@@ -34,7 +34,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fractal";
-  version = "14.1";
+  version = "14.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -44,12 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "World";
     repo = "fractal";
     tag = finalAttrs.version;
-    hash = "sha256-GQdEa5JHXkpQdKcnzT4udZ0Cr4eJv4zoB7sknWnuGCI=";
+    hash = "sha256-AHksQ+DXIf/wFj/K24xbiT5Qr6tbzRHOLnCDMlAbTC0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-y3osmwhrB9x2s9V8L9qI1qs2fv2ygynq+mS+cA/KIyA=";
+    hash = "sha256-wRTXNnM8NscEjNbO7sXaO8LM1u2iuDYUtVuot7csBcg=";
   };
 
   patches = [
