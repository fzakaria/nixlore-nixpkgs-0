From: "74k1" <git.t@betsumei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shortwave: fix missing glib-networking buildInput
Date: Sat, 20 Jun 2026 17:19:01 +0000
Message-ID: <533663.patch.8a5e4d237325@nixpkgs.nixlore.dev>
In-Reply-To: <533663@nixpkgs.nixlore.dev>
References: <533663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533663/commits/8a5e4d237325f23d467e223728f02b33e6e18939
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shortwave/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/shortwave/package.nix b/pkgs/by-name/sh/shortwave/package.nix
index 95df5b9cac5f..7731d1444f5b 100644
--- a/pkgs/by-name/sh/shortwave/package.nix
+++ b/pkgs/by-name/sh/shortwave/package.nix
@@ -9,6 +9,7 @@
   gettext,
   gitMinimal,
   glib,
+  glib-networking,
   gst_all_1,
   gtk4,
   libadwaita,
@@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
     dbus
     gdk-pixbuf
     glib
+    glib-networking
     gtk4
     libadwaita
     libglycin-gtk4
