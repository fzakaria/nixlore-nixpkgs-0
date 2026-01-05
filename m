From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: libbluray -> libbluray-full
Date: Mon, 05 Jan 2026 13:40:49 +0000
Message-ID: <477154.patch.9a7d74c9a1d2@nixpkgs.nixlore.dev>
In-Reply-To: <477154@nixpkgs.nixlore.dev>
References: <477154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477154/commits/9a7d74c9a1d2c85a435aca4584411f58b4baea0f
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add support for playback of encrypted blurays
---
 pkgs/by-name/vl/vlc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 3880b90314b7..94af6b973cc7 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -27,7 +27,7 @@
   libXpm,
   libarchive,
   libass,
-  libbluray,
+  libbluray-full,
   libcaca,
   libcddb,
   libdc1394,
@@ -153,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     libSM
     libarchive
     libass
-    libbluray
+    libbluray-full
     libcaca
     libcddb
     libdc1394
