From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-searxng: 2.10.0 -> 2.10.1
Date: Fri, 13 Nov 2026 20:10:09 +0000
Message-ID: <587821.patch.a6e2f8f18b9f@nixpkgs.nixlore.dev>
In-Reply-To: <587821@nixpkgs.nixlore.dev>
References: <587821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587821/commits/a6e2f8f18b9f1f140728ddc2f989b38ce0d5fbce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-searxng/package.nix b/pkgs/by-name/mc/mcp-searxng/package.nix
index 2217f1b360e4..d52bebfe4df7 100644
--- a/pkgs/by-name/mc/mcp-searxng/package.nix
+++ b/pkgs/by-name/mc/mcp-searxng/package.nix
@@ -6,7 +6,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mcp-searxng";
-  version = "2.10.0";
+  version = "2.10.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,10 +15,10 @@ buildNpmPackage (finalAttrs: {
     owner = "ihor-sokoliuk";
     repo = "mcp-searxng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xe2UNUGAtvuDwvEE7hkmTNfQ4/MUoGkkIHM1gRdtdYg=";
+    hash = "sha256-G//lss5dxvSQsW6a6kncXyoKXFFLZEjtPKoUJ7giqL8=";
   };
 
-  npmDepsHash = "sha256-4K+IYkSaRjNUzAr+vJ0RlvkytwMc5D0Uji/RTYE3zwA=";
+  npmDepsHash = "sha256-B01O3v4z8liEoXdHhGM13RjWJOCrsNGbo/nWVPnJiho=";
 
   meta = {
     description = "Private web search for AI assistants via SearXNG — supports Claude, Cursor, and any MCP client";
