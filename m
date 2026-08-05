From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-contacts: add glycin-loaders to buildInputs
Date: Wed, 05 Aug 2026 22:09:10 +0000
Message-ID: <549689.patch.1c3ada29fad2@nixpkgs.nixlore.dev>
In-Reply-To: <549689@nixpkgs.nixlore.dev>
References: <549689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549689/commits/1c3ada29fad27645bd07abd94534a563c1ba703e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise gnome-concats will fail to display the profile pictures of contacts.

(cherry picked from commit 3b2c2a6e60d41d4d99c3a80aa547f084f814976c)
---
 pkgs/by-name/gn/gnome-contacts/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-contacts/package.nix b/pkgs/by-name/gn/gnome-contacts/package.nix
index 774afd839e5d..db837086577b 100644
--- a/pkgs/by-name/gn/gnome-contacts/package.nix
+++ b/pkgs/by-name/gn/gnome-contacts/package.nix
@@ -25,6 +25,7 @@
   libadwaita,
   libglycin,
   libglycin-gtk4,
+  glycin-loaders,
   gsettings-desktop-schemas,
   gst_all_1,
   pipewire,
@@ -62,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     libportal-gtk4
     evolution-data-server-gtk4
+    glycin-loaders
     gsettings-desktop-schemas
     folks
     libadwaita
