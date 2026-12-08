From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-searxng: 2.12.0 -> 2.13.0
Date: Tue, 08 Dec 2026 14:19:11 +0000
Message-ID: <599347.patch.6af4c7b707e6@nixpkgs.nixlore.dev>
In-Reply-To: <599347@nixpkgs.nixlore.dev>
References: <599347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599347/commits/6af4c7b707e608e298c8cfe966f588f272b33d00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-searxng/package.nix b/pkgs/by-name/mc/mcp-searxng/package.nix
index 2f0d701c4d87..a605e816e454 100644
--- a/pkgs/by-name/mc/mcp-searxng/package.nix
+++ b/pkgs/by-name/mc/mcp-searxng/package.nix
@@ -6,7 +6,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mcp-searxng";
-  version = "2.12.0";
+  version = "2.13.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,10 +15,10 @@ buildNpmPackage (finalAttrs: {
     owner = "ihor-sokoliuk";
     repo = "mcp-searxng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uArRJie4ac8EaPnEufASxkfiSKv95/rrhNbLN3rtTgs=";
+    hash = "sha256-Qqkd/RBenrOWX1qnvvy0PdTkq/vJOHAIniJDXUSXKm4=";
   };
 
-  npmDepsHash = "sha256-9jfbQFg5I5oQoMpJ5JdpYBi8AWcmZHBxHHTUNQv8u9o=";
+  npmDepsHash = "sha256-Z7p6uEnlvADaLLmOpedujGR01VK1Pw+zqJa7P2891m0=";
 
   meta = {
     description = "Private web search for AI assistants via SearXNG — supports Claude, Cursor, and any MCP client";
