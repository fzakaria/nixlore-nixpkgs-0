From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/40] librsvg: remove xfce scope references
Date: Sat, 27 Dec 2025 02:31:47 +0000
Message-ID: <474484.patch.178335755c9a@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/178335755c9acd37d46b3d1ad4a3b8a9ac692834
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librsvg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
index 8237f92c4c08..262b286071dd 100644
--- a/pkgs/by-name/li/librsvg/package.nix
+++ b/pkgs/by-name/li/librsvg/package.nix
@@ -44,7 +44,7 @@
   imagemagick,
   imlib2,
   vips,
-  xfce,
+  xfwm4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -212,7 +212,7 @@ stdenv.mkDerivation (finalAttrs: {
         vips
         ;
       inherit (enlightenment) efl;
-      inherit (xfce) xfwm4;
+      inherit xfwm4;
       ffmpeg = ffmpeg.override { withSvg = true; };
     };
   };
