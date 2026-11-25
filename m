From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] robotfindskitten: add kamadorueda to maintainers
Date: Wed, 25 Nov 2026 04:10:05 +0000
Message-ID: <592810.patch.bebca4b547ea@nixpkgs.nixlore.dev>
In-Reply-To: <592810@nixpkgs.nixlore.dev>
References: <592810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592810/commits/bebca4b547ea08c0b3a69deb9b6f263d863ff5d7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ro/robotfindskitten/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/robotfindskitten/package.nix b/pkgs/by-name/ro/robotfindskitten/package.nix
index d1a5520c2d50..ccb60a9f613e 100644
--- a/pkgs/by-name/ro/robotfindskitten/package.nix
+++ b/pkgs/by-name/ro/robotfindskitten/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://robotfindskitten.org/";
     license = lib.licenses.gpl2Plus;
     mainProgram = "robotfindskitten";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.unix;
   };
 })
