From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] switchfin: update fmt
Date: Thu, 16 Apr 2026 19:11:12 +0000
Message-ID: <510690.patch.eec8aa884733@nixpkgs.nixlore.dev>
In-Reply-To: <510690@nixpkgs.nixlore.dev>
References: <510690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510690/commits/eec8aa884733e7bb534ecd9b14a897912066c613
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switchfin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/switchfin/package.nix b/pkgs/by-name/sw/switchfin/package.nix
index 764a0770224b..4076a6c7911f 100644
--- a/pkgs/by-name/sw/switchfin/package.nix
+++ b/pkgs/by-name/sw/switchfin/package.nix
@@ -7,7 +7,7 @@
   curl,
   dbus,
   ffmpeg,
-  fmt_11,
+  fmt,
   libwebp,
   mpv,
   SDL2,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     dbus
     ffmpeg
-    fmt_11
+    fmt
     libwebp
     mpv
     SDL2
