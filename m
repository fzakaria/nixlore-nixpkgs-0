From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.{dash-to-dock,unite}: remove rhoriguchi from maintainers
Date: Tue, 27 Oct 2026 21:25:09 +0000
Message-ID: <579799.patch.75a59bf07f36@nixpkgs.nixlore.dev>
In-Reply-To: <579799@nixpkgs.nixlore.dev>
References: <579799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579799/commits/75a59bf07f36b6d499dc96891d0b40e16cc86644
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 6 ------
 pkgs/desktops/gnome/extensions/unite/default.nix      | 1 -
 2 files changed, 7 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 16478b058711..7f9d5f46553c 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -90,12 +90,6 @@ lib.trivial.pipe super [
     '';
   }))
 
-  (patchExtension "dash-to-dock@micxgx.gmail.com" (old: {
-    meta = old.meta // {
-      maintainers = with lib.maintainers; [ rhoriguchi ];
-    };
-  }))
-
   (patchExtension "ddterm@amezin.github.com" (old: {
     nativeBuildInputs = [
       gobject-introspection
diff --git a/pkgs/desktops/gnome/extensions/unite/default.nix b/pkgs/desktops/gnome/extensions/unite/default.nix
index b462010eb96c..95c6398d6cc1 100644
--- a/pkgs/desktops/gnome/extensions/unite/default.nix
+++ b/pkgs/desktops/gnome/extensions/unite/default.nix
@@ -43,7 +43,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Unite is a GNOME Shell extension which makes a few layout tweaks to the top panel and removes window decorations to make it look like Ubuntu Unity Shell";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ rhoriguchi ];
     homepage = "https://github.com/hardpixel/unite-shell";
     broken = lib.versionOlder gnome-shell.version "3.32";
   };
