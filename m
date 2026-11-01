From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ibus: systemd -> systemdLibs
Date: Sun, 01 Nov 2026 13:15:10 +0000
Message-ID: <581752.patch.5527422fcd8c@nixpkgs.nixlore.dev>
In-Reply-To: <581752@nixpkgs.nixlore.dev>
References: <581752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581752/commits/5527422fcd8c644a4f2336d06cea8a04d0e48754
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
index d4ad3af55b68..3e494fce1cfb 100644
--- a/pkgs/by-name/ib/ibus/package.nix
+++ b/pkgs/by-name/ib/ibus/package.nix
@@ -11,7 +11,7 @@
   vala,
   wrapGAppsHook3,
   dbus,
-  systemd,
+  systemdLibs,
   dconf ? null,
   glib,
   gdk-pixbuf,
@@ -187,7 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     dbus
-    systemd
+    systemdLibs
     dconf
     isocodes
     json-glib
