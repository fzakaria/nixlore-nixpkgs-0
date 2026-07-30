From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio{,-for-platform}: use gtk3 for GTK LaF
Date: Thu, 30 Jul 2026 13:31:57 +0000
Message-ID: <547403.patch.866275ac41bf@nixpkgs.nixlore.dev>
In-Reply-To: <547403@nixpkgs.nixlore.dev>
References: <547403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547403/commits/866275ac41bf821bfecd358d4eddfdb972d5e389
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/android-studio-for-platform/common.nix            | 4 ++--
 pkgs/applications/editors/android-studio/common.nix           | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index a0aa2d6799f2..9fd53cc5e76c 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -19,7 +19,7 @@
   gnugrep,
   gnused,
   gnutar,
-  gtk2,
+  gtk3,
   glib,
   gzip,
   fontsConf,
@@ -119,7 +119,7 @@ let
             libxrandr
 
             # For GTKLookAndFeel
-            gtk2
+            gtk3
             glib
 
             # For Soong sync
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 32ec73d13008..3642e68731d2 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -23,7 +23,7 @@
   gnugrep,
   gnused,
   gnutar,
-  gtk2,
+  gtk3,
   glib,
   gzip,
   fontconfig,
@@ -192,7 +192,7 @@ let
             systemd
 
             # For GTKLookAndFeel
-            gtk2
+            gtk3
             glib
 
             # For wayland support
