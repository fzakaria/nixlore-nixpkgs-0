From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-sequential-thinking: fix `meta.mainProgram`
Date: Thu, 21 May 2026 09:21:59 +0000
Message-ID: <522588.patch.a33a781193f5@nixpkgs.nixlore.dev>
In-Reply-To: <522588@nixpkgs.nixlore.dev>
References: <522588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522588/commits/a33a781193f516e4d09c477b824038ba927efcc1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix b/pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix
index 3fd8b4ba0ec5..019fbab0393d 100644
--- a/pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix
+++ b/pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix
@@ -39,7 +39,7 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/modelcontextprotocol/servers";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drupol ];
-    mainProgram = "mcp-server-memory";
+    mainProgram = "mcp-server-sequential-thinking";
     platforms = lib.platforms.all;
   };
 })
