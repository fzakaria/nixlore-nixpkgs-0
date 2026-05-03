From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edlin: 2.21 -> 2.24
Date: Sun, 03 May 2026 05:00:44 +0000
Message-ID: <516035.patch.f886041658c5@nixpkgs.nixlore.dev>
In-Reply-To: <516035@nixpkgs.nixlore.dev>
References: <516035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516035/commits/f886041658c5dd5ab78726bd28eb98f571391500
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edlin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edlin/package.nix b/pkgs/by-name/ed/edlin/package.nix
index f5400869a1bc..be7966dc5496 100644
--- a/pkgs/by-name/ed/edlin/package.nix
+++ b/pkgs/by-name/ed/edlin/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edlin";
-  version = "2.21";
+  version = "2.24";
 
   src =
     let
@@ -14,12 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     in
     fetchurl {
       url = "mirror://sourceforge/freedos-edlin/freedos-edlin/${version}/edlin-${version}.tar.bz2";
-      hash = "sha256-lQ/tw8dvEKV81k5GV05o49glOmfYcEeJBmgPUmL3S2I=";
+      hash = "sha256-zj5kCDdEkjzDiun/5xL8yX2SVsnZc3hrzIAYUo4Vj+c=";
     };
 
   postInstall = ''
     mkdir -p $out/share/doc/edlin-${finalAttrs.version}/
-    cp AUTHORS ChangeLog README TODO edlin.htm $out/share/doc/edlin-${finalAttrs.version}/
+    cp AUTHORS ChangeLog README TODO edlin.html $out/share/doc/edlin-${finalAttrs.version}/
   '';
 
   meta = {
