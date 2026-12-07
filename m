From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/51] epiphany: nettle -> nettle_4
Date: Mon, 07 Dec 2026 22:58:20 +0000
Message-ID: <598990.patch.8522f6191fe8@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/8522f6191fe864ef2a895ce574896f00ea9d6585
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epiphany/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 4961bce40968..963dc9ed0d23 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -27,7 +27,7 @@
   isocodes,
   desktop-file-utils,
   docutils,
-  nettle,
+  nettle_4,
   gdk-pixbuf,
   gst_all_1,
   json-glib,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     libsoup_3
     libxml2
-    nettle
+    nettle_4
     p11-kit
     sqlite
     webkitgtk_6_0
