From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-searxng: 2.8.1 -> 2.9.0
Date: Mon, 02 Nov 2026 11:11:47 +0000
Message-ID: <582193.patch.b91117ad2de7@nixpkgs.nixlore.dev>
In-Reply-To: <582193@nixpkgs.nixlore.dev>
References: <582193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582193/commits/b91117ad2de70ad69bf6c807f86de0ee872588ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-searxng/package.nix b/pkgs/by-name/mc/mcp-searxng/package.nix
index f91810cd4aa7..63ab8268b955 100644
--- a/pkgs/by-name/mc/mcp-searxng/package.nix
+++ b/pkgs/by-name/mc/mcp-searxng/package.nix
@@ -6,7 +6,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mcp-searxng";
-  version = "2.8.1";
+  version = "2.9.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,10 +15,10 @@ buildNpmPackage (finalAttrs: {
     owner = "ihor-sokoliuk";
     repo = "mcp-searxng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9OwTLrJ/dS6XoBqU5UcpSdJylvUJEYRiDJ62oJycrBQ=";
+    hash = "sha256-RJlkXTykvgShS17YC2l4s7xBGeMW6Dq1aTfVgtC2SMA=";
   };
 
-  npmDepsHash = "sha256-yqIJx1kJnjJUDVgYkwPdFNHSPr1PjPS0wssBQ/i0ZIQ=";
+  npmDepsHash = "sha256-nSjC643nK3MFWN88oeRixD82rxDo+gPHjCShxymyMyY=";
 
   meta = {
     description = "Private web search for AI assistants via SearXNG — supports Claude, Cursor, and any MCP client";
