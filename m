From: "Summanis" <69362976+Summanis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lact: pin libdisplay-info_0_3
Date: Mon, 27 Jul 2026 03:26:44 +0000
Message-ID: <546155.patch.3ee083c2df4f@nixpkgs.nixlore.dev>
In-Reply-To: <546155@nixpkgs.nixlore.dev>
References: <546155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546155/commits/3ee083c2df4f58bae40ddff41eb5a1eb604372d0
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
