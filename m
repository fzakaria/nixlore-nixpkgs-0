From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minimax-coding-plan-mcp: add superherointj as maintainer
Date: Thu, 19 Mar 2026 22:57:57 +0000
Message-ID: <501452.patch.3b35a23b9ae8@nixpkgs.nixlore.dev>
In-Reply-To: <501452@nixpkgs.nixlore.dev>
References: <501452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501452/commits/3b35a23b9ae8f79b58d7f10cd62111abb5b9c020
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix b/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix
index af9717ff4a3f..cb21debb8ed5 100644
--- a/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix
+++ b/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "MiniMax MCP server for coding-plan users with web search and image understanding";
     homepage = "https://github.com/MiniMax-AI/MiniMax-Coding-Plan-MCP";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ superherointj ];
     mainProgram = "minimax-coding-plan-mcp";
   };
 })
