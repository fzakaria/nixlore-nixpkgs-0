From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-fetch: 2.6.0 -> 2.7.0
Date: Wed, 09 Dec 2026 20:22:14 +0000
Message-ID: <600008.patch.4e25392413c2@nixpkgs.nixlore.dev>
In-Reply-To: <600008@nixpkgs.nixlore.dev>
References: <600008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600008/commits/4e25392413c2ead0ed3dbaee9f806fbf2ac95f70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-fetch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-fetch/package.nix b/pkgs/by-name/mc/mcp-server-fetch/package.nix
index 39d402b8abdc..2e9b19a49ef3 100644
--- a/pkgs/by-name/mc/mcp-server-fetch/package.nix
+++ b/pkgs/by-name/mc/mcp-server-fetch/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-fetch";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "servers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fX12VKFA4fdEaUVCnLjgHtPlReTGIoIUZtxE4NNA5uc=";
+    hash = "sha256-cqwLeXPUvDR/4HMYhJYJG0Ny4kpKKz8G7nJqIGUkPr4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/fetch/";
