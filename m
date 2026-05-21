From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-gtk: drop unused `pcre` dep
Date: Thu, 21 May 2026 19:04:24 +0000
Message-ID: <522758.patch.1266e4c72653@nixpkgs.nixlore.dev>
In-Reply-To: <522758@nixpkgs.nixlore.dev>
References: <522758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522758/commits/1266e4c7265386748397916d61c8868af0169e45
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-gtk/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-gtk/package.nix b/pkgs/by-name/fc/fcitx5-gtk/package.nix
index 767d6e85bf7a..603be1cd5e7f 100644
--- a/pkgs/by-name/fc/fcitx5-gtk/package.nix
+++ b/pkgs/by-name/fc/fcitx5-gtk/package.nix
@@ -12,7 +12,6 @@
   gtk3,
   gtk4,
   fmt,
-  pcre,
   libuuid,
   libselinux,
   libsepol,
@@ -55,7 +54,6 @@ stdenv.mkDerivation rec {
     gtk4
     fmt
     fcitx5
-    pcre
     libuuid
     libselinux
     libsepol
