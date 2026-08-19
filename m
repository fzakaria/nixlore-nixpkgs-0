From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus: replace systemd dependency with systemdLibs
Date: Wed, 19 Aug 2026 20:31:23 +0000
Message-ID: <554458.patch.17b0f5d95b32@nixpkgs.nixlore.dev>
In-Reply-To: <554458@nixpkgs.nixlore.dev>
References: <554458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554458/commits/17b0f5d95b32f780ea37fec4995c92c98d80a61e
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
index b164f6ead3a7..7532bc806ec9 100644
--- a/pkgs/by-name/ib/ibus/package.nix
+++ b/pkgs/by-name/ib/ibus/package.nix
@@ -10,7 +10,7 @@
   vala,
   wrapGAppsHook3,
   dbus,
-  systemd,
+  systemdLibs,
   dconf ? null,
   glib,
   gdk-pixbuf,
@@ -177,7 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     dbus
-    systemd
+    systemdLibs
     dconf
     python3.pkgs.pygobject3 # for pygobject overrides
     isocodes
