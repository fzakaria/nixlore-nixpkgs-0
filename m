From: "ingenarel" <ingenarelitems@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discordo: fix license
Date: Tue, 18 Nov 2025 18:08:05 +0000
Message-ID: <462958.patch.a09c62482f9e@nixpkgs.nixlore.dev>
In-Reply-To: <462958@nixpkgs.nixlore.dev>
References: <462958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462958/commits/a09c62482f9e212652ce27086837ed77d26be696
X-GitHub-Login: ingenarel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

discordo changed their license on may 2025
see
https://github.com/ayn2op/discordo/commit/51fa556cd49469ceb5fb992a59177dffbe434cdc
---
 pkgs/by-name/di/discordo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/discordo/package.nix b/pkgs/by-name/di/discordo/package.nix
index 8c0ff1bb75bc..d2d779c378b7 100644
--- a/pkgs/by-name/di/discordo/package.nix
+++ b/pkgs/by-name/di/discordo/package.nix
@@ -50,7 +50,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Lightweight, secure, and feature-rich Discord terminal client";
     homepage = "https://github.com/ayn2op/discordo";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ arian-d ];
     mainProgram = "discordo";
   };
