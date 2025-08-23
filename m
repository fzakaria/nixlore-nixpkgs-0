From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osm-gps-map: fix build
Date: Sat, 23 Aug 2025 18:25:52 +0000
Message-ID: <436257.patch.a9d5b9c660ee@nixpkgs.nixlore.dev>
In-Reply-To: <436257@nixpkgs.nixlore.dev>
References: <436257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436257/commits/a9d5b9c660eebc54346913f0238db2fc63c8429b
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osm-gps-map/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/os/osm-gps-map/package.nix b/pkgs/by-name/os/osm-gps-map/package.nix
index ac31cbf184fb..39d4926eef6e 100644
--- a/pkgs/by-name/os/osm-gps-map/package.nix
+++ b/pkgs/by-name/os/osm-gps-map/package.nix
@@ -7,6 +7,8 @@
   gnome-common,
   gtk3,
   gobject-introspection,
+  autoreconfHook,
+  gtk-doc,
   pkg-config,
   lib,
   stdenv,
@@ -50,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    autoreconfHook
+    gtk-doc
     pkg-config
     gobject-introspection
     gnome-common
