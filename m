From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyxxd: fix license
Date: Fri, 21 Aug 2026 16:16:43 +0000
Message-ID: <555126.patch.d1ac498b2cdf@nixpkgs.nixlore.dev>
In-Reply-To: <555126@nixpkgs.nixlore.dev>
References: <555126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555126/commits/d1ac498b2cdf63ea54beab0f77823bebc88ef45b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actully the `X11` variant of `MIT` and not the regular `MIT` also made it `OR`
---
 pkgs/by-name/ti/tinyxxd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
index 2c0cc51b5520..d60c33fa9b77 100644
--- a/pkgs/by-name/ti/tinyxxd/package.nix
+++ b/pkgs/by-name/ti/tinyxxd/package.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/xyproto/tinyxxd";
     description = "Drop-in replacement and standalone version of the hex dump utility that comes with ViM";
-    license = [
-      lib.licenses.mit # or
+    license = lib.licenses.OR [
+      lib.licenses.x11
       lib.licenses.gpl2Only
     ];
     mainProgram = "tinyxxd";
