From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] partclone: 0.3.55 -> 0.3.56
Date: Thu, 03 Dec 2026 08:43:30 +0000
Message-ID: <596991.patch.af8349bbf879@nixpkgs.nixlore.dev>
In-Reply-To: <596991@nixpkgs.nixlore.dev>
References: <596991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596991/commits/af8349bbf879feae2accf476302a4052b199c737
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Thomas-Tsai/partclone/compare/0.3.55...0.3.56
---
 pkgs/by-name/pa/partclone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/partclone/package.nix b/pkgs/by-name/pa/partclone/package.nix
index 31a326e7da2d..1d1202ef95e0 100644
--- a/pkgs/by-name/pa/partclone/package.nix
+++ b/pkgs/by-name/pa/partclone/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "partclone";
-  version = "0.3.55";
+  version = "0.3.56";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Thomas-Tsai";
     repo = "partclone";
     tag = finalAttrs.version;
-    hash = "sha256-5NGYE2V9+IOlz5+pIicGzBSL3mDcigYJTZCKLYb1VgY=";
+    hash = "sha256-sNEAUspGsbNsKgauqcZWnr88rPNT48taG5USl41bL5g=";
   };
 
   nativeBuildInputs = [
