From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] gnome-calculator: Fix TLS support for currency conversion
Date: Wed, 11 Feb 2026 11:09:56 +0000
Message-ID: <489386.patch.3bb7e84894bb@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/3bb7e84894bb0d76499e0702f1626caf31efe65b
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-calendar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-calendar/package.nix b/pkgs/by-name/gn/gnome-calendar/package.nix
index 2c4a5257766e..5bcdf5aabed5 100644
--- a/pkgs/by-name/gn/gnome-calendar/package.nix
+++ b/pkgs/by-name/gn/gnome-calendar/package.nix
@@ -17,6 +17,7 @@
   libical,
   libsoup_3,
   glib,
+  glib-networking,
   gsettings-desktop-schemas,
   libadwaita,
 }:
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
     libical
     libsoup_3
     glib
+    glib-networking
     libgweather
     geoclue2
     gsettings-desktop-schemas
