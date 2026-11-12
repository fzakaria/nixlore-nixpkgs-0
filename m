From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nocturne: 1.5.2 -> 1.6.0
Date: Thu, 12 Nov 2026 00:26:18 +0000
Message-ID: <586976.patch.b09e0a6a1322@nixpkgs.nixlore.dev>
In-Reply-To: <586976@nixpkgs.nixlore.dev>
References: <586976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586976/commits/b09e0a6a1322f416ce747de537f1fb99d0638e10
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Jeffser/Nocturne/compare/1.5.2...1.6.0

Changelog: https://github.com/Jeffser/Nocturne/releases
---
 pkgs/by-name/no/nocturne/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
index 47b2bfca12dc..37b983bc0978 100644
--- a/pkgs/by-name/no/nocturne/package.nix
+++ b/pkgs/by-name/no/nocturne/package.nix
@@ -19,6 +19,7 @@
   libportal,
   libportal-gtk4,
   gobject-introspection,
+  libglycin,
   libsecret,
   gst_all_1,
   xdg-user-dirs,
@@ -33,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nocturne";
-  version = "1.5.2";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "Jeffser";
     repo = "Nocturne";
     tag = finalAttrs.version;
-    hash = "sha256-wFLsbBXbKo6z0DGxv427Vi8WkQiIE9k49ftIsVZYq5c=";
+    hash = "sha256-EzEmEwmyudPBYU/5M+0xVdOiyiT99JU9dilMJzBmKpQ=";
   };
 
   __structuredAttrs = true;
@@ -67,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     libportal
     libportal-gtk4
+    libglycin
     libsecret
     python3
     glib-networking
