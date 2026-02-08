From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] markitdown-mcp: improve meta.description
Date: Sun, 08 Feb 2026 13:29:36 +0000
Message-ID: <488333.patch.e2cbf7353bd1@nixpkgs.nixlore.dev>
In-Reply-To: <488333@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333/commits/e2cbf7353bd180ba5bbda97948d4c9047c349d72
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markitdown-mcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
index 3524793235d6..ac733901f778 100644
--- a/pkgs/by-name/ma/markitdown-mcp/package.nix
+++ b/pkgs/by-name/ma/markitdown-mcp/package.nix
@@ -39,7 +39,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   passthru.updateScripts = gitUpdater { };
 
   meta = {
-    description = "An MCP server for the \"markitdown\" library";
+    description = "MCP server for the markitdown library";
     homepage = "https://github.com/microsoft/markitdown/tree/main/packages/markitdown-mcp";
     changelog = "https://github.com/microsoft/markitdown/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
