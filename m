From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] switchfin: pin fmt_11
Date: Sun, 02 Nov 2025 20:06:46 +0000
Message-ID: <457894.patch.3dba3f55bc66@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/3dba3f55bc661d5981744823fa16bb4d5c1e8c6d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switchfin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/switchfin/package.nix b/pkgs/by-name/sw/switchfin/package.nix
index bc4323401687..3bdcf7309b7c 100644
--- a/pkgs/by-name/sw/switchfin/package.nix
+++ b/pkgs/by-name/sw/switchfin/package.nix
@@ -7,7 +7,7 @@
   curl,
   dbus,
   ffmpeg,
-  fmt,
+  fmt_11,
   libwebp,
   mpv,
   SDL2,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     curl
     dbus
     ffmpeg
-    fmt
+    fmt_11
     libwebp
     mpv
     SDL2
