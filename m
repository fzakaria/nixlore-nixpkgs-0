From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-git: 2.6.0 -> 2.7.0
Date: Thu, 10 Dec 2026 13:35:22 +0000
Message-ID: <600351.patch.5b79786ca7c2@nixpkgs.nixlore.dev>
In-Reply-To: <600351@nixpkgs.nixlore.dev>
References: <600351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600351/commits/5b79786ca7c2d960fd84bb5a00b086e3fa9d2fb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-git/package.nix b/pkgs/by-name/mc/mcp-server-git/package.nix
index dbb732d1d9fe..875e8e44db77 100644
--- a/pkgs/by-name/mc/mcp-server-git/package.nix
+++ b/pkgs/by-name/mc/mcp-server-git/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-git";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
   __darwinAllowLocalNetworking = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "modelcontextprotocol";
     repo = "servers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fX12VKFA4fdEaUVCnLjgHtPlReTGIoIUZtxE4NNA5uc=";
+    hash = "sha256-cqwLeXPUvDR/4HMYhJYJG0Ny4kpKKz8G7nJqIGUkPr4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/git/";
