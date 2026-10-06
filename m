From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] alephone: drop unused lua input
Date: Tue, 06 Oct 2026 00:29:58 +0000
Message-ID: <570680.patch.ef9661ba941a@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680/commits/ef9661ba941a0b4fd8e31b789df1991739edfce7
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aleph One always builds its vendored copy of Lua 5.2
(Source_Files/Lua), so the system Lua was never used.

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/al/alephone/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
index a0d7cb135ba0..5df2542d7234 100644
--- a/pkgs/by-name/al/alephone/package.nix
+++ b/pkgs/by-name/al/alephone/package.nix
@@ -13,7 +13,6 @@
   libpng,
   libsndfile,
   libvorbis,
-  lua,
   makeDesktopItem,
   makeWrapper,
   miniupnpc,
@@ -64,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libsndfile
     libvorbis
-    lua
     miniupnpc
     openal
     SDL2
