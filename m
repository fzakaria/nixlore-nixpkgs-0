From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nocturne: 1.4.2 -> 1.5.1
Date: Wed, 29 Jul 2026 15:30:29 +0000
Message-ID: <547124.patch.a46c09b39da0@nixpkgs.nixlore.dev>
In-Reply-To: <547124@nixpkgs.nixlore.dev>
References: <547124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547124/commits/a46c09b39da0bdd4afd823974a47cbcdef2a49d6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Jeffser/Nocturne/compare/1.4.2...1.5.1

Changelog: https://github.com/Jeffser/Nocturne/releases
---
 pkgs/by-name/no/nocturne/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
index d7cc8945c3a5..ff6726c8f738 100644
--- a/pkgs/by-name/no/nocturne/package.nix
+++ b/pkgs/by-name/no/nocturne/package.nix
@@ -16,6 +16,8 @@
   python3,
   python3Packages,
   libadwaita,
+  libportal,
+  libportal-gtk4,
   gobject-introspection,
   libsecret,
   gst_all_1,
@@ -31,13 +33,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nocturne";
-  version = "1.4.2";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "Jeffser";
     repo = "Nocturne";
     tag = finalAttrs.version;
-    hash = "sha256-q2jN1X/2Iayzqf+2d1roQ9dbZKGqWy3sXC78lKXLzPM=";
+    hash = "sha256-83RvrMFUmBUmeObz2u+ScNrT8hb9y02xxWiFqYGnAEU=";
   };
 
   __structuredAttrs = true;
@@ -63,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk4
     libadwaita
+    libportal
+    libportal-gtk4
     libsecret
     python3
     glib-networking
