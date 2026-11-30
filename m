From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoclue2: use wrapGAppsNoGuiHook
Date: Mon, 30 Nov 2026 04:05:56 +0000
Message-ID: <595365.patch.3167d7ee5d02@nixpkgs.nixlore.dev>
In-Reply-To: <595365@nixpkgs.nixlore.dev>
References: <595365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595365/commits/3167d7ee5d0239e11ce5b4b602942cd561ee20fe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geoclue2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geoclue2/package.nix b/pkgs/by-name/ge/geoclue2/package.nix
index a2cf3a7ee8ee..c04d8eee68ce 100644
--- a/pkgs/by-name/ge/geoclue2/package.nix
+++ b/pkgs/by-name/ge/geoclue2/package.nix
@@ -19,7 +19,7 @@
   avahi,
   glib-networking,
   python3,
-  wrapGAppsHook3,
+  wrapGAppsNoGuiHook,
   gobject-introspection,
   vala,
   withDemoAgent ? false,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     intltool
     meson
     ninja
-    wrapGAppsHook3
+    wrapGAppsNoGuiHook
     python3
     vala
     gobject-introspection
