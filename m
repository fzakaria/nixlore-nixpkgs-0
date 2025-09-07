From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allegro4: unpin texinfo
Date: Sun, 07 Sep 2025 11:49:35 +0000
Message-ID: <440904.patch.6e757c3f3fdf@nixpkgs.nixlore.dev>
In-Reply-To: <440904@nixpkgs.nixlore.dev>
References: <440904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440904/commits/6e757c3f3fdfbfd0f4ea172120debe2c1511f83a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/allegro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/allegro/default.nix b/pkgs/development/libraries/allegro/default.nix
index 052feaf8761a..f9a1622a2a95 100644
--- a/pkgs/development/libraries/allegro/default.nix
+++ b/pkgs/development/libraries/allegro/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  texinfo6,
+  texinfo,
   libXext,
   xorgproto,
   libX11,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
   buildInputs = [
-    texinfo6
+    texinfo
     libXext
     xorgproto
     libX11
