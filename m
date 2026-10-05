From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultrastardx: use lua 5.5
Date: Mon, 05 Oct 2026 14:26:03 +0000
Message-ID: <570535.patch.0282e3a77ad0@nixpkgs.nixlore.dev>
In-Reply-To: <570535@nixpkgs.nixlore.dev>
References: <570535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570535/commits/0282e3a77ad0eeea4b87a92aad488c424b8ab286
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relates to #570322
---
 pkgs/by-name/ul/ultrastardx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
index 6cb46f523ce8..b7b197456fa5 100644
--- a/pkgs/by-name/ul/ultrastardx/package.nix
+++ b/pkgs/by-name/ul/ultrastardx/package.nix
@@ -4,7 +4,7 @@
   autoreconfHook,
   fetchFromGitHub,
   pkg-config,
-  lua,
+  lua5_5,
   fpc,
   portaudio,
   freetype,
@@ -34,7 +34,7 @@ let
     SDL2_net
     SDL2_ttf
     sqlite
-    lua
+    lua5_5
     zlib
     ffmpeg
   ]
