From: "ChrisX101010" <143946165+ChrisX101010@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mcp-server-time: 2.5.0 -> 2.6.0
Date: Sun, 29 Nov 2026 16:33:48 +0000
Message-ID: <595112.patch.1d80a4ba7388@nixpkgs.nixlore.dev>
In-Reply-To: <595112@nixpkgs.nixlore.dev>
References: <595112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595112/commits/1d80a4ba7388bf19f7fad26094b46a200abf8a42
X-GitHub-Login: ChrisX101010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/mc/mcp-server-time/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-time/package.nix b/pkgs/by-name/mc/mcp-server-time/package.nix
index 97ac3018ab22..fe8fe6108fcc 100644
--- a/pkgs/by-name/mc/mcp-server-time/package.nix
+++ b/pkgs/by-name/mc/mcp-server-time/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-time";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
   __darwinAllowLocalNetworking = true;
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "modelcontextprotocol";
     repo = "servers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yYfNwuNwzgguvErZRzc+M7cDt/05pU7iZuiF1L3c4hE=";
+    hash = "sha256-fX12VKFA4fdEaUVCnLjgHtPlReTGIoIUZtxE4NNA5uc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/time/";
