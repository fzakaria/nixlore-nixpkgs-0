From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] v2ray-rules-dat: correct license
Date: Fri, 19 Jun 2026 01:23:16 +0000
Message-ID: <533159.patch.80598cf41f32@nixpkgs.nixlore.dev>
In-Reply-To: <533159@nixpkgs.nixlore.dev>
References: <533159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533159/commits/80598cf41f320551dfd8b856281d70f0eeed4c27
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8369421d77f5b167d3d0052d95cd75aa49996568)
---
 pkgs/by-name/v2/v2ray-rules-dat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
index d4acb4684de6..c529d014fc14 100644
--- a/pkgs/by-name/v2/v2ray-rules-dat/package.nix
+++ b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Enhanced edition of V2Ray rules dat files";
     homepage = "https://github.com/Loyalsoldier/v2ray-rules-dat";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ nix-julia ];
   };
 }
