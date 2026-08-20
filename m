From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant-desktop: add gst_all_1
Date: Thu, 20 Aug 2026 02:26:58 +0000
Message-ID: <554564.patch.6776cca38c37@nixpkgs.nixlore.dev>
In-Reply-To: <554564@nixpkgs.nixlore.dev>
References: <554564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554564/commits/6776cca38c370326f7da3132c43ae0b0eedb4f47
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant-desktop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mu/music-assistant-desktop/package.nix b/pkgs/by-name/mu/music-assistant-desktop/package.nix
index 55bcc6a66ff7..e969e1fbdcfd 100644
--- a/pkgs/by-name/mu/music-assistant-desktop/package.nix
+++ b/pkgs/by-name/mu/music-assistant-desktop/package.nix
@@ -23,6 +23,7 @@
   atk,
   dbus,
   glib-networking,
+  gst_all_1,
   libappindicator,
   llvmPackages,
   pulseaudio,
@@ -85,6 +86,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     atk
     dbus
     glib-networking
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
     libappindicator
     pulseaudio
     gtk3
