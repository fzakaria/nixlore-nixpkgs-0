From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] embellish: 0.4.7 -> 0.5.1
Date: Fri, 22 Aug 2025 00:06:56 +0000
Message-ID: <435719.patch.8fafe8114162@nixpkgs.nixlore.dev>
In-Reply-To: <435719@nixpkgs.nixlore.dev>
References: <435719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435719/commits/8fafe8114162120349f30b0ac351aa9e2694f5ff
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/embellish/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/embellish/package.nix b/pkgs/by-name/em/embellish/package.nix
index 0c7256568c0e..6911f0fb0595 100644
--- a/pkgs/by-name/em/embellish/package.nix
+++ b/pkgs/by-name/em/embellish/package.nix
@@ -6,6 +6,7 @@
   ninja,
   pkg-config,
   glib,
+  blueprint-compiler,
   gobject-introspection,
   gtk4,
   desktop-file-utils,
@@ -19,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "embellish";
-  version = "0.4.7";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "getnf";
     repo = "embellish";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+tTuQNok2rqTcQR4CRMc4qRqw0Ah2rovIut618z9GhU=";
+    hash = "sha256-Db7/vo9LVE7IeFFHx/BKs+qxzsvuB+6ZLRb7A1NHrxQ=";
   };
 
   nativeBuildInputs = [
@@ -33,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     glib
+    blueprint-compiler
     gobject-introspection
     gtk4
     gettext
