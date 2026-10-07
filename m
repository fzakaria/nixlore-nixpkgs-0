From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alephone: drop unused lua input
Date: Wed, 07 Oct 2026 17:14:48 +0000
Message-ID: <571424.patch.80a599d4a588@nixpkgs.nixlore.dev>
In-Reply-To: <571424@nixpkgs.nixlore.dev>
References: <571424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571424/commits/80a599d4a58852f57feacbfc3ad4d63b3e5d905f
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
