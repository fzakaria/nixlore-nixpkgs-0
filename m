From: "Ladas552" <me@ladas552.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] norgolith-mcp: 1.1.0 -> 1.2.0
Date: Fri, 04 Sep 2026 13:38:59 +0000
Message-ID: <559893.patch.212ea45798f4@nixpkgs.nixlore.dev>
In-Reply-To: <559893@nixpkgs.nixlore.dev>
References: <559893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559893/commits/212ea45798f4693954a6133156701bb87df0fe0c
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/norgolith-mcp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/norgolith-mcp/package.nix b/pkgs/by-name/no/norgolith-mcp/package.nix
index 10e25df41328..a0e7647e1184 100644
--- a/pkgs/by-name/no/norgolith-mcp/package.nix
+++ b/pkgs/by-name/no/norgolith-mcp/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "norgolith-mcp";
-  version = "1.1.0";
+  version = "1.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "norgolith";
     repo = "core";
     tag = "norgolith-mcp-v${finalAttrs.version}";
-    hash = "sha256-YaJ+VMtEZksiGvEaDUVrvOxtV/qxTUSQGDLiEBQ8OP8=";
+    hash = "sha256-XCcycFHAi3NAVGg7toCLMkVylV0kTAUb5CkLmvplR1w=";
   };
 
-  cargoHash = "sha256-dxWsMsOmTS5g8pKLw6Vtv5NyJtrRzkiPlBCq2WPRw/M=";
+  cargoHash = "sha256-i9noy9F/qitOKGbSCjxyey0rYzNOVNfWLPrdPOLZvGk=";
 
   cargoRoot = "norgolith-mcp";
   buildAndTestSubdir = "norgolith-mcp";
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "MCP (Model Context Protocol) server for Norgolith documentation";
     homepage = "https://norgolith.dev";
-    changelog = "https://github.com/norgolith/core/releases/tag/norgolith-mcp-v${finalAttrs.version}";
+    changelog = "https://github.com/norgolith/core/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = [ lib.maintainers.Ladas552 ];
     mainProgram = "norgolith-mcp";
