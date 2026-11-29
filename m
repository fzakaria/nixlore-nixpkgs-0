From: "ChrisX101010" <143946165+ChrisX101010@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mcp-server-memory: 2.5.0 -> 2.6.0
Date: Sun, 29 Nov 2026 16:33:46 +0000
Message-ID: <595112.patch.da8db74e0339@nixpkgs.nixlore.dev>
In-Reply-To: <595112@nixpkgs.nixlore.dev>
References: <595112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595112/commits/da8db74e033924dbebab91403b9bc41e2a8aa576
X-GitHub-Login: ChrisX101010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/mc/mcp-server-memory/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-memory/package.nix b/pkgs/by-name/mc/mcp-server-memory/package.nix
index 97cf99849bb6..b0f174b28edb 100644
--- a/pkgs/by-name/mc/mcp-server-memory/package.nix
+++ b/pkgs/by-name/mc/mcp-server-memory/package.nix
@@ -9,13 +9,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mcp-server-memory";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "servers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yYfNwuNwzgguvErZRzc+M7cDt/05pU7iZuiF1L3c4hE=";
+    hash = "sha256-fX12VKFA4fdEaUVCnLjgHtPlReTGIoIUZtxE4NNA5uc=";
   };
 
   postPatch = ''
@@ -33,7 +33,7 @@ buildNpmPackage (finalAttrs: {
   npmWorkspace = "src/memory";
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-zq32JpOkYfNvPr6Vcej/zi1+r4c1P/tnb+zpr72zdBs=";
+    hash = "sha256-dALyXyz2Y9ITCal2Za3VjP7VmneXqz44/K6wEXIUq3A=";
   };
 
   # TODO: revisit this when https://github.com/NixOS/nixpkgs/pull/333759 has landed
