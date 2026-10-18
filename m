From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libgsf: 1.14.59 -> 1.14.60
Date: Sun, 18 Oct 2026 21:18:17 +0000
Message-ID: <575751.patch.1bc007adf9eb@nixpkgs.nixlore.dev>
In-Reply-To: <575751@nixpkgs.nixlore.dev>
References: <575751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575751/commits/1bc007adf9eb602f29e281f3d3f4c5936f6f7b43
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libgsf/-/compare/LIBGSF_1_14_59...LIBGSF_1_14_60

Not-cherry-picked-because: GNOME 50.6 will only reach stable
---
 pkgs/by-name/li/libgsf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgsf/package.nix b/pkgs/by-name/li/libgsf/package.nix
index 552017de4bbd..340729b1f190 100644
--- a/pkgs/by-name/li/libgsf/package.nix
+++ b/pkgs/by-name/li/libgsf/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgsf";
-  version = "1.14.59";
+  version = "1.14.60";
 
   outputs = [
     "out"
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GNOME";
     repo = "libgsf";
     tag = "LIBGSF_${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-dhDVKsIdBiTg8mZxv3Byi24PCGJCJo4inJe5rCgqcBU=";
+    hash = "sha256-URMXRIcsRn7Hi+ZhCqY+thBdLG6k4wPynuJR325Q0+Q=";
   };
 
   postPatch = ''
