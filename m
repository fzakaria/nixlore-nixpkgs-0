From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minimax-mcp: add superherointj as maintainer
Date: Thu, 19 Mar 2026 23:43:56 +0000
Message-ID: <501460.patch.d8ae46d8a591@nixpkgs.nixlore.dev>
In-Reply-To: <501460@nixpkgs.nixlore.dev>
References: <501460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501460/commits/d8ae46d8a591077df675d0ad6ffdf4ea8a639e2f
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minimax-mcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minimax-mcp/package.nix b/pkgs/by-name/mi/minimax-mcp/package.nix
index 082cb010077d..532adbfeb053 100644
--- a/pkgs/by-name/mi/minimax-mcp/package.nix
+++ b/pkgs/by-name/mi/minimax-mcp/package.nix
@@ -45,7 +45,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
     homepage = "https://github.com/MiniMax-AI/MiniMax-MCP";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ superherointj ];
     mainProgram = "minimax-mcp";
   };
 })
