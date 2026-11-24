From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-searxng: 2.10.1 -> 2.12.0
Date: Tue, 24 Nov 2026 15:27:00 +0000
Message-ID: <592621.patch.bbb1e299d527@nixpkgs.nixlore.dev>
In-Reply-To: <592621@nixpkgs.nixlore.dev>
References: <592621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592621/commits/bbb1e299d52750f3870b8cae337066bf6d7ef801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ihor-sokoliuk/mcp-searxng/compare/v2.10.1...v2.12.0
Changelog: https://github.com/ihor-sokoliuk/mcp-searxng/releases/tag/v2.12.0
---
 pkgs/by-name/mc/mcp-searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-searxng/package.nix b/pkgs/by-name/mc/mcp-searxng/package.nix
index d52bebfe4df7..2f0d701c4d87 100644
--- a/pkgs/by-name/mc/mcp-searxng/package.nix
+++ b/pkgs/by-name/mc/mcp-searxng/package.nix
@@ -6,7 +6,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mcp-searxng";
-  version = "2.10.1";
+  version = "2.12.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,10 +15,10 @@ buildNpmPackage (finalAttrs: {
     owner = "ihor-sokoliuk";
     repo = "mcp-searxng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G//lss5dxvSQsW6a6kncXyoKXFFLZEjtPKoUJ7giqL8=";
+    hash = "sha256-uArRJie4ac8EaPnEufASxkfiSKv95/rrhNbLN3rtTgs=";
   };
 
-  npmDepsHash = "sha256-B01O3v4z8liEoXdHhGM13RjWJOCrsNGbo/nWVPnJiho=";
+  npmDepsHash = "sha256-9jfbQFg5I5oQoMpJ5JdpYBi8AWcmZHBxHHTUNQv8u9o=";
 
   meta = {
     description = "Private web search for AI assistants via SearXNG — supports Claude, Cursor, and any MCP client";
