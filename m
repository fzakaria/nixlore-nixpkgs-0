From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mutter: 50.5 -> 50.6
Date: Sun, 18 Oct 2026 21:18:18 +0000
Message-ID: <575751.patch.110b281c489c@nixpkgs.nixlore.dev>
In-Reply-To: <575751@nixpkgs.nixlore.dev>
References: <575751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575751/commits/110b281c489c89e6e3e3f8813cb1b2f69fac074e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/mutter/-/compare/50.5...50.6

Not-cherry-picked-because: GNOME 50.6 will only reach stable
---
 pkgs/by-name/mu/mutter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 71baf398ab28..ea05575f691c 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -71,7 +71,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mutter";
-  version = "50.5";
+  version = "50.6";
 
   outputs = [
     "out"
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/mutter/${lib.versions.major finalAttrs.version}/mutter-${finalAttrs.version}.tar.xz";
-    hash = "sha256-cvpaeDR7A6bpmifb21+lzDs4iyPupzzkUBKBjbmLeUE=";
+    hash = "sha256-q+2Y7ZxGk0oPdhuowooFUwW5m0hV5EyCc/iB2nGJvJw=";
   };
 
   mesonFlags = [
