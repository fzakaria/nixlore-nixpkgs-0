From: "Mae PUGIN" <48982737+mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coin3d: add mornepousse as maintainer
Date: Sat, 15 Aug 2026 17:59:02 +0000
Message-ID: <553049.patch.0ae5706c7992@nixpkgs.nixlore.dev>
In-Reply-To: <553049@nixpkgs.nixlore.dev>
References: <553049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553049/commits/0ae5706c799203cdfa9ac4d135ef0dfeffdbff2a
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coin3d/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coin3d/package.nix b/pkgs/by-name/co/coin3d/package.nix
index bb5c757b40a8..c419a992d3d0 100644
--- a/pkgs/by-name/co/coin3d/package.nix
+++ b/pkgs/by-name/co/coin3d/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High-level, retained-mode toolkit for effective 3D graphics development";
     mainProgram = "coin-config";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mornepousse ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
