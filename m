From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] minimax-mcp: fix version date
Date: Fri, 07 Aug 2026 01:26:47 +0000
Message-ID: <550063.patch.32fd97ef46e8@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/32fd97ef46e8a162ae0f4f415318a1f64a4ebae3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/MiniMax-AI/MiniMax-MCP/commit/1a53cf1 was made at 2026-01-07
---
 pkgs/by-name/mi/minimax-mcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minimax-mcp/package.nix b/pkgs/by-name/mi/minimax-mcp/package.nix
index 082cb010077d..d7176c661efb 100644
--- a/pkgs/by-name/mi/minimax-mcp/package.nix
+++ b/pkgs/by-name/mi/minimax-mcp/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "minimax-mcp";
-  version = "0-unstable-2026-03-19";
+  version = "0-unstable-2026-01-07";
 
   src = fetchFromGitHub {
     owner = "MiniMax-AI";
