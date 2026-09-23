From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonotic-{dedicated,sdl}-unwrapped: restric to linux platform
Date: Wed, 23 Sep 2026 16:04:37 +0000
Message-ID: <566246.patch.623f73f8edeb@nixpkgs.nixlore.dev>
In-Reply-To: <566246@nixpkgs.nixlore.dev>
References: <566246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566246/commits/623f73f8edeb2ea39674de688c9562bc4c8642d1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xonotic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
index 3dced799e8dc..82f8120be1e1 100644
--- a/pkgs/games/xonotic/default.nix
+++ b/pkgs/games/xonotic/default.nix
@@ -204,7 +204,7 @@ let
             --add-needed ${libtheora}/lib/libtheora.so \
             $out/bin/xonotic-sdl
       '';
-
+    meta.platforms = lib.platforms.linux;
     meta.mainProgram = "xonotic-${
       if withSDL then
         "sdl"
