From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] enter-tex: 3.49.0 -> 3.51.0
Date: Thu, 22 Oct 2026 18:18:19 +0000
Message-ID: <577486.patch.3195a5bfc9a1@nixpkgs.nixlore.dev>
In-Reply-To: <577486@nixpkgs.nixlore.dev>
References: <577486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577486/commits/3195a5bfc9a1d459629da4d5c6315e762ddb3668
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gedit/enter-tex/-/compare/3.49.0...3.51.0
---
 pkgs/by-name/en/enter-tex/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/enter-tex/package.nix b/pkgs/by-name/en/enter-tex/package.nix
index 6f1e211e5e04..9df0c4375be6 100644
--- a/pkgs/by-name/en/enter-tex/package.nix
+++ b/pkgs/by-name/en/enter-tex/package.nix
@@ -21,12 +21,13 @@
   libgedit-gtksourceview,
   libgedit-tepl,
   libgee,
+  libhandy,
   gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "enter-tex";
-  version = "3.49.0";
+  version = "3.51.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -34,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "gedit";
     repo = "enter-tex";
     tag = finalAttrs.version;
-    hash = "sha256-CRxWN4eeB9uDdLtRh3aXHoN+gSlXSPDftGHcPtjgAzU=";
+    hash = "sha256-hkgbc1n8kzwfqr7FPL5gI6SHvE1zoxWWmLDx3mf2/os=";
   };
 
   nativeBuildInputs = [
@@ -60,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgedit-gtksourceview
     libgedit-tepl
     libgee
+    libhandy
   ];
 
   preBuild = ''
