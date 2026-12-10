From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/33] reticulum-group-chat: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:37 +0000
Message-ID: <600188.patch.2233c96a6cd1@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/2233c96a6cd13458e8abb6535d80a0ff3c31837a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6767deea0b4d83e1b65d75b05dacb2eb0080ba1)
---
 pkgs/by-name/re/reticulum-group-chat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reticulum-group-chat/package.nix b/pkgs/by-name/re/reticulum-group-chat/package.nix
index faf48ef3d649..6fa5c1dbdf27 100644
--- a/pkgs/by-name/re/reticulum-group-chat/package.nix
+++ b/pkgs/by-name/re/reticulum-group-chat/package.nix
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/thatSFguy/reticulum-group-chat";
     changelog = "https://github.com/thatSFguy/reticulum-group-chat/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
     mainProgram = "fwdsvc";
   };
 })
