From: "tenebris" <nomadapiercing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] godot-mcp: add ten-garcia as maintainer
Date: Sun, 06 Dec 2026 23:10:26 +0000
Message-ID: <598498.patch.3b263ad48cc7@nixpkgs.nixlore.dev>
In-Reply-To: <598498@nixpkgs.nixlore.dev>
References: <598498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598498/commits/3b263ad48cc7a728b3f0d5322128d752f48b93b9
X-GitHub-Login: ten-garcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/go/godot-mcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/godot-mcp/package.nix b/pkgs/by-name/go/godot-mcp/package.nix
index a9096a75281f..a6559ca67c83 100644
--- a/pkgs/by-name/go/godot-mcp/package.nix
+++ b/pkgs/by-name/go/godot-mcp/package.nix
@@ -38,7 +38,7 @@ buildNpmPackage {
     mainProgram = "godot-mcp";
     homepage = "https://github.com/Coding-Solo/godot-mcp";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.ten-garcia ];
     platforms = lib.platforms.all;
   };
 }
