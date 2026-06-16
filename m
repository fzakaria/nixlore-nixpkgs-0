From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ayatana-indicator-bluetooth: 24.5.0 -> 26.6.1
Date: Tue, 16 Jun 2026 00:58:49 +0000
Message-ID: <532149.patch.cc64d41e8ac1@nixpkgs.nixlore.dev>
In-Reply-To: <532149@nixpkgs.nixlore.dev>
References: <532149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532149/commits/cc64d41e8ac10f048a0f5be957964c4c0aeb1b27
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix b/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
index cca64e866ca5..772db7b8bc75 100644
--- a/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
@@ -10,6 +10,7 @@
   gobject-introspection,
   intltool,
   libayatana-common,
+  libnotify,
   lomiri,
   pkg-config,
   systemd,
@@ -19,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ayatana-indicator-bluetooth";
-  version = "24.5.0";
+  version = "26.6.1";
 
   src = fetchFromGitHub {
     owner = "AyatanaIndicators";
     repo = "ayatana-indicator-bluetooth";
     tag = finalAttrs.version;
-    hash = "sha256-EreOhrlWbSZtwazsvwWsPji2iLfQxr2LbjCI13Hrb28=";
+    hash = "sha256-qaVn8rOfL59F8LKqi6InlpXNwohoETB3feExNyBvByM=";
   };
 
   postPatch = ''
@@ -50,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     lomiri.cmake-extras
     glib
     libayatana-common
+    libnotify
     systemd
   ];
 
