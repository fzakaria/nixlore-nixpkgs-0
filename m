From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] treewide: rename all references to xorg.libAppleWM to libapplewm
Date: Sat, 10 Jan 2026 21:52:14 +0000
Message-ID: <478832.patch.8724892e4dd1@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/8724892e4dd13fc26f4a7e0cb6b68b8c99a5e51e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/qu/quartz-wm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quartz-wm/package.nix b/pkgs/by-name/qu/quartz-wm/package.nix
index 65b3708a7f1b..324533c5cc29 100644
--- a/pkgs/by-name/qu/quartz-wm/package.nix
+++ b/pkgs/by-name/qu/quartz-wm/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   util-macros,
   libXinerama,
-  libAppleWM,
+  libapplewm,
   xorgproto,
   libXrandr,
   libXext,
@@ -31,7 +31,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libXinerama
-    libAppleWM
+    libapplewm
     xorgproto
     libXrandr
     libXext
