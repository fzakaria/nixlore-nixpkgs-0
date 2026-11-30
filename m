From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvgm: 0-unstable-2026-11-04 -> 0-unstable-2026-11-28
Date: Mon, 30 Nov 2026 21:23:48 +0000
Message-ID: <595804.patch.056a5ca382fe@nixpkgs.nixlore.dev>
In-Reply-To: <595804@nixpkgs.nixlore.dev>
References: <595804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595804/commits/056a5ca382fe5cf883575e43a7c470b7916059eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvgm/package.nix b/pkgs/by-name/li/libvgm/package.nix
index b9f1ed15417a..286cf4979329 100644
--- a/pkgs/by-name/li/libvgm/package.nix
+++ b/pkgs/by-name/li/libvgm/package.nix
@@ -38,13 +38,13 @@ assert enableTools -> enableAudio && enableEmulation && enableLibplayer;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvgm";
-  version = "0-unstable-2026-11-04";
+  version = "0-unstable-2026-11-28";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "libvgm";
-    rev = "c5c03a2c2514d38d2ab7b7e8dbd021af0b8292cb";
-    hash = "sha256-+8f4x1Q2EfbPmaonpEtQIad2u3mQndlJjovlIJECRGE=";
+    rev = "b27cbcd54955513c4a4d88b5f5ebd9e853acca0d";
+    hash = "sha256-f6zjXY01CzZYYbyHTqObwDpVKtMxlY+G+F+BN4z1BDA=";
   };
 
   outputs = [
