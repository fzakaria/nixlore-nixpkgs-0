From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioquake3: fix riscv cross-compilation
Date: Sun, 09 Aug 2026 10:36:04 +0000
Message-ID: <550737.patch.5252590203ec@nixpkgs.nixlore.dev>
In-Reply-To: <550737@nixpkgs.nixlore.dev>
References: <550737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550737/commits/5252590203eca927b74d473481b94db0a8efeb97
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ioquake3/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 802c519e74a9..44aac924ac43 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -17,7 +17,6 @@
   libjpeg,
   makeDesktopItem,
   freetype,
-  mumble,
   unstableGitUpdater,
   bc,
   cmake,
@@ -54,7 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libogg
     libvorbis
-    mumble
     openal
     opusfile
     speex
