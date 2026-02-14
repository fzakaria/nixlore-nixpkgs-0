From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cel-go: add hythera as maintanier
Date: Sat, 14 Feb 2026 22:49:43 +0000
Message-ID: <490528.patch.31ec694bbfaf@nixpkgs.nixlore.dev>
In-Reply-To: <490528@nixpkgs.nixlore.dev>
References: <490528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490528/commits/31ec694bbfaf721af2cc436886fb674e55b319df
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cel-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cel-go/package.nix b/pkgs/by-name/ce/cel-go/package.nix
index 242b261a581f..7561eb642de7 100644
--- a/pkgs/by-name/ce/cel-go/package.nix
+++ b/pkgs/by-name/ce/cel-go/package.nix
@@ -68,6 +68,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/google/cel-go";
     license = lib.licenses.asl20;
     mainProgram = "cel-go";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ hythera ];
   };
 })
