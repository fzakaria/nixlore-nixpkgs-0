From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] sysprof: 50.0 -> 51.rc
Date: Thu, 03 Sep 2026 11:49:38 +0000
Message-ID: <559510.patch.fd18cd2165a4@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/fd18cd2165a46e75438ff48e35e9f75b3e0554c3
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/sysprof/-/compare/50.0...51.rc
---
 pkgs/by-name/sy/sysprof/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/sysprof/package.nix b/pkgs/by-name/sy/sysprof/package.nix
index 113fe13becdf..a2a255d07fb7 100644
--- a/pkgs/by-name/sy/sysprof/package.nix
+++ b/pkgs/by-name/sy/sysprof/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sysprof";
-  version = "50.0";
+  version = "51.rc";
 
   outputs = [
     "out"
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/sysprof/${lib.versions.major finalAttrs.version}/sysprof-${finalAttrs.version}.tar.xz";
-    hash = "sha256-qs5E6Q6Q9sNLsvvsjMtHuPgRAwgJeNZXWSh4Q8Mp1To=";
+    hash = "sha256-JiMDPeTApMOuE0/Xarr1+g50K6DKdJMYRlnQslxwryI=";
   };
 
   nativeBuildInputs = [
