From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] godot-mcp: remove superherointj from maintainers
Date: Wed, 17 Jun 2026 15:41:30 +0000
Message-ID: <532708.patch.6ae20ab8cf35@nixpkgs.nixlore.dev>
In-Reply-To: <532708@nixpkgs.nixlore.dev>
References: <532708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532708/commits/6ae20ab8cf35032914898864778094263bdd0c8d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godot-mcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/godot-mcp/package.nix b/pkgs/by-name/go/godot-mcp/package.nix
index bf099173ea6d..2c079ec04153 100644
--- a/pkgs/by-name/go/godot-mcp/package.nix
+++ b/pkgs/by-name/go/godot-mcp/package.nix
@@ -38,7 +38,7 @@ buildNpmPackage {
     mainProgram = "godot-mcp";
     homepage = "https://github.com/Coding-Solo/godot-mcp";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ superherointj ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
