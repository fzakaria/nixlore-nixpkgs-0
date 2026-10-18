From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.llm-anthropic: disable server-side test
Date: Sun, 18 Oct 2026 23:22:43 +0000
Message-ID: <575786.patch.28982f649337@nixpkgs.nixlore.dev>
In-Reply-To: <575786@nixpkgs.nixlore.dev>
References: <575786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575786/commits/28982f64933756dbd74e8607200a66be3ec21e42
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-anthropic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
index b432e9735af7..f64c199be06f 100644
--- a/pkgs/development/python-modules/llm-anthropic/default.nix
+++ b/pkgs/development/python-modules/llm-anthropic/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage (finalAttrs: {
     "test_prompt"
     "test_schema_prompt"
     "test_thinking_prompt"
+    "test_mcp_server_side_tool"
 
     # TypeError: Messages.stream() got an unexpected keyword argument 'temperature'
     "test_image_with_no_prompt"
