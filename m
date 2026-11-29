From: "ChrisX101010" <143946165+ChrisX101010@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] mcp-server-git: 2.5.0 -> 2.6.0
Date: Sun, 29 Nov 2026 16:33:43 +0000
Message-ID: <595112.patch.0b78e444e1aa@nixpkgs.nixlore.dev>
In-Reply-To: <595112@nixpkgs.nixlore.dev>
References: <595112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595112/commits/0b78e444e1aacabf5494fdd2584199b1973a274c
X-GitHub-Login: ChrisX101010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/mc/mcp-server-git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-git/package.nix b/pkgs/by-name/mc/mcp-server-git/package.nix
index 7032615bbc60..dbb732d1d9fe 100644
--- a/pkgs/by-name/mc/mcp-server-git/package.nix
+++ b/pkgs/by-name/mc/mcp-server-git/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-git";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
   __darwinAllowLocalNetworking = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "modelcontextprotocol";
     repo = "servers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yYfNwuNwzgguvErZRzc+M7cDt/05pU7iZuiF1L3c4hE=";
+    hash = "sha256-fX12VKFA4fdEaUVCnLjgHtPlReTGIoIUZtxE4NNA5uc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/git/";
