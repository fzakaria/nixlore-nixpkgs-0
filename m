From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/33] reticulum-go: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:36 +0000
Message-ID: <600188.patch.ef13b16c0ec1@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/ef13b16c0ec1cee58623131d20f20703e4c477d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 789641e500447b3d6d0607d33c6f55e0484ae199)
---
 pkgs/by-name/re/reticulum-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reticulum-go/package.nix b/pkgs/by-name/re/reticulum-go/package.nix
index a65d77d72048..e959895a5d30 100644
--- a/pkgs/by-name/re/reticulum-go/package.nix
+++ b/pkgs/by-name/re/reticulum-go/package.nix
@@ -42,6 +42,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/Quad4-Software/Reticulum-Go";
     license = lib.licenses.reticulum;
     mainProgram = "reticulum-go";
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
   };
 })
