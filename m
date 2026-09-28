From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] gdm: 50.2 -> 50.3
Date: Mon, 28 Sep 2026 13:37:25 +0000
Message-ID: <567877.patch.8132070bfcf3@nixpkgs.nixlore.dev>
In-Reply-To: <567877@nixpkgs.nixlore.dev>
References: <567877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567877/commits/8132070bfcf302d9ca6d92629fa92666d9d0502d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gdm/-/compare/50.2...50.3

Not-cherry-picked-because: GNOME 50.5 will only reach stable
---
 pkgs/by-name/gd/gdm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index ca207b294483..6d6982df29e1 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -44,7 +44,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdm";
-  version = "50.2";
+  version = "50.3";
 
   outputs = [
     "out"
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gdm/${lib.versions.major finalAttrs.version}/gdm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ikZ55Hzd/osKG9nTg2BC3raPs+Gw5+Yt/QYx3FtvxUE=";
+    hash = "sha256-rawHELi3lxCOpA6kVzvRpebZsk4KeZCplCFujf/i0V4=";
   };
 
   mesonFlags = [
