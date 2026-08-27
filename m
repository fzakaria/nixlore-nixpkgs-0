From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] oss-rebuild: drop katexochen as maintainer
Date: Thu, 27 Aug 2026 10:25:13 +0000
Message-ID: <557003.patch.ad6760e75ada@nixpkgs.nixlore.dev>
In-Reply-To: <557003@nixpkgs.nixlore.dev>
References: <557003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557003/commits/ad6760e75ada1f913af899a885cbe9aab801a1a7
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/os/oss-rebuild/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/oss-rebuild/package.nix b/pkgs/by-name/os/oss-rebuild/package.nix
index 63ef014f6182..2a24a4058a6f 100644
--- a/pkgs/by-name/os/oss-rebuild/package.nix
+++ b/pkgs/by-name/os/oss-rebuild/package.nix
@@ -56,7 +56,7 @@ buildGoModule (finalAttrs: {
     '';
     homepage = "https://github.com/google/oss-rebuild";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ katexochen ];
+    maintainers = [ ];
     mainProgram = "oss-rebuild";
   };
 })
