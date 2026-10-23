From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/appimage: remove libgcrypt and libgpg-error
Date: Fri, 23 Oct 2026 19:08:44 +0000
Message-ID: <577994.patch.3b5bba1a9814@nixpkgs.nixlore.dev>
In-Reply-To: <577994@nixpkgs.nixlore.dev>
References: <577994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577994/commits/3b5bba1a98148fe502ac053fce7e0af8792d07ac
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index f62ee9a08f30..a1f52977ab75 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -222,7 +222,6 @@ rec {
         SDL2_mixer
         libcaca
         libcanberra
-        libgcrypt
         libvpx
         librsvg
         libxft
@@ -231,7 +230,6 @@ rec {
 
         harfbuzz
         e2fsprogs
-        libgpg-error
         keyutils.lib
         libjack2
         fribidi
