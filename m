From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-searxng: 2.7.0 -> 2.8.1
Date: Wed, 28 Oct 2026 00:38:17 +0000
Message-ID: <579865.patch.d934270c671d@nixpkgs.nixlore.dev>
In-Reply-To: <579865@nixpkgs.nixlore.dev>
References: <579865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579865/commits/d934270c671d76d7ce3c96edab5ac4da03e7263e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ihor-sokoliuk/mcp-searxng/compare/v2.7.0...v2.8.1

Changelog: https://github.com/ihor-sokoliuk/mcp-searxng/releases/tag/v2.8.1
---
 pkgs/by-name/mc/mcp-searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-searxng/package.nix b/pkgs/by-name/mc/mcp-searxng/package.nix
index c722714cfa9c..f91810cd4aa7 100644
--- a/pkgs/by-name/mc/mcp-searxng/package.nix
+++ b/pkgs/by-name/mc/mcp-searxng/package.nix
@@ -6,7 +6,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mcp-searxng";
-  version = "2.7.0";
+  version = "2.8.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,10 +15,10 @@ buildNpmPackage (finalAttrs: {
     owner = "ihor-sokoliuk";
     repo = "mcp-searxng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H9AXMSGOGEcSyVTe7SoWwGNEKJzI+iDkslQwKSIk+oI=";
+    hash = "sha256-9OwTLrJ/dS6XoBqU5UcpSdJylvUJEYRiDJ62oJycrBQ=";
   };
 
-  npmDepsHash = "sha256-IEeOBd32jlcb7mEveRNKuMKEqZs3eDpdxN4N567TmvU=";
+  npmDepsHash = "sha256-yqIJx1kJnjJUDVgYkwPdFNHSPr1PjPS0wssBQ/i0ZIQ=";
 
   meta = {
     description = "Private web search for AI assistants via SearXNG — supports Claude, Cursor, and any MCP client";
