From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlyoffice-desktopeditors: remove gtk2 dependency
Date: Mon, 02 Nov 2026 09:36:19 +0000
Message-ID: <582158.patch.133a1659efd6@nixpkgs.nixlore.dev>
In-Reply-To: <582158@nixpkgs.nixlore.dev>
References: <582158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582158/commits/133a1659efd605e1ebd4a4ba0d84d565d47df285
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 4a4072f4346d..a5d50980b2ce 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -23,7 +23,6 @@
   glibc,
   gsettings-desktop-schemas,
   gst_all_1,
-  gtk2,
   gtk3,
   libGL,
   libnotify,
@@ -122,7 +121,6 @@ let
       gsettings-desktop-schemas
       gst_all_1.gst-plugins-base
       gst_all_1.gstreamer
-      gtk2
       gtk3
       libnotify
       libpulseaudio
