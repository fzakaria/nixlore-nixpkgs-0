From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] minimax-mcp: remove superherointj from maintainers
Date: Wed, 17 Jun 2026 15:41:27 +0000
Message-ID: <532708.patch.bf2acbd51800@nixpkgs.nixlore.dev>
In-Reply-To: <532708@nixpkgs.nixlore.dev>
References: <532708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532708/commits/bf2acbd51800dcf4b21b8db1cf9aff71e924f1de
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minimax-mcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minimax-mcp/package.nix b/pkgs/by-name/mi/minimax-mcp/package.nix
index 532adbfeb053..082cb010077d 100644
--- a/pkgs/by-name/mi/minimax-mcp/package.nix
+++ b/pkgs/by-name/mi/minimax-mcp/package.nix
@@ -45,7 +45,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
     homepage = "https://github.com/MiniMax-AI/MiniMax-MCP";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ superherointj ];
+    maintainers = [ ];
     mainProgram = "minimax-mcp";
   };
 })
