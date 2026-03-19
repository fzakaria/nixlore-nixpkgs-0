From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_026/100]_gnome-contacts:_49.0_=E2=86=92_50.0?=
Date: Thu, 19 Mar 2026 11:26:10 +0000
Message-ID: <501286.patch.176852055aa4@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/176852055aa4041528d6acbb7020f284be31b3e7
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-contacts/-/compare/49.0...50.0
---
 pkgs/by-name/gn/gnome-contacts/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-contacts/package.nix b/pkgs/by-name/gn/gnome-contacts/package.nix
index ab06d7c8de20..774afd839e5d 100644
--- a/pkgs/by-name/gn/gnome-contacts/package.nix
+++ b/pkgs/by-name/gn/gnome-contacts/package.nix
@@ -23,6 +23,8 @@
   meson,
   ninja,
   libadwaita,
+  libglycin,
+  libglycin-gtk4,
   gsettings-desktop-schemas,
   gst_all_1,
   pipewire,
@@ -30,11 +32,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-contacts";
-  version = "49.0";
+  version = "50.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-contacts/${lib.versions.major finalAttrs.version}/gnome-contacts-${finalAttrs.version}.tar.xz";
-    hash = "sha256-JfIcZ7wp133vLZzT4i0oRg0StH/ySKIBdzG1TbSF5K8=";
+    hash = "sha256-KjvqNDFxviRPErfCGkDKOOmpLeqYkDk69eisE5vA2rM=";
   };
 
   nativeBuildInputs = [
@@ -63,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
     folks
     libadwaita
+    libglycin
+    libglycin-gtk4
     libxml2
     gnome-online-accounts
     qrencode
