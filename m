From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_087/100]_fixup!_gtk4:_4.18.6_=E2=86=92_4.20.0?=
Date: Sat, 04 Oct 2025 22:30:11 +0000
Message-ID: <448659.patch.5229a963c81f@nixpkgs.nixlore.dev>
In-Reply-To: <448659@nixpkgs.nixlore.dev>
References: <448659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448659/commits/5229a963c81feaaa2ad4bb6977a2f25c5ff16ee6
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/4.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index c2f979d33167..eadb3936ed2d 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -28,6 +28,7 @@
   libxkbcommon,
   libpng,
   libtiff,
+  librsvg,
   libjpeg,
   libxml2,
   gnome,
@@ -119,6 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     libpng
     libtiff
+    librsvg
     libjpeg
     (libepoxy.override { inherit x11Support; })
     isocodes
