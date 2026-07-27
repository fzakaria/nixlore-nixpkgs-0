From: "Summanis" <69362976+Summanis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pin libdisplay-info at 0.3.0 for lact
Date: Mon, 27 Jul 2026 03:13:21 +0000
Message-ID: <546153.patch.aa1452fc3d82@nixpkgs.nixlore.dev>
In-Reply-To: <546153@nixpkgs.nixlore.dev>
References: <546153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546153/commits/aa1452fc3d82503795fbea6914f538d548f74bec
X-GitHub-Login: Summanis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 5cba545612c6..26aaa4854f0f 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -10,7 +10,7 @@
   gdk-pixbuf,
   gtk4,
   libadwaita,
-  libdisplay-info,
+  libdisplay-info_0_3,
   libdrm,
   ocl-icd,
   vulkan-loader,
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gdk-pixbuf
     gtk4
     libadwaita
-    libdisplay-info
+    libdisplay-info_0_3
     libdrm
     ocl-icd
     vulkan-loader
