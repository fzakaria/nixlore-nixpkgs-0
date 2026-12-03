From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/33] reticulum-go: remove myself from maintainership
Date: Thu, 03 Dec 2026 22:08:36 +0000
Message-ID: <597230.patch.789641e50044@nixpkgs.nixlore.dev>
In-Reply-To: <597230@nixpkgs.nixlore.dev>
References: <597230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597230/commits/789641e500447b3d6d0607d33c6f55e0484ae199
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reticulum-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reticulum-go/package.nix b/pkgs/by-name/re/reticulum-go/package.nix
index 27491b46c27f..bd936dd0ecd8 100644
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
